.class public final Lcom/novagrab/core/UidFinder;
.super Ljava/lang/Object;
.source "UidFinder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/UidFinder$Result;,
        Lcom/novagrab/core/UidFinder$Step;,
        Lcom/novagrab/core/UidFinder$HttpGet;
    }
.end annotation


# static fields
.field private static final STEP_BUDGET_MS:J = 0x1f40L


# instance fields
.field private final apiHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final htmlHeaders:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final http:Lcom/novagrab/core/HttpClient;


# direct methods
.method public constructor <init>(Lcom/novagrab/core/HttpClient;Ljava/util/Map;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/novagrab/core/HttpClient;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/novagrab/core/UidFinder;->http:Lcom/novagrab/core/HttpClient;

    .line 76
    iput-object p2, p0, Lcom/novagrab/core/UidFinder;->htmlHeaders:Ljava/util/Map;

    .line 77
    iput-object p3, p0, Lcom/novagrab/core/UidFinder;->apiHeaders:Ljava/util/Map;

    return-void
.end method

.method private get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/UidFinder$HttpGet;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/novagrab/core/UidFinder$HttpGet;"
        }
    .end annotation

    .line 161
    new-instance v0, Lcom/novagrab/core/UidFinder$HttpGet;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/novagrab/core/UidFinder$HttpGet;-><init>(Lcom/novagrab/core/UidFinder$1;)V

    .line 162
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 164
    :try_start_0
    iget-object p0, p0, Lcom/novagrab/core/UidFinder;->http:Lcom/novagrab/core/HttpClient;

    invoke-interface {p0, p1, p2}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0

    .line 165
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    iput p1, v0, Lcom/novagrab/core/UidFinder$HttpGet;->code:I

    .line 166
    iget-object p1, p0, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    :goto_0
    iput-object p0, v0, Lcom/novagrab/core/UidFinder$HttpGet;->body:Ljava/lang/String;
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 170
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u5931\u8d25\uff08"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff09"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/novagrab/core/UidFinder$HttpGet;->error:Ljava/lang/String;

    goto :goto_1

    :catch_1
    const-string p0, "\u8d85\u65f6\uff08>8s\uff09"

    .line 168
    iput-object p0, v0, Lcom/novagrab/core/UidFinder$HttpGet;->error:Ljava/lang/String;

    .line 172
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    sub-long/2addr p0, v1

    .line 173
    iget-object p2, v0, Lcom/novagrab/core/UidFinder$HttpGet;->error:Ljava/lang/String;

    if-nez p2, :cond_1

    const-wide/16 v1, 0x1f40

    cmp-long p2, p0, v1

    if-lez p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "\u8d85\u65f6\uff08\u8017\u65f6 "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "ms\uff09"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/novagrab/core/UidFinder$HttpGet;->error:Ljava/lang/String;

    :cond_1
    return-object v0
.end method

