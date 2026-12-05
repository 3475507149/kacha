.class public final Lcom/novagrab/core/BiliApi;
.super Ljava/lang/Object;
.source "BiliApi.java"


# static fields
.field private static final BV_S:[I

.field private static final BV_TABLE:Ljava/lang/String; = "fZodR9XQDSUm21yCkr6zBqiveYah8bt4xsWpHnJE7jL5VG3guMTKNPAwcF"

.field public static final REFERER:Ljava/lang/String; = "https://www.bilibili.com/"

.field public static final UA_DESKTOP:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"


# instance fields
.field private final buvid:Ljava/lang/String;

.field private final creds:Lcom/novagrab/core/Creds;

.field private final http:Lcom/novagrab/core/HttpClient;

.field private wbi:Lcom/novagrab/core/Wbi;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 134
    fill-array-data v0, :array_0

    sput-object v0, Lcom/novagrab/core/BiliApi;->BV_S:[I

    return-void

    nop

    :array_0
    .array-data 4
        0xb
        0xa
        0x3
        0x8
        0x4
        0x6
    .end array-data
.end method

.method public constructor <init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/Creds;Ljava/lang/String;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/novagrab/core/BiliApi;->http:Lcom/novagrab/core/HttpClient;

    if-nez p2, :cond_0

    .line 27
    sget-object p2, Lcom/novagrab/core/Creds;->EMPTY:Lcom/novagrab/core/Creds;

    :cond_0
    iput-object p2, p0, Lcom/novagrab/core/BiliApi;->creds:Lcom/novagrab/core/Creds;

    if-nez p3, :cond_1

    const-string p1, ""

    goto :goto_0

    .line 28
    :cond_1
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/novagrab/core/BiliApi;->buvid:Ljava/lang/String;

    return-void
.end method

.method private api(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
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

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/novagrab/core/BiliApi;->http:Lcom/novagrab/core/HttpClient;

    invoke-virtual {p0, p2}, Lcom/novagrab/core/BiliApi;->headers(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p1
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 70
    iget p2, p1, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v0, 0x19c

    if-eq p2, v0, :cond_4

    .line 71
    iget p2, p1, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v0, 0x193

    if-eq p2, v0, :cond_3

    .line 72
    iget p2, p1, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v0, 0x1f4

    if-ge p2, v0, :cond_2

    .line 73
    iget-object p1, p1, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    invoke-static {p1}, Lcom/novagrab/core/Json;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 74
    invoke-static {p1}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    const-string p2, "code"

    .line 75
    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/16 v0, -0x3e7

    .line 76
    invoke-static {p1, p2, v0, v1}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v0

    long-to-int p2, v0

    if-nez p2, :cond_0

    return-object p1

    :cond_0
    const-string v0, "message"

    const-string v1, ""

    .line 77
    invoke-static {p1, v0, v1}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/novagrab/core/BiliApi;->mapApiError(ILjava/lang/String;)Lcom/novagrab/core/GrabException;

    move-result-object p0

    throw p0

    .line 75
    :cond_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    const-string p2, "\u54cd\u5e94\u91cc\u6ca1\u6709 code \u5b57\u6bb5"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 72
    :cond_2
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p2, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HTTP "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/novagrab/core/HttpResp;->code:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u670d\u52a1\u7aef\u9519\u8bef"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 71
    :cond_3
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->BLOCKED_403:Lcom/novagrab/core/ErrorKind;

    const-string p2, "HTTP 403"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 70
    :cond_4
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

    const-string p2, "HTTP 412\uff08\u63a5\u53e3\u8981\u6c42\u767b\u5f55\u6001\u6216\u66f4\u5b8c\u6574\u7684 cookie\uff09"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 68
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

    .line 66
    :catch_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->TIMEOUT:Lcom/novagrab/core/ErrorKind;

    const-string p2, "B\u7ad9\u63a5\u53e3"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method

.method public static av2bv(J)Ljava/lang/String;
    .locals 8

    const-wide/32 v0, 0xa93b324

    xor-long/2addr p0, v0

    const-wide v0, 0x2084007c0L

    add-long/2addr p0, v0

    const-string v0, "BV1  4 1 7  "

    .line 138
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v3, :cond_1

    const-wide/16 v3, 0x1

    move v5, v1

    :goto_1
    const-wide/16 v6, 0x3a

    if-ge v5, v2, :cond_0

    mul-long/2addr v3, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 142
    :cond_0
    sget-object v5, Lcom/novagrab/core/BiliApi;->BV_S:[I

    aget v5, v5, v2

    div-long v3, p0, v3

    rem-long/2addr v3, v6

    long-to-int v3, v3

    const-string v4, "fZodR9XQDSUm21yCkr6zBqiveYah8bt4xsWpHnJE7jL5VG3guMTKNPAwcF"

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    aput-char v3, v0, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 144
    :cond_1
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public static codecName(ILjava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x7

    const-string v1, "AVC/H.264"

    if-eq p0, v0, :cond_7

    const/16 v0, 0xc

    const-string v2, "HEVC/H.265"

    if-eq p0, v0, :cond_6

    const/16 v0, 0xd

    const-string v3, "AV1"

    if-eq p0, v0, :cond_5

    if-eqz p1, :cond_0

    const-string p0, "av01"

    .line 346
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v3

    :cond_0
    if-eqz p1, :cond_1

    const-string p0, "hvc1"

    .line 347
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-object v2

    :cond_1
    if-eqz p1, :cond_2

    const-string p0, "avc1"

    .line 348
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    return-object v1

    :cond_2
    if-eqz p1, :cond_3

    .line 349
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    const-string p1, "\u672a\u77e5\u7f16\u7801"

    :cond_4
    return-object p1

    :cond_5
    return-object v3

    :cond_6
    return-object v2

    :cond_7
    return-object v1
.end method

.method private static https(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-string v0, "//"

    .line 217
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v0, "http://"

    .line 218
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method private mapApiError(ILjava/lang/String;)Lcom/novagrab/core/GrabException;
    .locals 4

    const/16 p0, -0x19c

    const-string v0, " "

    const-string v1, "code "

    if-eq p1, p0, :cond_4

    const/16 p0, -0x160

    if-eq p1, p0, :cond_4

    const/16 p0, -0x65

    if-eq p1, p0, :cond_3

    const p0, 0xf232

    if-eq p1, p0, :cond_2

    const p0, 0xf234

    if-eq p1, p0, :cond_2

    const/16 p0, -0x194

    if-eq p1, p0, :cond_2

    const/16 p0, -0x193

    if-eq p1, p0, :cond_1

    const/16 p0, -0x191

    if-eq p1, p0, :cond_4

    const/16 p0, -0x190

    if-eq p1, p0, :cond_0

    .line 98
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v2, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    return-object p0

    .line 96
    :cond_0
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "code -400 \u53c2\u6570\u88ab\u62d2\u7edd\uff08\u63a5\u53e3\u53ef\u80fd\u6539\u4e86\uff09\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    return-object p0

    .line 94
    :cond_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->BLOCKED_403:Lcom/novagrab/core/ErrorKind;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "code -403 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    return-object p0

    .line 86
    :cond_2
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v2, Lcom/novagrab/core/ErrorKind;->NOT_FOUND:Lcom/novagrab/core/ErrorKind;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    return-object p0

    .line 88
    :cond_3
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->LOGIN_REQUIRED:Lcom/novagrab/core/ErrorKind;

    const-string p2, "code -101 \u672a\u767b\u5f55"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    return-object p0

    .line 92
    :cond_4
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v2, Lcom/novagrab/core/ErrorKind;->RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    return-object p0
.end method

.method private navRaw()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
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

    .line 48
    :try_start_0
    iget-object v0, p0, Lcom/novagrab/core/BiliApi;->http:Lcom/novagrab/core/HttpClient;

    const-string v1, "https://api.bilibili.com/x/web-interface/nav"

    const-string v2, "https://www.bilibili.com/"

    invoke-virtual {p0, v2}, Lcom/novagrab/core/BiliApi;->headers(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    iget v0, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v1, 0x19c

    if-eq v0, v1, :cond_1

    .line 55
    iget v0, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v1, 0x190

    if-ge v0, v1, :cond_0

    .line 56
    iget-object p0, p0, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    invoke-static {p0}, Lcom/novagrab/core/Json;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 55
    :cond_0
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->BLOCKED_403:Lcom/novagrab/core/ErrorKind;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HTTP "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/HttpResp;->code:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0

    .line 54
    :cond_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v0, Lcom/novagrab/core/ErrorKind;->RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

    const-string v1, "HTTP 412\uff08\u63a5\u53e3\u8981\u6c42\u767b\u5f55\u6001\u6216\u66f4\u5b8c\u6574\u7684 cookie\uff09"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 52
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0

    .line 50
    :catch_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v0, Lcom/novagrab/core/ErrorKind;->TIMEOUT:Lcom/novagrab/core/ErrorKind;

    const-string v1, "B\u7ad9 nav"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method

.method public static qnLabel(ILjava/util/List;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x6

    if-eq p0, v0, :cond_9

    const/16 v0, 0x10

    if-eq p0, v0, :cond_8

    const/16 v0, 0x20

    if-eq p0, v0, :cond_7

    const/16 v0, 0x40

    if-eq p0, v0, :cond_6

    const/16 v0, 0x4a

    if-eq p0, v0, :cond_5

    const/16 v0, 0x50

    if-eq p0, v0, :cond_4

    const/16 v0, 0x70

    if-eq p0, v0, :cond_3

    const/16 v0, 0x74

    if-eq p0, v0, :cond_2

    const/16 v0, 0x78

    if-eq p0, v0, :cond_1

    packed-switch p0, :pswitch_data_0

    if-eqz p1, :cond_0

    .line 368
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 369
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "qn"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_0
    const-string p0, "8K"

    return-object p0

    :pswitch_1
    const-string p0, "\u675c\u6bd4\u89c6\u754c"

    return-object p0

    :pswitch_2
    const-string p0, "HDR"

    return-object p0

    :cond_1
    const-string p0, "4K"

    return-object p0

    :cond_2
    const-string p0, "1080P60"

    return-object p0

    :cond_3
    const-string p0, "1080P+"

    return-object p0

    :cond_4
    const-string p0, "1080P"

    return-object p0

    :cond_5
    const-string p0, "720P60"

    return-object p0

    :cond_6
    const-string p0, "720P"

    return-object p0

    :cond_7
    const-string p0, "480P"

    return-object p0

    :cond_8
    const-string p0, "360P"

    return-object p0

    :cond_9
    const-string p0, "240P"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x7d
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public danmaku(J)Lcom/novagrab/core/DanmakuSet;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://comment.bilibili.com/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ".xml"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 379
    :try_start_0
    iget-object p2, p0, Lcom/novagrab/core/BiliApi;->http:Lcom/novagrab/core/HttpClient;

    const-string v0, "https://www.bilibili.com/"

    invoke-virtual {p0, v0}, Lcom/novagrab/core/BiliApi;->headers(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p2, p1, p0}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 385
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 p2, 0x194

    if-ne p1, p2, :cond_0

    new-instance p0, Lcom/novagrab/core/DanmakuSet;

    invoke-direct {p0}, Lcom/novagrab/core/DanmakuSet;-><init>()V

    return-object p0

    .line 386
    :cond_0
    invoke-virtual {p0}, Lcom/novagrab/core/HttpResp;->ok()Z

    move-result p1

    if-nez p1, :cond_2

    .line 387
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 p2, 0x19c

    if-ne p1, p2, :cond_1

    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

    const-string p2, "\u5f39\u5e55\u63a5\u53e3 412"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 388
    :cond_1
    new-instance p1, Lcom/novagrab/core/GrabException;

    sget-object p2, Lcom/novagrab/core/ErrorKind;->BLOCKED_403:Lcom/novagrab/core/ErrorKind;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5f39\u5e55\u63a5\u53e3 HTTP "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/HttpResp;->code:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p1

    .line 390
    :cond_2
    iget-object p0, p0, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    invoke-static {p0}, Lcom/novagrab/core/DanmakuSet;->parse(Ljava/lang/String;)Lcom/novagrab/core/DanmakuSet;

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    .line 383
    new-instance p1, Lcom/novagrab/core/GrabException;

    sget-object p2, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p1

    .line 381
    :catch_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->TIMEOUT:Lcom/novagrab/core/ErrorKind;

    const-string p2, "\u5f39\u5e55\u63a5\u53e3"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method

.method public headers(Ljava/lang/String;)Ljava/util/Map;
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

    .line 34
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 35
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p1, :cond_0

    const-string p1, "https://www.bilibili.com/"

    :cond_0
    const-string v1, "Referer"

    .line 36
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "Accept"

    const-string v1, "application/json, text/plain, */*"

    .line 37
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "Accept-Language"

    const-string v1, "zh-CN,zh;q=0.9"

    .line 38
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    iget-object p1, p0, Lcom/novagrab/core/BiliApi;->creds:Lcom/novagrab/core/Creds;

    iget-object p0, p0, Lcom/novagrab/core/BiliApi;->buvid:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/novagrab/core/Creds;->cookieHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 40
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "Cookie"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method public headersMobi(Ljava/lang/String;)Ljava/util/Map;
    .locals 3

    invoke-virtual {p0, p1}, Lcom/novagrab/core/BiliApi;->headers(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Sec-Fetch-Site"

    const-string v2, "same-site"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public info(Ljava/lang/String;I)Lcom/novagrab/core/VideoInfo;
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 150
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "av"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 151
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "aid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 152
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bvid="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 153
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://api.bilibili.com/x/web-interface/view?"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://www.bilibili.com/video/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/novagrab/core/BiliApi;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "data"

    .line 155
    invoke-static {v1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 156
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_8

    .line 157
    new-instance v3, Lcom/novagrab/core/VideoInfo;

    invoke-direct {v3}, Lcom/novagrab/core/VideoInfo;-><init>()V

    .line 158
    sget-object v5, Lcom/novagrab/core/Platform;->BILIBILI:Lcom/novagrab/core/Platform;

    iput-object v5, v3, Lcom/novagrab/core/VideoInfo;->platform:Lcom/novagrab/core/Platform;

    const-string v5, "bvid"

    const-string v6, ""

    .line 159
    invoke-static {v1, v5, v6}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    .line 160
    iget-object v5, v3, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    iput-object v5, v3, Lcom/novagrab/core/VideoInfo;->id:Ljava/lang/String;

    const-string v5, "aid"

    .line 161
    invoke-static {v1, v5, v6}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/novagrab/core/VideoInfo;->aid:Ljava/lang/String;

    const-string v5, "title"

    const-string v7, "(\u65e0\u6807\u9898)"

    .line 162
    invoke-static {v1, v5, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/novagrab/core/VideoInfo;->title:Ljava/lang/String;

    const-string v5, "desc"

    .line 163
    invoke-static {v1, v5, v6}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/novagrab/core/VideoInfo;->desc:Ljava/lang/String;

    const-string v5, "pic"

    .line 164
    invoke-static {v1, v5, v6}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/novagrab/core/BiliApi;->https(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/novagrab/core/VideoInfo;->coverUrl:Ljava/lang/String;

    const-string v5, "pubdate"

    const-wide/16 v7, 0x0

    .line 165
    invoke-static {v1, v5, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v9

    iput-wide v9, v3, Lcom/novagrab/core/VideoInfo;->pubdate:J

    const-string v5, "duration"

    .line 166
    invoke-static {v1, v5, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v9

    long-to-int v9, v9

    iput v9, v3, Lcom/novagrab/core/VideoInfo;->durationSec:I

    const-string v9, "owner"

    .line 167
    invoke-static {v1, v9}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v9

    const-string v10, "name"

    .line 168
    invoke-static {v9, v10, v6}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v3, Lcom/novagrab/core/VideoInfo;->authorName:Ljava/lang/String;

    const-string v10, "face"

    .line 169
    invoke-static {v9, v10, v6}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/novagrab/core/BiliApi;->https(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v3, Lcom/novagrab/core/VideoInfo;->authorAvatar:Ljava/lang/String;

    const-string v10, "mid"

    .line 171
    invoke-static {v9, v10, v6}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v3, Lcom/novagrab/core/VideoInfo;->authorId:Ljava/lang/String;

    .line 172
    iget-object v9, v3, Lcom/novagrab/core/VideoInfo;->authorId:Ljava/lang/String;

    invoke-static {v9}, Lcom/novagrab/core/AuthorLink;->spaceUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_1

    move-object v9, v6

    .line 173
    :cond_1
    iput-object v9, v3, Lcom/novagrab/core/VideoInfo;->authorUrl:Ljava/lang/String;

    const-string v9, "stat"

    .line 174
    invoke-static {v1, v9}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v9

    const-string v10, "view"

    const-wide/16 v11, -0x1

    .line 175
    invoke-static {v9, v10, v11, v12}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v3, Lcom/novagrab/core/VideoInfo;->playCount:J

    const-string v10, "danmaku"

    .line 176
    invoke-static {v9, v10, v11, v12}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v3, Lcom/novagrab/core/VideoInfo;->danmakuCount:J

    const-string v10, "like"

    .line 177
    invoke-static {v9, v10, v11, v12}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v3, Lcom/novagrab/core/VideoInfo;->likeCount:J

    const-string v10, "reply"

    .line 178
    invoke-static {v9, v10, v11, v12}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v3, Lcom/novagrab/core/VideoInfo;->replyCount:J

    const-string v10, "share"

    .line 179
    invoke-static {v9, v10, v11, v12}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v3, Lcom/novagrab/core/VideoInfo;->shareCount:J

    const-string v10, "favorite"

    .line 180
    invoke-static {v9, v10, v11, v12}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v13

    iput-wide v13, v3, Lcom/novagrab/core/VideoInfo;->favCount:J

    const-string v10, "coin"

    .line 181
    invoke-static {v9, v10, v11, v12}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v9

    iput-wide v9, v3, Lcom/novagrab/core/VideoInfo;->coinCount:J

    .line 182
    invoke-virtual/range {p0 .. p0}, Lcom/novagrab/core/BiliApi;->loggedIn()Z

    move-result v9

    iput-boolean v9, v3, Lcom/novagrab/core/VideoInfo;->loggedIn:Z

    .line 183
    iget-boolean v9, v3, Lcom/novagrab/core/VideoInfo;->loggedIn:Z

    if-eqz v9, :cond_2

    const-string v9, "\u5df2\u4f7f\u7528\u767b\u5f55\u6001\uff08SESSDATA\uff09"

    iput-object v9, v3, Lcom/novagrab/core/VideoInfo;->sessionNote:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-string v9, "\u672a\u767b\u5f55\uff08\u8bbf\u5ba2\u6863\u4f4d\uff09"

    .line 184
    iput-object v9, v3, Lcom/novagrab/core/VideoInfo;->sessionNote:Ljava/lang/String;

    :goto_1
    const-string v9, "pages"

    .line 186
    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 187
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    const/4 v11, 0x1

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    iput v10, v3, Lcom/novagrab/core/VideoInfo;->pageCount:I

    .line 188
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const-string v12, "cid"

    if-eqz v10, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 189
    invoke-static {v10}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v10

    .line 190
    iget-object v13, v3, Lcom/novagrab/core/VideoInfo;->pages:Ljava/util/List;

    new-instance v14, Lcom/novagrab/core/VideoInfo$Page;

    invoke-static {v10, v12, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v11

    const-string v15, "part"

    invoke-static {v10, v15, v6}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v9

    .line 191
    invoke-static {v10, v5, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v9

    long-to-int v9, v9

    invoke-direct {v14, v11, v12, v15, v9}, Lcom/novagrab/core/VideoInfo$Page;-><init>(JLjava/lang/String;I)V

    .line 190
    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v9, v16

    const/4 v11, 0x1

    goto :goto_2

    .line 193
    :cond_3
    iget v5, v3, Lcom/novagrab/core/VideoInfo;->pageCount:I

    move/from16 v6, p2

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 194
    iput v5, v3, Lcom/novagrab/core/VideoInfo;->pageIndex:I

    .line 195
    iget-object v6, v3, Lcom/novagrab/core/VideoInfo;->pages:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    .line 196
    iget-object v1, v3, Lcom/novagrab/core/VideoInfo;->pages:Ljava/util/List;

    add-int/lit8 v6, v5, -0x1

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/novagrab/core/VideoInfo$Page;

    iget-wide v9, v1, Lcom/novagrab/core/VideoInfo$Page;->cid:J

    iput-wide v9, v3, Lcom/novagrab/core/VideoInfo;->cid:J

    .line 197
    iget-object v1, v3, Lcom/novagrab/core/VideoInfo;->pages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v6, 0x1

    if-le v1, v6, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v3, Lcom/novagrab/core/VideoInfo;->sessionNote:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 \u7b2c "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v3, Lcom/novagrab/core/VideoInfo;->pages:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " P"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lcom/novagrab/core/VideoInfo;->sessionNote:Ljava/lang/String;

    goto :goto_3

    .line 199
    :cond_4
    invoke-static {v1, v12, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, v3, Lcom/novagrab/core/VideoInfo;->cid:J

    .line 201
    :cond_5
    :goto_3
    iget-wide v5, v3, Lcom/novagrab/core/VideoInfo;->cid:J

    cmp-long v1, v5, v7

    if-gtz v1, :cond_6

    .line 204
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "https://api.bilibili.com/x/player/pagelist?bvid="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v3, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Lcom/novagrab/core/BiliApi;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 206
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 207
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0, v12, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, v3, Lcom/novagrab/core/VideoInfo;->cid:J
    :try_end_0
    .catch Lcom/novagrab/core/GrabException; {:try_start_0 .. :try_end_0} :catch_0

    .line 211
    :catch_0
    :cond_6
    iget-wide v0, v3, Lcom/novagrab/core/VideoInfo;->cid:J

    cmp-long v0, v0, v7

    if-lez v0, :cond_7

    return-object v3

    :cond_7
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    const-string v2, "view \u548c pagelist \u90fd\u6ca1\u6709 cid"

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0

    .line 156
    :cond_8
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    const-string v2, "view \u6ca1\u6709 data"

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0
.end method

.method public loggedIn()Z
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/novagrab/core/BiliApi;->creds:Lcom/novagrab/core/Creds;

    invoke-virtual {p0}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result p0

    return p0
.end method

.method public resolveShortLink(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 106
    :try_start_0
    iget-object v0, p0, Lcom/novagrab/core/BiliApi;->http:Lcom/novagrab/core/HttpClient;

    const-string v1, "https://www.bilibili.com/"

    invoke-virtual {p0, v1}, Lcom/novagrab/core/BiliApi;->headers(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Lcom/novagrab/core/HttpClient;->head(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    iget-object p0, p0, Lcom/novagrab/core/HttpResp;->finalUrl:Ljava/lang/String;

    if-eqz p0, :cond_0

    .line 111
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->BAD_LINK:Lcom/novagrab/core/ErrorKind;

    const-string v0, "\u77ed\u94fe\u6ca1\u6709\u8fd4\u56de\u8df3\u8f6c\u5730\u5740"

    invoke-direct {p0, p1, v0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 108
    new-instance p1, Lcom/novagrab/core/GrabException;

    sget-object v0, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u77ed\u94fe\u8df3\u8f6c\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p1
.end method

.method public tracks(Lcom/novagrab/core/VideoInfo;)Lcom/novagrab/core/Tracks;
    .locals 53
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 225
    new-instance v2, Lcom/novagrab/core/Tracks;

    invoke-direct {v2}, Lcom/novagrab/core/Tracks;-><init>()V

    .line 226
    invoke-virtual/range {p0 .. p0}, Lcom/novagrab/core/BiliApi;->wbi()Lcom/novagrab/core/Wbi;

    move-result-object v3

    .line 227
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 228
    iget-object v5, v1, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const-string v6, "0"

    if-eqz v5, :cond_1

    iget-object v5, v1, Lcom/novagrab/core/VideoInfo;->aid:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    move-object v5, v6

    goto :goto_0

    :cond_0
    iget-object v5, v1, Lcom/novagrab/core/VideoInfo;->aid:Ljava/lang/String;

    :goto_0
    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-static {v7, v8}, Lcom/novagrab/core/BiliApi;->av2bv(J)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    iget-object v5, v1, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    :goto_1
    const-string v7, "bvid"

    invoke-interface {v4, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    iget-wide v8, v1, Lcom/novagrab/core/VideoInfo;->cid:J

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    const-string v8, "cid"

    invoke-interface {v4, v8, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "127"

    const-string v9, "qn"

    .line 230
    invoke-interface {v4, v9, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "4048"

    const-string v10, "fnval"

    .line 231
    invoke-interface {v4, v10, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "fnver"

    .line 232
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v11, "fourk"

    const-string v12, "1"

    .line 233
    invoke-interface {v4, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v11, "otype"

    const-string v13, "json"

    .line 234
    invoke-interface {v4, v11, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const-wide/16 v15, 0x3e8

    div-long/2addr v13, v15

    invoke-virtual {v3, v4, v13, v14}, Lcom/novagrab/core/Wbi;->sign(Ljava/util/Map;J)Ljava/lang/String;

    move-result-object v11

    .line 236
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "https://www.bilibili.com/video/"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v14, v1, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_2

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "av"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v15, v1, Lcom/novagrab/core/VideoInfo;->aid:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_2

    :cond_2
    iget-object v14, v1, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    :goto_2
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 237
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "https://api.bilibili.com/x/player/wbi/playurl?"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11, v13}, Lcom/novagrab/core/BiliApi;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v11

    const-string v14, "data"

    .line 238
    invoke-static {v11, v14}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v11

    move-object/from16 v16, v14

    const-string v14, "quality"

    move-object/from16 v20, v5

    move-object/from16 v19, v6

    const-wide/16 v5, 0x0

    .line 239
    invoke-static {v11, v14, v5, v6}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    .line 240
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const-string v6, "accept_description"

    .line 241
    invoke-interface {v11, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v24, v6

    invoke-static/range {v23 .. v23}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v6, v24

    goto :goto_3

    :cond_3
    const-string v6, "accept_quality"

    .line 242
    invoke-interface {v11, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    const-string v6, "dash"

    .line 244
    invoke-static {v11, v6}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    move-object/from16 v23, v14

    const-string v14, "video"

    .line 245
    invoke-interface {v6, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    .line 246
    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v24

    const-string v0, "codecs"

    move-object/from16 v25, v13

    const-string v13, "base_url"

    move-object/from16 v26, v15

    const-string v15, "baseUrl"

    move-object/from16 v27, v3

    const-string v3, "bandwidth"

    move-object/from16 v28, v10

    const-string v10, "id"

    move-object/from16 v29, v12

    const/4 v12, 0x1

    move-object/from16 v30, v9

    const-string v9, ""

    if-nez v24, :cond_8

    .line 247
    iput-boolean v12, v2, Lcom/novagrab/core/Tracks;->hasDash:Z

    .line 248
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_4
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-eqz v24, :cond_8

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    .line 249
    invoke-static/range {v24 .. v24}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v12

    move-object/from16 v32, v4

    move-object/from16 v33, v5

    move-object/from16 v24, v7

    move-object/from16 v31, v8

    const-wide/16 v7, 0x0

    .line 250
    invoke-static {v12, v10, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v4

    long-to-int v4, v4

    const-string v5, "codecid"

    move-object/from16 v51, v10

    move-object/from16 v50, v11

    .line 251
    invoke-static {v12, v5, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v10

    long-to-int v5, v10

    .line 252
    invoke-static {v12, v0, v9}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10}, Lcom/novagrab/core/BiliApi;->codecName(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v43

    const-string v10, "width"

    .line 253
    invoke-static {v12, v10, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v10

    long-to-int v10, v10

    const-string v11, "height"

    move/from16 v44, v5

    move-object/from16 v52, v6

    .line 254
    invoke-static {v12, v11, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v5

    long-to-int v5, v5

    const-string v6, "frameRate"

    const-wide/16 v7, 0x0

    .line 255
    invoke-static {v12, v6, v7, v8}, Lcom/novagrab/core/Json;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v34

    cmpg-double v6, v34, v7

    if-gtz v6, :cond_4

    const-string v6, "frame_rate"

    .line 256
    invoke-static {v12, v6, v7, v8}, Lcom/novagrab/core/Json;->dbl(Ljava/util/Map;Ljava/lang/String;D)D

    move-result-wide v6

    move-wide/from16 v39, v6

    goto :goto_5

    :cond_4
    move-wide/from16 v39, v34

    :goto_5
    const-wide/16 v6, 0x0

    .line 257
    invoke-static {v12, v3, v6, v7}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v41

    .line 258
    invoke-static {v12, v13, v9}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v15, v6}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "backupUrl"

    .line 259
    invoke-interface {v12, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    .line 260
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5

    const-string v7, "backup_url"

    invoke-interface {v12, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    .line 261
    :cond_5
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6

    move-object v7, v9

    goto :goto_6

    :cond_6
    const/4 v8, 0x0

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 262
    :goto_6
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_7

    move-object/from16 v7, v24

    move-object/from16 v8, v31

    move-object/from16 v4, v32

    move-object/from16 v5, v33

    goto :goto_7

    .line 263
    :cond_7
    iget-object v8, v2, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    new-instance v11, Lcom/novagrab/core/Quality;

    move-object/from16 v12, v33

    invoke-static {v4, v12}, Lcom/novagrab/core/BiliApi;->qnLabel(ILjava/util/List;)Ljava/lang/String;

    move-result-object v36

    .line 264
    invoke-static {v6, v7}, Lcom/novagrab/ui/CdnFix;->url(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v45

    invoke-static {v7, v6}, Lcom/novagrab/ui/CdnFix;->url(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v46

    const/16 v47, 0x1

    iget v6, v1, Lcom/novagrab/core/VideoInfo;->durationSec:I

    int-to-long v6, v6

    move-object/from16 v34, v11

    move/from16 v35, v4

    move/from16 v37, v10

    move/from16 v38, v5

    move-wide/from16 v48, v6

    invoke-direct/range {v34 .. v49}, Lcom/novagrab/core/Quality;-><init>(ILjava/lang/String;IIDJLjava/lang/String;ILjava/lang/String;Ljava/lang/String;ZJ)V

    .line 263
    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v5, v12

    move-object/from16 v7, v24

    move-object/from16 v8, v31

    move-object/from16 v4, v32

    :goto_7
    move-object/from16 v11, v50

    move-object/from16 v10, v51

    move-object/from16 v6, v52

    const/4 v12, 0x1

    goto/16 :goto_4

    :cond_8
    move-object/from16 v32, v4

    move-object v12, v5

    move-object/from16 v52, v6

    move-object/from16 v24, v7

    move-object/from16 v31, v8

    move-object/from16 v51, v10

    move-object/from16 v50, v11

    const-string v4, "audio"

    move-object/from16 v5, v52

    .line 268
    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 269
    invoke-static {v5}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    move-object/from16 v6, v51

    const-wide/16 v7, 0x0

    .line 270
    invoke-static {v5, v6, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v10

    long-to-int v10, v10

    .line 271
    invoke-static {v5, v3, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v40

    .line 272
    invoke-static {v5, v13, v9}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v15, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 273
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_9

    move-object/from16 v51, v6

    goto :goto_8

    .line 274
    :cond_9
    iget-object v8, v2, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    new-instance v11, Lcom/novagrab/core/Quality;

    new-instance v14, Ljava/lang/StringBuilder;

    move-object/from16 v49, v3

    const-string v3, "\u97f3\u9891 "

    invoke-direct {v14, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v35

    const/16 v36, 0x0

    const/16 v37, 0x0

    const-wide/16 v38, 0x0

    const-string v3, "mp4a"

    .line 275
    invoke-static {v5, v0, v3}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v42

    const/16 v43, 0x0

    invoke-static {v7}, Lcom/novagrab/ui/CdnFix;->keep(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v44

    const-string v45, ""

    const/16 v46, 0x1

    iget v3, v1, Lcom/novagrab/core/VideoInfo;->durationSec:I

    move-object v5, v4

    int-to-long v3, v3

    move-object/from16 v33, v11

    move/from16 v34, v10

    move-wide/from16 v47, v3

    invoke-direct/range {v33 .. v48}, Lcom/novagrab/core/Quality;-><init>(ILjava/lang/String;IIDJLjava/lang/String;ILjava/lang/String;Ljava/lang/String;ZJ)V

    .line 274
    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v4, v5

    move-object/from16 v51, v6

    move-object/from16 v3, v49

    goto :goto_8

    :cond_a
    const-string v0, "durl"

    move-object/from16 v3, v50

    .line 279
    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 280
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_d

    .line 281
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 v5, v24

    move-object/from16 v4, v32

    .line 282
    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    iget-wide v4, v1, Lcom/novagrab/core/VideoInfo;->cid:J

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v5, v31

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "64"

    move-object/from16 v5, v30

    .line 284
    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v4, v28

    move-object/from16 v5, v29

    .line 285
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v6, v19

    move-object/from16 v4, v20

    .line 286
    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "platform"

    const-string v6, "html5"

    .line 287
    invoke-interface {v3, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "high_quality"

    .line 288
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    move-object/from16 v6, v27

    invoke-virtual {v6, v3, v4, v5}, Lcom/novagrab/core/Wbi;->sign(Ljava/util/Map;J)Ljava/lang/String;

    move-result-object v3

    .line 291
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, v26

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catch Lcom/novagrab/core/GrabException; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v5, p0

    move-object/from16 v4, v25

    :try_start_1
    invoke-direct {v5, v3, v4}, Lcom/novagrab/core/BiliApi;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    move-object/from16 v4, v16

    .line 292
    invoke-static {v3, v4}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    .line 293
    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 294
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_c

    move-object/from16 v6, v23

    const-wide/16 v7, 0x0

    .line 295
    invoke-static {v3, v6, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v3

    long-to-int v14, v3

    const/4 v3, 0x0

    .line 296
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    const-string v3, "size"

    .line 297
    invoke-static {v0, v3, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v3

    .line 298
    iget v6, v1, Lcom/novagrab/core/VideoInfo;->durationSec:I

    if-lez v6, :cond_b

    const-wide/16 v6, 0x8

    mul-long/2addr v3, v6

    iget v6, v1, Lcom/novagrab/core/VideoInfo;->durationSec:I

    const/4 v7, 0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-long v6, v6

    div-long/2addr v3, v6

    move-wide/from16 v20, v3

    goto :goto_9

    :cond_b
    const-wide/16 v20, 0x0

    .line 299
    :goto_9
    iget-object v3, v2, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    new-instance v4, Lcom/novagrab/core/Quality;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v14, v12}, Lcom/novagrab/core/BiliApi;->qnLabel(ILjava/util/List;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\uff08\u5355\u6587\u4ef6\uff09"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const-string v22, "avc1"

    const/16 v23, 0x7

    const-string v6, "url"

    .line 300
    invoke-static {v0, v6, v9}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/ui/CdnFix;->keep(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-string v25, ""

    const/16 v26, 0x0

    iget v0, v1, Lcom/novagrab/core/VideoInfo;->durationSec:I

    int-to-long v6, v0

    move-object v13, v4

    move-wide/from16 v27, v6

    invoke-direct/range {v13 .. v28}, Lcom/novagrab/core/Quality;-><init>(ILjava/lang/String;IIDJLjava/lang/String;ILjava/lang/String;Ljava/lang/String;ZJ)V

    .line 299
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x1

    .line 301
    iput-boolean v0, v2, Lcom/novagrab/core/Tracks;->hasProgressive:Z
    :try_end_1
    .catch Lcom/novagrab/core/GrabException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_a

    :catch_0
    move-object/from16 v5, p0

    :catch_1
    :cond_c
    :goto_a
    const/4 v0, 0x0

    goto :goto_c

    :cond_d
    const-wide/16 v7, 0x0

    move-object/from16 v5, p0

    move-object/from16 v6, v23

    .line 307
    invoke-static {v3, v6, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v10

    long-to-int v14, v10

    const/4 v0, 0x0

    .line 308
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "size"

    .line 309
    invoke-static {v3, v4, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v10

    .line 310
    iget v4, v1, Lcom/novagrab/core/VideoInfo;->durationSec:I

    if-lez v4, :cond_e

    const-wide/16 v6, 0x8

    mul-long/2addr v10, v6

    iget v4, v1, Lcom/novagrab/core/VideoInfo;->durationSec:I

    const/4 v6, 0x1

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-long v6, v4

    div-long v6, v10, v6

    move-wide/from16 v20, v6

    goto :goto_b

    :cond_e
    move-wide/from16 v20, v7

    .line 311
    :goto_b
    iget-object v4, v2, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    new-instance v6, Lcom/novagrab/core/Quality;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v14, v12}, Lcom/novagrab/core/BiliApi;->qnLabel(ILjava/util/List;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\uff08\u5355\u6587\u4ef6\uff09"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const-string v22, "avc1"

    const/16 v23, 0x7

    const-string v7, "url"

    .line 312
    invoke-static {v3, v7, v9}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/novagrab/ui/CdnFix;->keep(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v24

    const-string v25, ""

    const/16 v26, 0x0

    iget v3, v1, Lcom/novagrab/core/VideoInfo;->durationSec:I

    int-to-long v7, v3

    move-object v13, v6

    move-wide/from16 v27, v7

    invoke-direct/range {v13 .. v28}, Lcom/novagrab/core/Quality;-><init>(ILjava/lang/String;IIDJLjava/lang/String;ILjava/lang/String;Ljava/lang/String;ZJ)V

    .line 311
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x1

    .line 313
    iput-boolean v3, v2, Lcom/novagrab/core/Tracks;->hasProgressive:Z

    .line 317
    :goto_c
    iget-object v3, v2, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d
    move v12, v0

    :cond_f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/novagrab/core/Quality;

    iget-boolean v4, v0, Lcom/novagrab/core/Quality;->dash:Z

    if-eqz v4, :cond_f

    iget v0, v0, Lcom/novagrab/core/Quality;->height:I

    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_d

    .line 318
    :cond_10
    iget-boolean v0, v1, Lcom/novagrab/core/VideoInfo;->loggedIn:Z

    if-nez v0, :cond_12

    if-lez v12, :cond_11

    .line 320
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u8bbf\u5ba2\u53ef\u62ff\u5230\u6700\u9ad8 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "P\uff08DASH\uff09\uff1b1080P \u53ca\u4ee5\u4e0a\u9700\u8981\u767b\u5f55\uff0c1080P60\uff0f4K\uff0f\u4f1a\u5458\u5185\u5bb9\u4e0d\u505a\u7ed5\u8fc7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_11
    const-string v0, "\u8bbf\u5ba2\u53ef\u62ff\u5230\u7684\u6863\u4f4d\u4ec5\u89c1\u5217\u8868\uff1b\u66f4\u9ad8\u6863\u4f4d\u9700\u8981\u767b\u5f55"

    .line 321
    :goto_e
    iput-object v0, v2, Lcom/novagrab/core/Tracks;->sessionNote:Ljava/lang/String;

    goto :goto_f

    :cond_12
    const-string v0, "\u5df2\u4f7f\u7528\u767b\u5f55\u6001\uff0c\u5217\u51fa\u7684\u90fd\u662f\u63a5\u53e3\u771f\u5b9e\u8fd4\u56de\u7684\u8f68\u9053"

    .line 323
    iput-object v0, v2, Lcom/novagrab/core/Tracks;->sessionNote:Ljava/lang/String;

    .line 325
    :goto_f
    iget-object v0, v2, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 328
    iget-object v0, v2, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    new-instance v1, Lcom/novagrab/core/BiliApi$1;

    invoke-direct {v1, v5}, Lcom/novagrab/core/BiliApi$1;-><init>(Lcom/novagrab/core/BiliApi;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v2

    .line 325
    :cond_13
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->NO_PLAYABLE:Lcom/novagrab/core/ErrorKind;

    const-string v2, "playurl \u6ca1\u6709\u8fd4\u56de\u4efb\u4f55\u89c6\u9891\u8f68"

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0
.end method

.method public wbi()Lcom/novagrab/core/Wbi;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/novagrab/core/BiliApi;->wbi:Lcom/novagrab/core/Wbi;

    if-eqz v0, :cond_0

    return-object v0

    .line 119
    :cond_0
    invoke-direct {p0}, Lcom/novagrab/core/BiliApi;->navRaw()Ljava/util/Map;

    move-result-object v0

    const-string v1, "data"

    .line 120
    invoke-static {v0, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "wbi_img"

    .line 121
    invoke-static {v0, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "img_url"

    const-string v2, ""

    .line 122
    invoke-static {v0, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "sub_url"

    .line 123
    invoke-static {v0, v3, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 124
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 127
    new-instance v2, Lcom/novagrab/core/Wbi;

    invoke-static {v1}, Lcom/novagrab/core/Wbi;->keyFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/novagrab/core/Wbi;->keyFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v1, v0}, Lcom/novagrab/core/Wbi;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/novagrab/core/BiliApi;->wbi:Lcom/novagrab/core/Wbi;

    return-object v2

    .line 125
    :cond_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v0, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    const-string v1, "nav \u6ca1\u6709\u4e0b\u53d1 wbi_img\uff0c\u65e0\u6cd5\u7b7e\u540d"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method
