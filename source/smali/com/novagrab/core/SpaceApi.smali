.class public final Lcom/novagrab/core/SpaceApi;
.super Ljava/lang/Object;
.source "SpaceApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/SpaceApi$R;,
        Lcom/novagrab/core/SpaceApi$Folder;,
        Lcom/novagrab/core/SpaceApi$Raw;,
        Lcom/novagrab/core/SpaceApi$Meta;
    }
.end annotation


# instance fields
.field private final bili:Lcom/novagrab/core/BiliApi;

.field private final http:Lcom/novagrab/core/HttpClient;


# direct methods
.method public constructor <init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/BiliApi;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lcom/novagrab/core/SpaceApi;->http:Lcom/novagrab/core/HttpClient;

    .line 66
    iput-object p2, p0, Lcom/novagrab/core/SpaceApi;->bili:Lcom/novagrab/core/BiliApi;

    return-void
.end method

.method private static durationSec(Ljava/lang/String;)I
    .locals 5

    const/4 v0, -0x1

    if-eqz p0, :cond_2

    .line 446
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 447
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 450
    :try_start_0
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, p0, v2

    mul-int/lit8 v3, v3, 0x3c

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v3

    :catch_0
    :cond_2
    :goto_1
    return v0
.end method

.method private fetch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$R;
    .locals 2

    .line 399
    invoke-direct {p0, p2, p3}, Lcom/novagrab/core/SpaceApi;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$Raw;

    move-result-object p0

    .line 400
    new-instance p2, Lcom/novagrab/core/SpaceApi$R;

    invoke-direct {p2, p1}, Lcom/novagrab/core/SpaceApi$R;-><init>(Ljava/lang/String;)V

    .line 401
    iget-object p1, p0, Lcom/novagrab/core/SpaceApi$Raw;->url:Ljava/lang/String;

    iput-object p1, p2, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    .line 402
    iget p1, p0, Lcom/novagrab/core/SpaceApi$Raw;->http:I

    iput p1, p2, Lcom/novagrab/core/SpaceApi$R;->http:I

    .line 403
    iget-wide v0, p0, Lcom/novagrab/core/SpaceApi$Raw;->code:J

    iput-wide v0, p2, Lcom/novagrab/core/SpaceApi$R;->code:J

    .line 404
    iget-object p1, p0, Lcom/novagrab/core/SpaceApi$Raw;->note:Ljava/lang/String;

    iput-object p1, p2, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    .line 405
    iget-object p1, p0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    iput-object p1, p2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    .line 406
    iget-object p0, p0, Lcom/novagrab/core/SpaceApi$Raw;->json:Ljava/util/Map;

    iput-object p0, p2, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    return-object p2
.end method