.method private static hit(Lcom/novagrab/core/UidFinder$Result;Ljava/lang/String;ILjava/lang/String;)Lcom/novagrab/core/UidFinder$Result;
    .locals 1

    .line 147
    new-instance v0, Lcom/novagrab/core/UidFinder$Result;

    invoke-direct {v0, p1, p2, p3}, Lcom/novagrab/core/UidFinder$Result;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 148
    iget-object p1, v0, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    iget-object p0, p0, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method private static riskCode(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-eqz p0, :cond_5

    .line 185
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    const-string v1, "\"code\":-352"

    .line 186
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "\"code\": -352"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "\"code\":-401"

    .line 187
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "\"code\": -401"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    return-object v0

    :cond_3
    :goto_0
    const-string p0, "code -401 \u98ce\u63a7"

    return-object p0

    :cond_4
    :goto_1
    const-string p0, "code -352 \u98ce\u63a7"

    return-object p0

    :cond_5
    :goto_2
    return-object v0
.end method

.method private static riskTag(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x19c

    if-ne p0, v0, :cond_0

    const-string p0, "\uff08\u98ce\u63a7\uff09"

    return-object p0

    .line 179
    :cond_0
    invoke-static {p1}, Lcom/novagrab/core/UidFinder;->riskCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 180
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p0, ""

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\uff08"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff09"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public find(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/UidFinder$Result;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    .line 81
    new-instance v2, Lcom/novagrab/core/UidFinder$Result;

    const-string v3, ""

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4, v3}, Lcom/novagrab/core/UidFinder$Result;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 84
    invoke-static/range {p3 .. p3}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "\u547d\u4e2d "

    if-eqz v3, :cond_0

    .line 85
    iget-object v0, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v3, Lcom/novagrab/core/UidFinder$Step;

    const/4 v6, 0x1

    const-string v7, "\u89e3\u6790\u63a5\u53e3 owner.mid"

    const-string v8, "\u5df2\u6709"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    move-object v5, v3

    invoke-direct/range {v5 .. v10}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const-string v3, "\u89e3\u6790\u63a5\u53e3 owner.mid"

    invoke-static {v2, v0, v1, v3}, Lcom/novagrab/core/UidFinder;->hit(Lcom/novagrab/core/UidFinder$Result;Ljava/lang/String;ILjava/lang/String;)Lcom/novagrab/core/UidFinder$Result;

    move-result-object v0

    return-object v0

    .line 88
    :cond_0
    iget-object v3, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v11, Lcom/novagrab/core/UidFinder$Step;

    const/4 v6, 0x1

    const-string v7, "\u89e3\u6790\u63a5\u53e3 owner.mid"

    if-eqz v1, :cond_2

    .line 89
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "\u975e\u6cd5\u300c"

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u300d"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    :goto_0
    const-string v1, "\u7a7a"

    :goto_1
    move-object v8, v1

    const-string v9, "\u6ca1\u53d6\u5230\u5408\u6cd5\u503c"

    const/4 v10, 0x0

    move-object v5, v11

    invoke-direct/range {v5 .. v10}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 88
    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "\u98ce\u63a7\u62e6\u622a\uff0c\u4e0d\u662f\u4f5c\u8005\u88ab\u5220"

    const-string v3, "\u72b6\u6001\u7801\u5f02\u5e38"

    const-string v6, "HTTP "

    const/16 v7, 0xc8

    if-eqz p1, :cond_8

    .line 93
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_3

    goto/16 :goto_3

    .line 96
    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "https://www.bilibili.com/video/"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 97
    iget-object v9, v0, Lcom/novagrab/core/UidFinder;->htmlHeaders:Ljava/util/Map;

    invoke-direct {v0, v8, v9}, Lcom/novagrab/core/UidFinder;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/UidFinder$HttpGet;

    move-result-object v8

    .line 98
    iget-object v9, v8, Lcom/novagrab/core/UidFinder$HttpGet;->error:Ljava/lang/String;

    if-eqz v9, :cond_4

    .line 99
    iget-object v9, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v15, Lcom/novagrab/core/UidFinder$Step;

    const/4 v11, 0x2

    const-string v12, "\u89c6\u9891\u9875 HTML"

    iget-object v13, v8, Lcom/novagrab/core/UidFinder$HttpGet;->error:Ljava/lang/String;

    const-string v14, "\u6ca1\u53d6\u5230"

    const/4 v8, 0x0

    move-object v10, v15

    move-object v5, v15

    move v15, v8

    invoke-direct/range {v10 .. v15}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v9, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_4

    .line 100
    :cond_4
    iget v5, v8, Lcom/novagrab/core/UidFinder$HttpGet;->code:I

    if-eq v5, v7, :cond_6

    .line 101
    iget-object v5, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v15, Lcom/novagrab/core/UidFinder$Step;

    const/4 v10, 0x2

    const-string v11, "\u89c6\u9891\u9875 HTML"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v12, v8, Lcom/novagrab/core/UidFinder$HttpGet;->code:I

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v12, v8, Lcom/novagrab/core/UidFinder$HttpGet;->code:I

    iget-object v13, v8, Lcom/novagrab/core/UidFinder$HttpGet;->body:Ljava/lang/String;

    invoke-static {v12, v13}, Lcom/novagrab/core/UidFinder;->riskTag(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 102
    iget v8, v8, Lcom/novagrab/core/UidFinder$HttpGet;->code:I

    const/16 v9, 0x19c

    if-ne v8, v9, :cond_5

    move-object v13, v1

    goto :goto_2

    :cond_5
    move-object v13, v3

    :goto_2
    const/4 v14, 0x0

    move-object v9, v15

    invoke-direct/range {v9 .. v14}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 101
    invoke-interface {v5, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 104
    :cond_6
    iget-object v5, v8, Lcom/novagrab/core/UidFinder$HttpGet;->body:Ljava/lang/String;

    invoke-static {v5}, Lcom/novagrab/core/UidRegex;->fromHtml(Ljava/lang/String;)Lcom/novagrab/core/UidRegex$Hit;

    move-result-object v5

    .line 105
    invoke-virtual {v5}, Lcom/novagrab/core/UidRegex$Hit;->ok()Z

    move-result v8

    if-eqz v8, :cond_7

    .line 106
    iget-object v0, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v1, Lcom/novagrab/core/UidFinder$Step;

    const/4 v7, 0x2

    const-string v8, "\u89c6\u9891\u9875 HTML"

    const-string v9, "HTTP 200"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v5, Lcom/novagrab/core/UidRegex$Hit;->mid:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\uff08"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v5, Lcom/novagrab/core/UidRegex$Hit;->pattern:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\uff09"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    move-object v6, v1

    invoke-direct/range {v6 .. v11}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    iget-object v0, v5, Lcom/novagrab/core/UidRegex$Hit;->mid:Ljava/lang/String;

    const/4 v1, 0x2

    iget-object v3, v5, Lcom/novagrab/core/UidRegex$Hit;->pattern:Ljava/lang/String;

    invoke-static {v2, v0, v1, v3}, Lcom/novagrab/core/UidFinder;->hit(Lcom/novagrab/core/UidFinder$Result;Ljava/lang/String;ILjava/lang/String;)Lcom/novagrab/core/UidFinder$Result;

    move-result-object v0

    return-object v0

    .line 109
    :cond_7
    iget-object v5, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v14, Lcom/novagrab/core/UidFinder$Step;

    const/4 v9, 0x2

    const-string v10, "\u89c6\u9891\u9875 HTML"

    const-string v11, "HTTP 200"

    const-string v12, "\u4e09\u4e2a\u6b63\u5219\u90fd\u6ca1\u547d\u4e2d\uff08\u9875\u9762\u53ef\u80fd\u662f\u6311\u6218\u9875\uff09"

    const/4 v13, 0x0

    move-object v8, v14

    invoke-direct/range {v8 .. v13}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 94
    :cond_8
    :goto_3
    iget-object v5, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v14, Lcom/novagrab/core/UidFinder$Step;

    const/4 v9, 0x2

    const-string v10, "\u89c6\u9891\u9875 HTML"

    const-string v11, "\u8df3\u8fc7"

    const-string v12, "\u6ca1\u6709 bvid"

    const/4 v13, 0x0

    move-object v8, v14

    invoke-direct/range {v8 .. v13}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_4
    if-eqz p2, :cond_f

    .line 114
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    goto/16 :goto_6

    .line 117
    :cond_9
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "https://api.bilibili.com/x/v2/reply?type=1&oid="

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "&sort=2&ps=20&pn=1"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 119
    iget-object v8, v0, Lcom/novagrab/core/UidFinder;->apiHeaders:Ljava/util/Map;

    invoke-direct {v0, v5, v8}, Lcom/novagrab/core/UidFinder;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/UidFinder$HttpGet;

    move-result-object v0

    .line 120
    iget-object v5, v0, Lcom/novagrab/core/UidFinder$HttpGet;->error:Ljava/lang/String;

    if-eqz v5, :cond_a

    .line 121
    iget-object v1, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v9, Lcom/novagrab/core/UidFinder$Step;

    const/4 v4, 0x3

    const-string v5, "\u8bc4\u8bba\u63a5\u53e3 upper.mid"

    iget-object v6, v0, Lcom/novagrab/core/UidFinder$HttpGet;->error:Ljava/lang/String;

    const-string v7, "\u6ca1\u53d6\u5230"

    const/4 v8, 0x0

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7

    .line 122
    :cond_a
    iget v5, v0, Lcom/novagrab/core/UidFinder$HttpGet;->code:I

    if-eq v5, v7, :cond_c

    .line 123
    iget-object v4, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v5, Lcom/novagrab/core/UidFinder$Step;

    const/4 v8, 0x3

    const-string v9, "\u8bc4\u8bba\u63a5\u53e3 upper.mid"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v6, v0, Lcom/novagrab/core/UidFinder$HttpGet;->code:I

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/novagrab/core/UidFinder$HttpGet;->code:I

    iget-object v10, v0, Lcom/novagrab/core/UidFinder$HttpGet;->body:Ljava/lang/String;

    invoke-static {v6, v10}, Lcom/novagrab/core/UidFinder;->riskTag(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 124
    iget v0, v0, Lcom/novagrab/core/UidFinder$HttpGet;->code:I

    const/16 v6, 0x19c

    if-ne v0, v6, :cond_b

    move-object v11, v1

    goto :goto_5

    :cond_b
    move-object v11, v3

    :goto_5
    const/4 v12, 0x0

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 123
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7

    .line 126
    :cond_c
    iget-object v1, v0, Lcom/novagrab/core/UidFinder$HttpGet;->body:Ljava/lang/String;

    invoke-static {v1}, Lcom/novagrab/core/UidFinder;->riskCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 127
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_d

    .line 128
    iget-object v0, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v9, Lcom/novagrab/core/UidFinder$Step;

    const/4 v4, 0x3

    const-string v5, "\u8bc4\u8bba\u63a5\u53e3 upper.mid"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "HTTP 200 "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "\u98ce\u63a7\u62e6\u622a\uff0c\u4e0d\u662f\u4f5c\u8005\u88ab\u5220"

    const/4 v8, 0x0

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 130
    :cond_d
    iget-object v0, v0, Lcom/novagrab/core/UidFinder$HttpGet;->body:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/UidRegex;->fromReplyJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 131
    invoke-static {v0}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 132
    iget-object v1, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v3, Lcom/novagrab/core/UidFinder$Step;

    const/4 v6, 0x3

    const-string v7, "\u8bc4\u8bba\u63a5\u53e3 upper.mid"

    const-string v8, "HTTP 200"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    move-object v5, v3

    invoke-direct/range {v5 .. v10}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x3

    const-string v3, "\u8bc4\u8bba\u63a5\u53e3 data.upper.mid"

    .line 133
    invoke-static {v2, v0, v1, v3}, Lcom/novagrab/core/UidFinder;->hit(Lcom/novagrab/core/UidFinder$Result;Ljava/lang/String;ILjava/lang/String;)Lcom/novagrab/core/UidFinder$Result;

    move-result-object v0

    return-object v0

    .line 135
    :cond_e
    iget-object v0, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v1, Lcom/novagrab/core/UidFinder$Step;

    const/4 v4, 0x3

    const-string v5, "\u8bc4\u8bba\u63a5\u53e3 upper.mid"

    const-string v6, "HTTP 200"

    const-string v7, "\u54cd\u5e94\u91cc\u6ca1\u6709 upper.mid"

    const/4 v8, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 115
    :cond_f
    :goto_6
    iget-object v0, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v1, Lcom/novagrab/core/UidFinder$Step;

    const/4 v4, 0x3

    const-string v5, "\u8bc4\u8bba\u63a5\u53e3 upper.mid"

    const-string v6, "\u8df3\u8fc7"

    const-string v7, "\u6ca1\u6709 aid\uff08av \u53f7\uff09"

    const/4 v8, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    :goto_7
    iget-object v0, v2, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    new-instance v1, Lcom/novagrab/core/UidFinder$Step;

    const/4 v4, 0x4

    const-string v5, "\u7ed3\u8bba"

    const-string v6, "\u5931\u8d25"

    const-string v7, "\u81ea\u52a8\u53d6 UID \u5931\u8d25\uff0c\u9700\u8981\u624b\u52a8\u586b\u5199"

    const/4 v8, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/novagrab/core/UidFinder$Step;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "\u56db\u7ea7\u90fd\u6ca1\u62ff\u5230\u5408\u6cd5 UID\uff1b\u4e0d\u4f1a\u7528\u540d\u5b57\u6216\u5176\u4ed6\u5b57\u6bb5\u51d1\u4e00\u4e2a\u94fe\u63a5\u51fa\u6765\u3002"

    .line 142
    iput-object v0, v2, Lcom/novagrab/core/UidFinder$Result;->note:Ljava/lang/String;

    return-object v2
.end method
