.class public final Lcom/novagrab/core/Grabber;
.super Ljava/lang/Object;
.source "Grabber.java"


# instance fields
.field private final buvid:Ljava/lang/String;

.field private final creds:Lcom/novagrab/core/Creds;

.field private final http:Lcom/novagrab/core/HttpClient;


# direct methods
.method public constructor <init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/Creds;Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/novagrab/core/Grabber;->http:Lcom/novagrab/core/HttpClient;

    if-nez p2, :cond_0

    .line 12
    sget-object p2, Lcom/novagrab/core/Creds;->EMPTY:Lcom/novagrab/core/Creds;

    :cond_0
    iput-object p2, p0, Lcom/novagrab/core/Grabber;->creds:Lcom/novagrab/core/Creds;

    .line 13
    iput-object p3, p0, Lcom/novagrab/core/Grabber;->buvid:Ljava/lang/String;

    return-void
.end method

.method public static extractBiliId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "(?i)/(?:video|bangumi/play)/(BV[0-9A-Za-z]{10}|av\\d+)"

    .line 61
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 62
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static pageOf(Ljava/lang/String;)I
    .locals 2

    const-string v0, "[?&]p=(\\d+)"

    .line 67
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 68
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 69
    :try_start_0
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return v1
.end method


# virtual methods
.method public grab(Ljava/lang/String;Z)Lcom/novagrab/core/GrabResult;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 17
    invoke-static {p1}, Lcom/novagrab/core/LinkParser;->parse(Ljava/lang/String;)Lcom/novagrab/core/LinkInfo;

    move-result-object p1

    .line 18
    new-instance v0, Lcom/novagrab/core/GrabResult;

    invoke-direct {v0}, Lcom/novagrab/core/GrabResult;-><init>()V

    .line 19
    iput-object p1, v0, Lcom/novagrab/core/GrabResult;->link:Lcom/novagrab/core/LinkInfo;

    .line 20
    iget-object v1, p1, Lcom/novagrab/core/LinkInfo;->platform:Lcom/novagrab/core/Platform;

    sget-object v2, Lcom/novagrab/core/Platform;->BILIBILI:Lcom/novagrab/core/Platform;

    if-ne v1, v2, :cond_3

    .line 21
    new-instance v1, Lcom/novagrab/core/BiliApi;

    iget-object v2, p0, Lcom/novagrab/core/Grabber;->http:Lcom/novagrab/core/HttpClient;

    iget-object v3, p0, Lcom/novagrab/core/Grabber;->creds:Lcom/novagrab/core/Creds;

    iget-object v4, p0, Lcom/novagrab/core/Grabber;->buvid:Ljava/lang/String;

    invoke-direct {v1, v2, v3, v4}, Lcom/novagrab/core/BiliApi;-><init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/Creds;Ljava/lang/String;)V

    .line 22
    iget-object v2, p1, Lcom/novagrab/core/LinkInfo;->id:Ljava/lang/String;

    .line 23
    iget-boolean v3, p1, Lcom/novagrab/core/LinkInfo;->needsRedirect:Z

    if-eqz v3, :cond_1

    .line 24
    iget-object v2, p1, Lcom/novagrab/core/LinkInfo;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/novagrab/core/BiliApi;->resolveShortLink(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 25
    invoke-static {v6}, Lcom/novagrab/core/Grabber;->extractBiliId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 27
    new-instance v9, Lcom/novagrab/core/LinkInfo;

    sget-object v4, Lcom/novagrab/core/Platform;->BILIBILI:Lcom/novagrab/core/Platform;

    const/4 v7, 0x0

    iget-object v8, p1, Lcom/novagrab/core/LinkInfo;->rawText:Ljava/lang/String;

    move-object v3, v9

    move-object v5, v2

    invoke-direct/range {v3 .. v8}, Lcom/novagrab/core/LinkInfo;-><init>(Lcom/novagrab/core/Platform;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    iput-object v9, v0, Lcom/novagrab/core/GrabResult;->link:Lcom/novagrab/core/LinkInfo;

    goto :goto_0

    .line 26
    :cond_0
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->BAD_LINK:Lcom/novagrab/core/ErrorKind;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u77ed\u94fe\u8df3\u8f6c\u5230\u4e86 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff0c\u6ca1\u6709 BV \u53f7"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 29
    :cond_1
    :goto_0
    iget-object p1, p1, Lcom/novagrab/core/LinkInfo;->url:Ljava/lang/String;

    invoke-static {p1}, Lcom/novagrab/core/Grabber;->pageOf(Ljava/lang/String;)I

    move-result p1

    .line 30
    invoke-virtual {v1, v2, p1}, Lcom/novagrab/core/BiliApi;->info(Ljava/lang/String;I)Lcom/novagrab/core/VideoInfo;

    move-result-object p1

    iput-object p1, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    .line 31
    iget-object p1, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    invoke-virtual {v1, p1}, Lcom/novagrab/core/BiliApi;->tracks(Lcom/novagrab/core/VideoInfo;)Lcom/novagrab/core/Tracks;

    move-result-object p1

    iput-object p1, v0, Lcom/novagrab/core/GrabResult;->tracks:Lcom/novagrab/core/Tracks;

    if-eqz p2, :cond_2

    .line 35
    :try_start_0
    iget-object p1, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object p1, p1, Lcom/novagrab/core/VideoInfo;->aid:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-wide/16 p1, 0x0

    :goto_1
    move-wide v5, p1

    .line 38
    new-instance p1, Lcom/novagrab/core/DmFetch;

    iget-object v2, p0, Lcom/novagrab/core/Grabber;->http:Lcom/novagrab/core/HttpClient;

    iget-object p0, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-wide v3, p0, Lcom/novagrab/core/VideoInfo;->cid:J

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/novagrab/core/DmFetch;-><init>(Lcom/novagrab/core/HttpClient;JJ)V

    iget-object p0, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget p0, p0, Lcom/novagrab/core/VideoInfo;->durationSec:I

    int-to-long v1, p0

    invoke-virtual {p1, v1, v2}, Lcom/novagrab/core/DmFetch;->all(J)Lcom/novagrab/core/DmFetch$Result;

    move-result-object p0

    .line 39
    iget-object p1, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-wide p1, p1, Lcom/novagrab/core/VideoInfo;->danmakuCount:J

    iput-wide p1, p0, Lcom/novagrab/core/DmFetch$Result;->statCount:J

    .line 40
    iget-object p1, p0, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    iput-object p1, v0, Lcom/novagrab/core/GrabResult;->danmaku:Lcom/novagrab/core/DanmakuSet;

    .line 41
    invoke-virtual {p0}, Lcom/novagrab/core/DmFetch$Result;->text()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/novagrab/core/GrabResult;->danmakuNote:Ljava/lang/String;

    .line 42
    iget-object p1, v0, Lcom/novagrab/core/GrabResult;->danmakuLog:Ljava/util/List;

    iget-object p0, p0, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 44
    :cond_2
    new-instance p0, Lcom/novagrab/core/DanmakuSet;

    invoke-direct {p0}, Lcom/novagrab/core/DanmakuSet;-><init>()V

    iput-object p0, v0, Lcom/novagrab/core/GrabResult;->danmaku:Lcom/novagrab/core/DanmakuSet;

    :goto_2
    return-object v0

    .line 48
    :cond_3
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->BAD_LINK:Lcom/novagrab/core/ErrorKind;

    const-string p2, "\u4ec5\u652f\u6301 B\u7ad9 \u94fe\u63a5"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method
