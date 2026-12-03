.class public final Lcom/novagrab/core/LinkParser;
.super Ljava/lang/Object;
.source "LinkParser.java"


# static fields
.field private static final BARE:Ljava/util/regex/Pattern;

.field private static final TRAILING:[Ljava/lang/String;

.field private static final URL:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 21

    const-string v0, "(?i)(https?://[^\\s\"\'<>\\[\\]{}\uff08\uff09()\u3010\u3011\u300c\u300d\u300e\u300f\u300a\u300b\uff0c\u3002\u3001\uff1b;\uff1a!\uff01?\uff1f|\\\\^`]+)"

    .line 14
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/novagrab/core/LinkParser;->URL:Ljava/util/regex/Pattern;

    const-string v0, "(?i)(?:^|[\\s:\uff1a])((?:www\\.|m\\.|b23\\.tv|bilibili\\.com)[^\\s\"\'<>\uff08\uff09()\u3010\u3011\u300c\u300d\u300e\u300f\u300a\u300b\uff0c\u3002\u3001\uff1b;\uff1a!\uff01?\uff1f|\\\\^`]*)"

    .line 16
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/novagrab/core/LinkParser;->BARE:Ljava/util/regex/Pattern;

    const-string v1, "\uff0c"

    const-string v2, "\u3002"

    const-string v3, "\u3001"

    const-string v4, "\uff1b"

    const-string v5, ";"

    const-string v6, ")"

    const-string v7, "\uff09"

    const-string v8, "]"

    const-string v9, "\u3011"

    const-string v10, "\u300d"

    const-string v11, "\u300f"

    const-string v12, "\u201d"

    const-string v13, "\u2019"

    const-string v14, "\u2026"

    const-string v15, "\uff01"

    const-string v16, "!"

    const-string v17, "?"

    const-string v18, "\uff1f"

    const-string v19, ","

    const-string v20, "."

    .line 20
    filled-new-array/range {v1 .. v20}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/novagrab/core/LinkParser;->TRAILING:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static canonicalBv(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_1

    .line 128
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 129
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "BV"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    if-nez p0, :cond_2

    const-string p0, ""

    :cond_2
    return-object p0
.end method

.method public static cleanShareText(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-string v0, "(?i)https?://\\S+"

    const-string v1, " "

    .line 152
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[\u3010\u3011\\[\\]\u300c\u300d\u300e\u300f\u300a\u300b]"

    .line 153
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    .line 154
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static detect(Ljava/lang/String;)Lcom/novagrab/core/Platform;
    .locals 1

    .line 77
    invoke-static {p0}, Lcom/novagrab/core/LinkParser;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "bilibili.com"

    .line 78
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    sget-object p0, Lcom/novagrab/core/Platform;->BILIBILI:Lcom/novagrab/core/Platform;

    return-object p0

    :cond_0
    const-string v0, "b23.tv"

    .line 80
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/novagrab/core/Platform;->BILIBILI:Lcom/novagrab/core/Platform;

    return-object p0

    :cond_1
    const-string v0, ".b23.tv"

    .line 81
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object p0, Lcom/novagrab/core/Platform;->BILIBILI:Lcom/novagrab/core/Platform;

    return-object p0

    .line 82
    :cond_2
    sget-object p0, Lcom/novagrab/core/Platform;->UNKNOWN:Lcom/novagrab/core/Platform;

    return-object p0
.end method

.method private static findGroup(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 145
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 146
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static host(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    :try_start_0
    const-string v0, "://"

    .line 69
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x3

    .line 70
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p0

    .line 71
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x2f

    .line 72
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/16 v3, 0x3f

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/16 v4, 0x23

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v2, :cond_1

    .line 73
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_1
    if-ltz v3, :cond_2

    .line 74
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_2
    if-ltz v4, :cond_3

    .line 75
    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    :cond_3
    const/4 v2, 0x0

    .line 76
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method private static match(Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/LinkInfo;
    .locals 7

    .line 86
    invoke-static {p0}, Lcom/novagrab/core/LinkParser;->detect(Ljava/lang/String;)Lcom/novagrab/core/Platform;

    move-result-object v1

    .line 87
    sget-object v0, Lcom/novagrab/core/Platform;->UNKNOWN:Lcom/novagrab/core/Platform;

    const/4 v2, 0x0

    if-ne v1, v0, :cond_0

    return-object v2

    .line 88
    :cond_0
    invoke-static {p0}, Lcom/novagrab/core/LinkParser;->pathOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "(?i)/(?:video|bangumi/play)/(BV[0-9A-Za-z]{10})"

    .line 89
    invoke-static {v0, v3}, Lcom/novagrab/core/LinkParser;->findGroup(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 90
    new-instance v6, Lcom/novagrab/core/LinkInfo;

    invoke-static {v3}, Lcom/novagrab/core/LinkParser;->canonicalBv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    move-object v0, v6

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/novagrab/core/LinkInfo;-><init>(Lcom/novagrab/core/Platform;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    return-object v6

    :cond_1
    const-string v3, "(?i)/video/av(\\d+)"

    .line 91
    invoke-static {v0, v3}, Lcom/novagrab/core/LinkParser;->findGroup(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 92
    new-instance v6, Lcom/novagrab/core/LinkInfo;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "av"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    move-object v0, v6

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/novagrab/core/LinkInfo;-><init>(Lcom/novagrab/core/Platform;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    return-object v6

    :cond_2
    const-string v3, "(?i)[?&]bvid=(BV[0-9A-Za-z]{10})"

    .line 93
    invoke-static {p0, v3}, Lcom/novagrab/core/LinkParser;->findGroup(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 94
    new-instance v6, Lcom/novagrab/core/LinkInfo;

    invoke-static {v3}, Lcom/novagrab/core/LinkParser;->canonicalBv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    move-object v0, v6

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/novagrab/core/LinkInfo;-><init>(Lcom/novagrab/core/Platform;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    return-object v6

    .line 95
    :cond_3
    invoke-static {p0}, Lcom/novagrab/core/LinkParser;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "b23.tv"

    .line 96
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 97
    invoke-static {p0}, Lcom/novagrab/core/LinkParser;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ".b23.tv"

    .line 98
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 99
    :cond_4
    const-string v3, "^/"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    new-instance v6, Lcom/novagrab/core/LinkInfo;

    const-string v2, ""

    const/4 v4, 0x1

    move-object v0, v6

    move-object v3, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/novagrab/core/LinkInfo;-><init>(Lcom/novagrab/core/Platform;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    return-object v6

    :cond_5
    return-object v2
.end method

.method public static normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 54
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 55
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/4 v0, 0x1

    move v1, v0

    :goto_0
    if-eqz v1, :cond_3

    .line 59
    sget-object v1, Lcom/novagrab/core/LinkParser;->TRAILING:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_1
    if-ge v5, v2, :cond_2

    aget-object v6, v1, v5

    .line 60
    invoke-virtual {p0, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v4, v6

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    move v4, v0

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    move v1, v4

    goto :goto_0

    :cond_3
    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/novagrab/core/LinkInfo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    if-eqz p0, :cond_7

    .line 28
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    .line 29
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 31
    sget-object v1, Lcom/novagrab/core/LinkParser;->URL:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 32
    :goto_0
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 33
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 34
    sget-object v1, Lcom/novagrab/core/LinkParser;->BARE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 35
    :goto_1
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 37
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 42
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_2
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 43
    invoke-static {v2}, Lcom/novagrab/core/LinkParser;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 44
    invoke-static {v2, p0}, Lcom/novagrab/core/LinkParser;->match(Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/LinkInfo;

    move-result-object v3

    if-eqz v3, :cond_3

    return-object v3

    :cond_3
    if-nez v1, :cond_2

    .line 46
    invoke-static {v2}, Lcom/novagrab/core/LinkParser;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .line 48
    :cond_4
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v0, Lcom/novagrab/core/ErrorKind;->BAD_LINK:Lcom/novagrab/core/ErrorKind;

    if-nez v1, :cond_5

    const-string v1, "\u6ca1\u6709\u5339\u914d\u5230\u5df2\u77e5\u5e73\u53f0\u57df\u540d"

    goto :goto_3

    .line 49
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u57df\u540d "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u4e0d\u5728\u652f\u6301\u8303\u56f4\uff08\u4ec5 B\u7ad9\uff09"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3
    invoke-direct {p0, v0, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 38
    :cond_6
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v0, Lcom/novagrab/core/ErrorKind;->EMPTY_INPUT:Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u6587\u672c\u91cc\u6ca1\u6709\u4efb\u4f55 http(s) \u5730\u5740"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 28
    :cond_7
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v0, Lcom/novagrab/core/ErrorKind;->EMPTY_INPUT:Lcom/novagrab/core/ErrorKind;

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method

.method private static pathOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "://"

    .line 133
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x3

    .line 134
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/16 v0, 0x2f

    .line 135
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_1

    .line 136
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const-string p0, "/"

    :goto_0
    const/16 v0, 0x3f

    .line 137
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_2

    .line 138
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    const/16 v0, 0x23

    .line 139
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_3

    .line 140
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_3
    return-object p0
.end method
