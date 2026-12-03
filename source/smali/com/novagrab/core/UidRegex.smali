.class public final Lcom/novagrab/core/UidRegex;
.super Ljava/lang/Object;
.source "UidRegex.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/UidRegex$Hit;
    }
.end annotation


# static fields
.field private static final HTML:[Ljava/util/regex/Pattern;

.field private static final HTML_NAME:[Ljava/lang/String;

.field public static final NONE:Lcom/novagrab/core/UidRegex$Hit;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-string v0, "space\\.bilibili\\.com/(\\d+)"

    .line 11
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    const-string v1, "\"mid\"\\s*:\\s*(\\d+)"

    .line 12
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    const-string v2, "data-mid=\"(\\d+)\""

    .line 13
    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/novagrab/core/UidRegex;->HTML:[Ljava/util/regex/Pattern;

    const-string v0, "HTML \u91cc\u7684 \"mid\":\u6570\u5b57"

    const-string v1, "HTML \u91cc\u7684 data-mid=\"\u6570\u5b57\""

    const-string v2, "HTML \u91cc\u7684 space.bilibili.com/(\u6570\u5b57)"

    .line 15
    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/novagrab/core/UidRegex;->HTML_NAME:[Ljava/lang/String;

    .line 31
    new-instance v0, Lcom/novagrab/core/UidRegex$Hit;

    const-string v1, ""

    invoke-direct {v0, v1, v1}, Lcom/novagrab/core/UidRegex$Hit;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/UidRegex;->NONE:Lcom/novagrab/core/UidRegex$Hit;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromHtml(Ljava/lang/String;)Lcom/novagrab/core/UidRegex$Hit;
    .locals 4

    if-eqz p0, :cond_4

    .line 34
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 35
    :goto_0
    sget-object v1, Lcom/novagrab/core/UidRegex;->HTML:[Ljava/util/regex/Pattern;

    array-length v2, v1

    if-ge v0, v2, :cond_3

    .line 36
    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 37
    :cond_1
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    .line 38
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    .line 39
    invoke-static {v2}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    new-instance p0, Lcom/novagrab/core/UidRegex$Hit;

    sget-object v1, Lcom/novagrab/core/UidRegex;->HTML_NAME:[Ljava/lang/String;

    aget-object v0, v1, v0

    invoke-direct {p0, v2, v0}, Lcom/novagrab/core/UidRegex$Hit;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 42
    :cond_3
    sget-object p0, Lcom/novagrab/core/UidRegex;->NONE:Lcom/novagrab/core/UidRegex$Hit;

    return-object p0

    .line 34
    :cond_4
    :goto_1
    sget-object p0, Lcom/novagrab/core/UidRegex;->NONE:Lcom/novagrab/core/UidRegex$Hit;

    return-object p0
.end method

.method public static fromReplyJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, "mid"

    const-string v1, "upper"

    const-string v2, ""

    if-eqz p0, :cond_2

    .line 47
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/novagrab/core/Json;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    const-string v3, "data"

    .line 50
    invoke-static {p0, v3}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    .line 51
    invoke-static {v3, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    .line 52
    invoke-static {v3, v0, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 53
    invoke-static {v3}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    .line 54
    :cond_1
    invoke-static {p0, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 55
    invoke-static {p0, v0, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 56
    invoke-static {p0}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v0, :cond_2

    return-object p0

    :catch_0
    :cond_2
    :goto_0
    return-object v2
.end method