.method private fetchData(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 0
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

    .line 421
    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/SpaceApi;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$Raw;

    move-result-object p0

    .line 422
    iget-object p1, p0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    sget-object p2, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq p1, p2, :cond_0

    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-object p0

    .line 423
    :cond_0
    iget-object p0, p0, Lcom/novagrab/core/SpaceApi$Raw;->json:Ljava/util/Map;

    const-string p1, "data"

    invoke-static {p0, p1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method private fill(Lcom/novagrab/core/SpaceApi$R;Lcom/novagrab/core/SpaceApi$R;)V
    .locals 2

    .line 411
    iget-object p0, p2, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    iput-object p0, p1, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    .line 412
    iget p0, p2, Lcom/novagrab/core/SpaceApi$R;->http:I

    iput p0, p1, Lcom/novagrab/core/SpaceApi$R;->http:I

    .line 413
    iget-wide v0, p2, Lcom/novagrab/core/SpaceApi$R;->code:J

    iput-wide v0, p1, Lcom/novagrab/core/SpaceApi$R;->code:J

    .line 414
    iget-object p0, p2, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    iput-object p0, p1, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    .line 415
    iget-object p0, p2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    iput-object p0, p1, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    .line 416
    iget-object p0, p2, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    iput-object p0, p1, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    return-void
.end method

.method private static firstLine(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "\r"

    .line 459
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa

    .line 460
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    .line 461
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 462
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x50

    if-le v0, v2, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2026"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method private static firstNonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    .line 440
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    return-object p1
.end method

.method private get(Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$Raw;
    .locals 6

    .line 353
    new-instance v0, Lcom/novagrab/core/SpaceApi$Raw;

    invoke-direct {v0}, Lcom/novagrab/core/SpaceApi$Raw;-><init>()V

    .line 354
    const/16 v1, 0x3f

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_0
    iput-object p1, v0, Lcom/novagrab/core/SpaceApi$Raw;->url:Ljava/lang/String;

    .line 357
    :try_start_0
    iget-object v1, p0, Lcom/novagrab/core/SpaceApi;->http:Lcom/novagrab/core/HttpClient;

    iget-object p0, p0, Lcom/novagrab/core/SpaceApi;->bili:Lcom/novagrab/core/BiliApi;

    invoke-virtual {p0, p2}, Lcom/novagrab/core/BiliApi;->headersMobi(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {v1, p1, p0}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 369
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    iput p1, v0, Lcom/novagrab/core/SpaceApi$Raw;->http:I

    .line 370
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "HTTP "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/novagrab/core/HttpResp;->code:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/novagrab/core/SpaceApi$Raw;->httpLine:Ljava/lang/String;

    .line 371
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v1, 0x19c

    if-ne p1, v1, :cond_1

    .line 372
    sget-object p0, Lcom/novagrab/core/TabState;->RISK_412:Lcom/novagrab/core/TabState;

    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    const-string p0, "\u7a7a\u95f4\u63a5\u53e3\u98ce\u63a7"

    .line 373
    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->note:Ljava/lang/String;

    return-object v0

    .line 376
    :cond_1
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v1, 0x190

    if-lt p1, v1, :cond_3

    .line 377
    iget p0, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 p1, 0x194

    if-ne p0, p1, :cond_2

    sget-object p0, Lcom/novagrab/core/TabState;->NOT_FOUND:Lcom/novagrab/core/TabState;

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/novagrab/core/TabState;->HTTP_ERROR:Lcom/novagrab/core/TabState;

    :goto_0
    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    return-object v0

    .line 381
    :cond_3
    :try_start_1
    iget-object p1, p0, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    invoke-static {p1}, Lcom/novagrab/core/Json;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, v0, Lcom/novagrab/core/SpaceApi$Raw;->json:Ljava/util/Map;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 387
    iget-object p1, v0, Lcom/novagrab/core/SpaceApi$Raw;->json:Ljava/util/Map;

    const-string v1, "code"

    const-wide/high16 v2, -0x8000000000000000L

    invoke-static {p1, v1, v2, v3}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/novagrab/core/SpaceApi$Raw;->code:J

    .line 388
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/novagrab/core/HttpResp;->code:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-wide v4, v0, Lcom/novagrab/core/SpaceApi$Raw;->code:J

    cmp-long p2, v4, v2

    const-string v1, ""

    if-nez p2, :cond_4

    move-object p2, v1

    goto :goto_1

    :cond_4
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 code "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, v0, Lcom/novagrab/core/SpaceApi$Raw;->code:J

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/novagrab/core/SpaceApi$Raw;->httpLine:Ljava/lang/String;

    .line 389
    iget-object p1, v0, Lcom/novagrab/core/SpaceApi$Raw;->json:Ljava/util/Map;

    const-string p2, "message"

    invoke-static {p1, p2, v1}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 390
    iget p0, p0, Lcom/novagrab/core/HttpResp;->code:I

    iget-wide v1, v0, Lcom/novagrab/core/SpaceApi$Raw;->code:J

    const/4 p2, 0x1

    invoke-static {p0, v1, v2, p2}, Lcom/novagrab/core/TabState;->classify(IJZ)Lcom/novagrab/core/TabState;

    move-result-object p0

    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    .line 391
    iget-wide v1, v0, Lcom/novagrab/core/SpaceApi$Raw;->code:J

    const-wide/16 v3, -0x160

    cmp-long p0, v1, v3

    if-nez p0, :cond_5

    sget-object p0, Lcom/novagrab/core/TabState;->RISK_352:Lcom/novagrab/core/TabState;

    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    .line 392
    :cond_5
    iget-wide v1, v0, Lcom/novagrab/core/SpaceApi$Raw;->code:J

    const-wide/32 v3, 0xcf15

    cmp-long p0, v1, v3

    if-eqz p0, :cond_6

    iget-wide v1, v0, Lcom/novagrab/core/SpaceApi$Raw;->code:J

    const-wide/32 v3, 0xcf16

    cmp-long p0, v1, v3

    if-nez p0, :cond_7

    :cond_6
    sget-object p0, Lcom/novagrab/core/TabState;->PRIVATE:Lcom/novagrab/core/TabState;

    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    .line 393
    :cond_7
    iget-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    sget-object p2, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq p0, p2, :cond_8

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_8

    iput-object p1, v0, Lcom/novagrab/core/SpaceApi$Raw;->note:Ljava/lang/String;

    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "api "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/novagrab/core/SpaceApi$Raw;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " http "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/novagrab/core/SpaceApi$Raw;->http:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/novagrab/core/SpaceApi$Raw;->note:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    return-object v0

    .line 383
    :catch_0
    sget-object p0, Lcom/novagrab/core/TabState;->API_CHANGED:Lcom/novagrab/core/TabState;

    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    const-string p0, "\u54cd\u5e94\u4e0d\u662f JSON"

    .line 384
    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->note:Ljava/lang/String;

    return-object v0

    :catch_1
    move-exception p0

    .line 364
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->note:Ljava/lang/String;

    .line 365
    sget-object p0, Lcom/novagrab/core/TabState;->NET_ERROR:Lcom/novagrab/core/TabState;

    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    const-string p0, "\u7f51\u7edc\u5931\u8d25"

    .line 366
    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->httpLine:Ljava/lang/String;

    return-object v0

    :catch_2
    const-string p0, "\u8d85\u65f6"

    .line 359
    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->note:Ljava/lang/String;

    .line 360
    sget-object p1, Lcom/novagrab/core/TabState;->NET_ERROR:Lcom/novagrab/core/TabState;

    iput-object p1, v0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    .line 361
    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$Raw;->httpLine:Ljava/lang/String;

    return-object v0
.end method

.method private jsonOf(Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/novagrab/core/SpaceApi;->http:Lcom/novagrab/core/HttpClient;

    invoke-interface {v1, p1, p2}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    iget v2, v1, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_0

    iget-object v1, v1, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    invoke-static {v1}, Lcom/novagrab/core/Json;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    :catch_0
    :cond_0
    return-object v0
.end method

.method private parseDynamicItems(Lcom/novagrab/core/SpaceApi$R;Z)V
    .locals 19

    move-object/from16 v0, p1

    .line 101
    iget-object v1, v0, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    const-string v2, "data"

    invoke-static {v1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "has_more"

    const-wide/16 v3, 0x0

    .line 102
    invoke-static {v1, v2, v3, v4}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v2, v5, v3

    const/4 v6, 0x0

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v6

    :goto_0
    iput-boolean v2, v0, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    const-string v2, "items"

    .line 103
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 104
    invoke-static {v7}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    const-string v8, "modules"

    .line 105
    invoke-static {v7, v8}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v8

    const-string v9, "module_dynamic"

    .line 106
    invoke-static {v8, v9}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v9

    const-string v10, "major"

    .line 107
    invoke-static {v9, v10}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v10

    const-string v11, "archive"

    .line 108
    invoke-static {v10, v11}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v11

    const-string v12, "draw"

    .line 109
    invoke-static {v10, v12}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v12

    const-string v13, "opus"

    .line 110
    invoke-static {v10, v13}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v10

    const-string v13, "desc"

    .line 111
    invoke-static {v9, v13}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v9

    const-string v13, "module_author"

    .line 112
    invoke-static {v8, v13}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v13

    .line 114
    new-instance v14, Lcom/novagrab/core/AuthorPage$Item;

    invoke-direct {v14}, Lcom/novagrab/core/AuthorPage$Item;-><init>()V

    const-string v15, "aid"

    const-string v3, ""

    .line 115
    invoke-static {v11, v15, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    .line 116
    iget-object v4, v14, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v7, v15, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    :cond_1
    const-string v4, "bvid"

    .line 117
    invoke-static {v11, v4, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/ItemId;->bvid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    const-string v4, "jump_url"

    .line 118
    invoke-static {v7, v4, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v11, v4, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v15, v4}, Lcom/novagrab/core/SpaceApi;->firstNonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    const-string v4, "id_str"

    .line 120
    invoke-static {v7, v4, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v15, "opus_id"

    invoke-static {v7, v15, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v4, v15}, Lcom/novagrab/core/SpaceApi;->firstNonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/ItemId;->digits(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/novagrab/core/AuthorPage$Item;->opusId:Ljava/lang/String;

    .line 121
    iget-object v4, v14, Lcom/novagrab/core/AuthorPage$Item;->opusId:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    iget-object v4, v14, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    invoke-static {v4}, Lcom/novagrab/core/ItemId;->opusId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v14, Lcom/novagrab/core/AuthorPage$Item;->opusId:Ljava/lang/String;

    :cond_2
    const-string v4, "content"

    .line 124
    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    .line 125
    instance-of v5, v15, Ljava/lang/String;

    if-eqz v5, :cond_3

    check-cast v15, Ljava/lang/String;

    goto :goto_2

    :cond_3
    move-object v15, v3

    :goto_2
    if-eqz v5, :cond_4

    const/4 v4, 0x0

    goto :goto_3

    .line 126
    :cond_4
    invoke-static {v7, v4}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    :goto_3
    const/4 v5, 0x6

    new-array v5, v5, [Ljava/lang/String;

    move-object/from16 p2, v1

    const-string v1, "title"

    .line 128
    invoke-static {v11, v1, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    aput-object v17, v5, v6

    .line 129
    invoke-interface {v9}, Ljava/util/Map;->isEmpty()Z

    move-result v17

    const-string v6, "text"

    if-eqz v17, :cond_5

    move-object v9, v3

    goto :goto_4

    :cond_5
    invoke-static {v9, v6, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_4
    const/16 v17, 0x1

    aput-object v9, v5, v17

    .line 130
    invoke-interface {v10}, Ljava/util/Map;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_6

    move-object v9, v3

    goto :goto_5

    :cond_6
    const-string v9, "summary"

    invoke-static {v10, v9}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v9

    invoke-static {v9, v6, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_5
    const/16 v18, 0x2

    aput-object v9, v5, v18

    if-nez v4, :cond_7

    move-object v1, v15

    goto :goto_6

    .line 131
    :cond_7
    invoke-static {v4, v1, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_6
    const/4 v9, 0x3

    aput-object v1, v5, v9

    if-nez v4, :cond_8

    move-object v1, v3

    goto :goto_7

    .line 132
    :cond_8
    invoke-static {v4, v6, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_7
    const/4 v6, 0x4

    aput-object v1, v5, v6

    const/4 v1, 0x5

    aput-object v15, v5, v1

    .line 127
    invoke-static {v5}, Lcom/novagrab/core/ItemId;->title([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v14, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    const-string v1, "cover"

    .line 136
    invoke-static {v11, v1, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 137
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_9

    .line 138
    invoke-static {v12, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    invoke-static {v6}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 139
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_9

    const/4 v9, 0x0

    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    const-string v6, "src"

    invoke-static {v5, v6, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 141
    :cond_9
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const-string v9, "url"

    if-eqz v6, :cond_a

    const-string v6, "pics"

    .line 142
    invoke-interface {v10, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 143
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_a

    const/4 v10, 0x0

    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    invoke-static {v5, v9, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_8

    :cond_a
    const/4 v10, 0x0

    .line 145
    :goto_8
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-static {v7, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    invoke-static {v5, v9, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 146
    :cond_b
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c

    if-eqz v4, :cond_c

    invoke-static {v4, v1, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 147
    :cond_c
    iput-object v5, v14, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    const-string v1, "pub_ts"

    const-wide/16 v4, 0x0

    .line 149
    invoke-static {v13, v1, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v11

    iput-wide v11, v14, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    .line 150
    iget-wide v11, v14, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    cmp-long v1, v11, v4

    if-gtz v1, :cond_d

    invoke-static {v7}, Lcom/novagrab/core/SpaceApi;->pubdateOf(Ljava/util/Map;)J

    move-result-wide v4

    iput-wide v4, v14, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    :cond_d
    const-string v1, "module_stat"

    .line 152
    invoke-static {v8, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 153
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    const-string v5, "like"

    const-string v6, "view"

    const-wide/16 v8, -0x1

    if-nez v4, :cond_f

    const-string v3, "play"

    .line 154
    invoke-static {v1, v3}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "count"

    invoke-static {v3, v4, v8, v9}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v11

    const-wide/16 v15, 0x0

    cmp-long v3, v11, v15

    if-gez v3, :cond_e

    .line 155
    invoke-static {v1, v6}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    invoke-static {v3, v4, v8, v9}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v11

    .line 156
    :cond_e
    iput-wide v11, v14, Lcom/novagrab/core/AuthorPage$Item;->play:J

    .line 157
    invoke-static {v1, v5}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v1, v4, v8, v9}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v14, Lcom/novagrab/core/AuthorPage$Item;->like:J

    const-wide/16 v11, 0x0

    goto :goto_9

    :cond_f
    const-string v1, "stat"

    .line 159
    invoke-static {v7, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 160
    invoke-static {v1, v6, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/ItemId;->count(Ljava/lang/String;)J

    move-result-wide v6

    const-wide/16 v11, 0x0

    cmp-long v4, v6, v11

    if-lez v4, :cond_10

    move-wide v8, v6

    .line 161
    :cond_10
    iput-wide v8, v14, Lcom/novagrab/core/AuthorPage$Item;->play:J

    .line 162
    invoke-static {v1, v5, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/ItemId;->count(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, v14, Lcom/novagrab/core/AuthorPage$Item;->like:J

    .line 164
    :goto_9
    iget-object v1, v0, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {v1, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p2

    move v6, v10

    move-wide v3, v11

    goto/16 :goto_1

    .line 166
    :cond_11
    iget-object v1, v0, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    sget-object v1, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    iput-object v1, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    :cond_12
    return-void
.end method

.method private static pubdateOf(Ljava/util/Map;)J
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)J"
        }
    .end annotation

    const-string v0, "pub_time"

    const-wide/16 v1, 0x0

    .line 466
    invoke-static {p0, v0, v1, v2}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v5, v3, v1

    if-lez v5, :cond_0

    return-wide v3

    :cond_0
    const-string v3, ""

    .line 469
    invoke-static {p0, v0, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 470
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-wide v1

    .line 472
    :cond_1
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    sget-object v4, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v0, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 473
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v3

    :catch_0
    return-wide v1
.end method

.method private static retryable(Lcom/novagrab/core/TabState;)Z
    .locals 2

    sget-object v0, Lcom/novagrab/core/TabState;->RISK_412:Lcom/novagrab/core/TabState;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/novagrab/core/TabState;->RISK_352:Lcom/novagrab/core/TabState;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/novagrab/core/TabState;->NET_ERROR:Lcom/novagrab/core/TabState;

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/novagrab/core/TabState;->HTTP_ERROR:Lcom/novagrab/core/TabState;

    if-eq p0, v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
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

    .line 428
    :try_start_0
    iget-object p0, p0, Lcom/novagrab/core/SpaceApi;->bili:Lcom/novagrab/core/BiliApi;

    invoke-virtual {p0}, Lcom/novagrab/core/BiliApi;->wbi()Lcom/novagrab/core/Wbi;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-virtual {p0, p1, v0, v1}, Lcom/novagrab/core/Wbi;->sign(Ljava/util/Map;J)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lcom/novagrab/core/GrabException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 430
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 431
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 432
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_0

    const/16 v1, 0x26

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 433
    :cond_0
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3d

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/Wbi;->filterValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 435
    :cond_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public card(Ljava/lang/String;)Ljava/util/Map;
    .locals 10

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, ""

    const-string v2, "note"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "name"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "face"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "sign"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "level"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "\u2014"

    const-string v2, "fans"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "following"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "archives"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "no mid"

    const-string v2, "note"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_1
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Accept"

    const-string v2, "application/json, text/plain, */*"

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Accept-Language"

    const-string v2, "zh-CN,zh;q=0.9"

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v1, "https://space.bilibili.com/"

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v1, "Referer"

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v1, "https://api.bilibili.com/x/web-interface/card?mid="

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v3}, Lcom/novagrab/core/SpaceApi;->jsonOf(Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v6

    const-string v1, "data"

    invoke-static {v6, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v7

    const-string v1, "card"

    invoke-static {v7, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v8

    const-string v1, "level_info"

    invoke-static {v8, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v9

    const-string v1, "name"

    const-string v2, ""

    invoke-static {v8, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "name"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "face"

    const-string v2, ""

    invoke-static {v8, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "face"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "sign"

    const-string v2, ""

    invoke-static {v8, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "sign"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "fans"

    const-wide/16 v4, -0x1

    invoke-static {v8, v1, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fans"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "attention"

    const-wide/16 v4, -0x1

    invoke-static {v8, v1, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "following"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "archive_count"

    const-wide/16 v4, -0x1

    invoke-static {v7, v1, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "archives"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "current_level"

    const-wide/16 v4, -0x1

    invoke-static {v9, v1, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-ltz v8, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Lv."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "level"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const-string v1, "name"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "card"

    const-string v2, "note"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://api.bilibili.com/x/relation/stat?vmid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v3}, Lcom/novagrab/core/SpaceApi;->jsonOf(Ljava/lang/String;Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "data"

    invoke-static {v1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "follower"

    const-wide/16 v4, -0x1

    invoke-static {v1, v2, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v2

    const-string v4, "fans"

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "following"

    const-wide/16 v4, -0x1

    invoke-static {v1, v2, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v2

    const-string v4, "following"

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "stat"

    const-string v2, "note"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public dynamics(J)Lcom/novagrab/core/SpaceApi$R;
    .locals 3

    const-string v0, ""

    invoke-virtual {p0, p1, p2, v0}, Lcom/novagrab/core/SpaceApi;->dynamics(JLjava/lang/String;)Lcom/novagrab/core/SpaceApi$R;

    move-result-object v0

    return-object v0
.end method

.method public dynamics(JLjava/lang/String;)Lcom/novagrab/core/SpaceApi$R;
    .locals 12

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://space.bilibili.com/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez p3, :cond_0

    const-string p3, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://api.bilibili.com/x/polymer/web-dynamic/v1/feed/space?host_mid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "&features=itemOpusStyle,listOnlyfans,opusBigCover,onlyfansVote"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "&offset="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "dynamic"

    invoke-direct {p0, v3, v2, v1}, Lcom/novagrab/core/SpaceApi;->fetch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$R;

    move-result-object v2

    iget-object v3, v2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v4, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-ne v3, v4, :cond_4

    const/4 v3, 0x1

    invoke-direct {p0, v2, v3}, Lcom/novagrab/core/SpaceApi;->parseDynamicItems(Lcom/novagrab/core/SpaceApi$R;Z)V

    iget-boolean v3, v2, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    if-eqz v3, :cond_4

    iget-object v3, v2, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    const-string v4, "data"

    invoke-static {v3, v4}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "offset"

    const-string v5, ""

    invoke-static {v3, v4, v5}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    goto :goto_2

    :cond_2
    iput-object v3, v2, Lcom/novagrab/core/SpaceApi$R;->cursor:Ljava/lang/String;

    :goto_2
    iget-object v3, v2, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    return-object v2

    :cond_3
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    return-object v2

    :cond_4
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    return-object v2

    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://api.bilibili.com/x/polymer/web-dynamic/v1/opus/feed/space?host_mid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "dynamic"

    invoke-direct {p0, v4, v3, v1}, Lcom/novagrab/core/SpaceApi;->fetch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$R;

    move-result-object v3

    iget-object v4, v3, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v5, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-ne v4, v5, :cond_7

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4}, Lcom/novagrab/core/SpaceApi;->parseDynamicItems(Lcom/novagrab/core/SpaceApi$R;Z)V

    iget-object v4, v3, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    iget-object v4, v2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v5, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq v4, v5, :cond_6

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u5bcc\u7248\u52a8\u6001\u63a5\u53e3 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\uff0c\u5df2\u9000\u56de opus \u7cbe\u7b80\u7248\uff1a\u6ca1\u6709 bvid/aid"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    :cond_6
    return-object v3

    :cond_7
    iget-object v4, v2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v5, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-ne v4, v5, :cond_8

    return-object v2

    :cond_8
    iget-object v4, v2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v5, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    if-ne v4, v5, :cond_9

    move-object v2, v3

    :cond_9
    return-object v2
.end method

.method public favFolders(J)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lcom/novagrab/core/SpaceApi$Folder;",
            ">;"
        }
    .end annotation

    .line 269
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://api.bilibili.com/x/v3/fav/folder/created/list-all?up_mid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://space.bilibili.com/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/novagrab/core/SpaceApi;->fetchData(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 271
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const-string p2, "list"

    .line 272
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 273
    invoke-static {p2}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    .line 274
    new-instance v0, Lcom/novagrab/core/SpaceApi$Folder;

    invoke-direct {v0}, Lcom/novagrab/core/SpaceApi$Folder;-><init>()V

    const-string v1, "id"

    const-wide/16 v2, 0x0

    .line 275
    invoke-static {p2, v1, v2, v3}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/novagrab/core/SpaceApi$Folder;->id:J

    const-string v1, "title"

    const-string v4, ""

    .line 276
    invoke-static {p2, v1, v4}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/novagrab/core/SpaceApi$Folder;->title:Ljava/lang/String;

    const-string v1, "media_count"

    .line 277
    invoke-static {p2, v1, v2, v3}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    long-to-int p2, v4

    iput p2, v0, Lcom/novagrab/core/SpaceApi$Folder;->count:I

    .line 278
    iget-wide v4, v0, Lcom/novagrab/core/SpaceApi$Folder;->id:J

    cmp-long p2, v4, v2

    if-eqz p2, :cond_0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method public favFoldersR(J)Lcom/novagrab/core/SpaceApi$R;
    .locals 6

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://api.bilibili.com/x/v3/fav/folder/created/list-all?up_mid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://space.bilibili.com/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "fav"

    invoke-direct {p0, p2, v0, p1}, Lcom/novagrab/core/SpaceApi;->fetch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$R;

    move-result-object p0

    .line 254
    iget-object p1, p0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object p2, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq p1, p2, :cond_0

    return-object p0

    .line 255
    :cond_0
    iget-object p1, p0, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    const-string p2, "data"

    invoke-static {p1, p2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    const-string p2, "list"

    .line 256
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 257
    invoke-static {p2}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    .line 258
    new-instance v0, Lcom/novagrab/core/SpaceApi$Folder;

    invoke-direct {v0}, Lcom/novagrab/core/SpaceApi$Folder;-><init>()V

    const-string v1, "id"

    const-wide/16 v2, 0x0

    .line 259
    invoke-static {p2, v1, v2, v3}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/novagrab/core/SpaceApi$Folder;->id:J

    const-string v1, "title"

    const-string v4, ""

    .line 260
    invoke-static {p2, v1, v4}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/novagrab/core/SpaceApi$Folder;->title:Ljava/lang/String;

    const-string v1, "media_count"

    .line 261
    invoke-static {p2, v1, v2, v3}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    long-to-int p2, v4

    iput p2, v0, Lcom/novagrab/core/SpaceApi$Folder;->count:I

    .line 262
    iget-wide v4, v0, Lcom/novagrab/core/SpaceApi$Folder;->id:J

    cmp-long p2, v4, v2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/novagrab/core/SpaceApi$R;->folders:Ljava/util/List;

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 264
    :cond_2
    iget-object p1, p0, Lcom/novagrab/core/SpaceApi$R;->folders:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p1, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    iput-object p1, p0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    :cond_3
    return-object p0
.end method

.method public favItems(JI)Lcom/novagrab/core/SpaceApi$R;
    .locals 7

    .line 284
    new-instance v0, Lcom/novagrab/core/SpaceApi$R;

    const-string v1, "fav"

    invoke-direct {v0, v1}, Lcom/novagrab/core/SpaceApi$R;-><init>(Ljava/lang/String;)V

    .line 285
    iput p3, v0, Lcom/novagrab/core/SpaceApi$R;->page:I

    .line 286
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://api.bilibili.com/x/v3/fav/resource/list?media_id="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "&pn="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "&ps=20&platform=web&order=mtime&type=0&tid=0"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "https://space.bilibili.com/"

    invoke-direct {p0, v1, p1, p2}, Lcom/novagrab/core/SpaceApi;->fetch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$R;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/novagrab/core/SpaceApi;->fill(Lcom/novagrab/core/SpaceApi$R;Lcom/novagrab/core/SpaceApi$R;)V

    .line 289
    iget-object p0, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object p1, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq p0, p1, :cond_0

    return-object v0

    .line 290
    :cond_0
    iget-object p0, v0, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    const-string p1, "data"

    invoke-static {p0, p1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "medias"

    .line 291
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 292
    invoke-static {p2}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    .line 293
    new-instance p3, Lcom/novagrab/core/AuthorPage$Item;

    invoke-direct {p3}, Lcom/novagrab/core/AuthorPage$Item;-><init>()V

    const-string v1, "id"

    const-string v2, ""

    .line 294
    invoke-static {p2, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p3, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    const-string v1, "bvid"

    .line 295
    invoke-static {p2, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 296
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v1, "bv_id"

    invoke-static {p2, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 297
    :cond_1
    iput-object v1, p3, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    const-string v1, "title"

    .line 298
    invoke-static {p2, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p3, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    const-string v1, "cover"

    .line 299
    invoke-static {p2, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p3, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    const-string v1, "pubtime"

    const-wide/16 v3, 0x0

    .line 300
    invoke-static {p2, v1, v3, v4}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p3, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    const-string v1, "duration"

    const-wide/16 v3, -0x1

    .line 301
    invoke-static {p2, v1, v3, v4}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, p3, Lcom/novagrab/core/AuthorPage$Item;->durationSec:J

    const-string v1, "upper"

    .line 302
    invoke-static {p2, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v5, "name"

    invoke-static {v1, v5, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p3, Lcom/novagrab/core/AuthorPage$Item;->upper:Ljava/lang/String;

    const-string v1, "cnt_info"

    .line 303
    invoke-static {p2, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    const-string v1, "play"

    invoke-static {p2, v1, v3, v4}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p3, Lcom/novagrab/core/AuthorPage$Item;->play:J

    .line 304
    iget-object p2, v0, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const-string p1, "has_more"

    const/4 p2, 0x0

    .line 306
    invoke-static {p0, p1, p2}, Lcom/novagrab/core/Json;->bool(Ljava/util/Map;Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v0, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    .line 307
    iget-object p0, v0, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    :cond_3
    return-object v0
.end method

.method public liked(J)Lcom/novagrab/core/SpaceApi$R;
    .locals 7

    .line 314
    new-instance v0, Lcom/novagrab/core/SpaceApi$R;

    const-string v1, "like"

    invoke-direct {v0, v1}, Lcom/novagrab/core/SpaceApi$R;-><init>(Ljava/lang/String;)V

    .line 315
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://api.bilibili.com/x/space/like/video?vmid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "&pn=1&ps=20"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://space.bilibili.com/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, v2, p1}, Lcom/novagrab/core/SpaceApi;->fetch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$R;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/novagrab/core/SpaceApi;->fill(Lcom/novagrab/core/SpaceApi$R;Lcom/novagrab/core/SpaceApi$R;)V

    .line 317
    iget-object p0, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object p1, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq p0, p1, :cond_0

    return-object v0

    .line 318
    :cond_0
    iget-object p0, v0, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    const-string p1, "data"

    invoke-static {p0, p1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "list"

    .line 319
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    .line 320
    invoke-static {p1}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 321
    new-instance p2, Lcom/novagrab/core/AuthorPage$Item;

    invoke-direct {p2}, Lcom/novagrab/core/AuthorPage$Item;-><init>()V

    const-string v1, "aid"

    const-string v2, ""

    .line 322
    invoke-static {p1, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    const-string v1, "title"

    .line 323
    invoke-static {p1, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    const-string v1, "pic"

    .line 324
    invoke-static {p1, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    const-string v1, "pubdate"

    const-wide/16 v3, 0x0

    .line 325
    invoke-static {p1, v1, v3, v4}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p2, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    const-string v1, "duration"

    const-wide/16 v3, -0x1

    .line 326
    invoke-static {p1, v1, v3, v4}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, p2, Lcom/novagrab/core/AuthorPage$Item;->durationSec:J

    const-string v1, "owner"

    .line 327
    invoke-static {p1, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v5, "name"

    invoke-static {v1, v5, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p2, Lcom/novagrab/core/AuthorPage$Item;->upper:Ljava/lang/String;

    const-string v1, "stat"

    .line 328
    invoke-static {p1, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    const-string v1, "view"

    .line 329
    invoke-static {p1, v1, v3, v4}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p2, Lcom/novagrab/core/AuthorPage$Item;->play:J

    .line 330
    iget-object p1, v0, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 332
    iput-boolean p0, v0, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    .line 333
    iget-object p0, v0, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    iput-object p0, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    :cond_2
    return-object v0
.end method

.method public opusDetail(Ljava/lang/String;)Lcom/novagrab/core/OpusDetail;
    .locals 4

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://api.bilibili.com/x/polymer/web-dynamic/v1/opus/detail?id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&timezone_offset=-480"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 174
    new-instance v1, Lcom/novagrab/core/OpusDetail;

    invoke-direct {v1}, Lcom/novagrab/core/OpusDetail;-><init>()V

    .line 175
    iput-object p1, v1, Lcom/novagrab/core/OpusDetail;->oid:Ljava/lang/String;

    .line 176
    iput-object v0, v1, Lcom/novagrab/core/OpusDetail;->url:Ljava/lang/String;

    .line 177
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://www.bilibili.com/opus/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "opus"

    invoke-direct {p0, v3, v0, v2}, Lcom/novagrab/core/SpaceApi;->fetch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$R;

    move-result-object p0

    .line 178
    iget v2, p0, Lcom/novagrab/core/SpaceApi$R;->http:I

    iput v2, v1, Lcom/novagrab/core/OpusDetail;->http:I

    .line 179
    iget-object v2, p0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    iput-object v2, v1, Lcom/novagrab/core/OpusDetail;->state:Lcom/novagrab/core/TabState;

    .line 180
    iget-object v2, p0, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    :goto_0
    iput-object v2, v1, Lcom/novagrab/core/OpusDetail;->note:Ljava/lang/String;

    .line 181
    iget-object v2, p0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v3, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq v2, v3, :cond_1

    return-object v1

    .line 182
    :cond_1
    iget-object v1, p0, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    iget p0, p0, Lcom/novagrab/core/SpaceApi$R;->http:I

    invoke-static {v1, p0, v0}, Lcom/novagrab/core/OpusDetail;->parse(Ljava/util/Map;ILjava/lang/String;)Lcom/novagrab/core/OpusDetail;

    move-result-object p0

    .line 183
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p0, Lcom/novagrab/core/OpusDetail;->oid:Ljava/lang/String;

    :cond_2
    iput-object p1, p0, Lcom/novagrab/core/OpusDetail;->oid:Ljava/lang/String;

    return-object p0
.end method

.method public opusVideoId(Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$R;
    .locals 4

    .line 188
    new-instance v0, Lcom/novagrab/core/SpaceApi$R;

    const-string v1, "dynamic"

    invoke-direct {v0, v1}, Lcom/novagrab/core/SpaceApi$R;-><init>(Ljava/lang/String;)V

    .line 189
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://api.bilibili.com/x/polymer/web-dynamic/v1/opus/detail?timezone_offset=-480&id="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "https://www.bilibili.com/"

    invoke-direct {p0, v1, p1, v2}, Lcom/novagrab/core/SpaceApi;->fetch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$R;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/novagrab/core/SpaceApi;->fill(Lcom/novagrab/core/SpaceApi$R;Lcom/novagrab/core/SpaceApi$R;)V

    .line 191
    iget-object p0, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object p1, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq p0, p1, :cond_0

    return-object v0

    .line 192
    :cond_0
    iget-object p0, v0, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    const-string p1, "data"

    invoke-static {p0, p1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "item"

    .line 193
    invoke-static {p0, p1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "modules"

    .line 194
    invoke-static {p0, p1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "module_dynamic"

    invoke-static {v1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    const-string v3, "major"

    if-eqz v1, :cond_1

    .line 195
    invoke-static {p0, v3}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    goto :goto_0

    .line 196
    :cond_1
    invoke-static {p0, p1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p1, v3}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    :goto_0
    const-string v1, "archive"

    .line 197
    invoke-static {p1, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    const-string v1, "bvid"

    const-string v2, ""

    .line 198
    invoke-static {p1, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/core/ItemId;->bvid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 199
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p1, "jump_url"

    invoke-static {p0, p1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/ItemId;->bvid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 200
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    .line 201
    new-instance p0, Lcom/novagrab/core/AuthorPage$Item;

    invoke-direct {p0}, Lcom/novagrab/core/AuthorPage$Item;-><init>()V

    .line 202
    iput-object p1, p0, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    .line 203
    iget-object v1, v0, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    const-string v2, "opus \u8be6\u60c5\u91cc\u4e5f\u6ca1\u6709 bvid"

    :cond_4
    iput-object v2, v0, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    return-object v0
.end method

.method public submissions(JII)Lcom/novagrab/core/SpaceApi$R;
    .locals 11

    const/4 v5, 0x0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "appkey=1d8b6e7d45233436&build=6000000&mobi_app=android&platform=android&pn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "&ps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "&ts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v3, 0x3e8

    div-long/2addr v6, v3

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "&vmid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "560c52ccd288fed045859ed18bffd973"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/Wbi;->md5Hex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://app.bilibili.com/x/v2/space?"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "&sign="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "https://space.bilibili.com/"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "/video"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "archive"

    invoke-direct {p0, v3, v0, v1}, Lcom/novagrab/core/SpaceApi;->fetch(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/SpaceApi$R;

    move-result-object v2

    iget-object v3, v2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    invoke-static {v3}, Lcom/novagrab/core/SpaceApi;->retryable(Lcom/novagrab/core/TabState;)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v5, v5, 0x1

    const/4 v3, 0x2

    if-le v5, v3, :cond_0

    const-wide/16 v6, 0x384

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    goto/16 :goto_0

    :cond_0
    iget-object v0, v2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v1, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq v0, v1, :cond_1

    return-object v2

    :cond_1
    iget-object v0, v2, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    const-string v1, "data"

    invoke-static {v0, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    const-string v0, "archive"

    invoke-static {v3, v0}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    const-string v0, "count"

    const-wide/16 v4, -0x1

    invoke-static {v3, v0, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    long-to-int v0, v4

    iput v0, v2, Lcom/novagrab/core/SpaceApi$R;->total:I

    const-string v0, "item"

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    const-string v3, "arc keys "

    invoke-static {v3, v1}, Lcom/novagrab/Diag;->logMap(Ljava/lang/String;Ljava/util/Map;)V

    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const-string v7, ""

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v8

    new-instance v9, Lcom/novagrab/core/AuthorPage$Item;

    invoke-direct {v9}, Lcom/novagrab/core/AuthorPage$Item;-><init>()V

    const-string v0, "bvid"

    invoke-static {v8, v0, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    const-string v0, "param"

    invoke-static {v8, v0, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    const-string v0, "title"

    invoke-static {v8, v0, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    const-string v0, "author"

    invoke-static {v8, v0, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lcom/novagrab/core/AuthorPage$Item;->upper:Ljava/lang/String;

    const-string v0, "cover"

    invoke-static {v8, v0, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "pic"

    invoke-static {v8, v3, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    :cond_3
    iget-object v3, v9, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    invoke-static {v3, v1, v0}, Lcom/novagrab/Diag;->pic(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "duration"

    const-wide/16 v4, 0x0

    invoke-static {v8, v0, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v9, Lcom/novagrab/core/AuthorPage$Item;->durationSec:J

    const-string v0, "play"

    const-wide/16 v4, -0x1

    invoke-static {v8, v0, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v9, Lcom/novagrab/core/AuthorPage$Item;->play:J

    const-string v0, "ctime"

    const-wide/16 v4, 0x0

    invoke-static {v8, v0, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v9, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    iget-object v0, v2, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v0, v2, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, v2, Lcom/novagrab/core/SpaceApi$R;->total:I

    if-lez v1, :cond_5

    if-lt v0, p4, :cond_6

    const/4 v0, 0x0

    goto :goto_2

    :cond_5
    mul-int/lit8 v3, p3, 0x14

    if-ge v3, v1, :cond_6

    const/4 v0, 0x0

    goto :goto_2

    :cond_6
    const/4 v0, 0x1

    :goto_2
    iput-boolean v0, v2, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    iget-object v0, v2, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_7

    sget-object v1, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    goto :goto_3

    :cond_7
    sget-object v1, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    :goto_3
    iput-object v1, v2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "arc pn="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " items="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " total="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v2, Lcom/novagrab/core/SpaceApi$R;->total:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    return-object v2
.end method
