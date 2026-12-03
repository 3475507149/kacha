.class public final Lcom/novagrab/core/AuthorLink;
.super Ljava/lang/Object;
.source "AuthorLink.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/AuthorLink$Check;
    }
.end annotation


# static fields
.field public static final HOST:Ljava/lang/String; = "space.bilibili.com"

.field public static final SCHEME:Ljava/lang/String; = "https"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apiArcUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://api.bilibili.com/x/space/wbi/arc/search?mid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static apiInfoUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://api.bilibili.com/x/space/wbi/acc/info?mid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static checkUrl(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;
    .locals 5

    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 109
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p0, "\u94fe\u63a5\u662f\u7a7a\u7684"

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0

    .line 112
    :cond_1
    :try_start_0
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 116
    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    move-object p0, v0

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    const-string v2, "https"

    .line 117
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "\u300d"

    const-string v4, "\uff08\u6ca1\u6709\uff09"

    if-nez v2, :cond_4

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "scheme \u5fc5\u987b\u662f https\uff0c\u5b9e\u9645\u662f\u300c"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    move-object p0, v4

    :cond_3
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0

    .line 120
    :cond_4
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_5

    move-object p0, v0

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_2
    const-string v2, "space.bilibili.com"

    .line 121
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "host \u5fc5\u987b\u6b63\u597d\u662f space.bilibili.com\uff0c\u5b9e\u9645\u662f\u300c"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    move-object v4, p0

    :goto_3
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0

    .line 124
    :cond_7
    invoke-virtual {v1}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_f

    invoke-virtual {v1}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_8

    goto/16 :goto_5

    .line 127
    :cond_8
    invoke-virtual {v1}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_9

    move-object p0, v0

    goto :goto_4

    :cond_9
    invoke-virtual {v1}, Ljava/net/URI;->getPath()Ljava/lang/String;

    move-result-object p0

    :goto_4
    const-string v1, "/"

    .line 128
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    .line 129
    :cond_a
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 130
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    const-string p0, "\u8def\u5f84\u91cc\u6ca1\u6709 UID\uff08\u53ea\u6709\u57df\u540d\u4f1a\u6253\u5f00\u4f60\u81ea\u5df1\u7684\u4e3b\u9875\uff09"

    .line 131
    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0

    :cond_c
    const/16 v1, 0x2f

    .line 133
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_d

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u8def\u5f84\u91cc\u591a\u4e86\u4e00\u6bb5\uff08"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff09\uff0c\u4f5c\u8005\u9875\u53ea\u9700\u8981\u4e00\u6bb5 UID"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0

    .line 136
    :cond_d
    invoke-static {p0}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u8def\u5f84\u91cc\u7684 UID\u300c"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u300d\u4e0d\u662f\u7eaf\u6570\u5b57\uff0c\u6216\u4e3a 0"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0

    .line 139
    :cond_e
    new-instance v1, Lcom/novagrab/core/AuthorLink$Check;

    invoke-direct {v1, v3, p0, v0}, Lcom/novagrab/core/AuthorLink$Check;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_f
    :goto_5
    const-string p0, "\u94fe\u63a5\u91cc\u5e26\u4e86 ? \u6216 # \u53c2\u6570\uff0c\u4f5c\u8005\u9875\u4e0d\u9700\u8981\u8fd9\u4e9b"

    .line 125
    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0

    :catch_0
    move-exception p0

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u4e0d\u662f\u4e00\u4e2a\u5408\u6cd5\u7684 URL\uff08"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff09"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0
.end method

.method public static diagnose(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const-string v0, "null"

    goto :goto_0

    .line 48
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u300c"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u300d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 49
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u4f5c\u8005 UID \u539f\u59cb\u503c\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 50
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u4f5c\u8005\u540d\uff08\u89e3\u6790\u7ed3\u679c\uff09\uff1a"

    .line 51
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string p1, "\uff08\u7a7a\uff09"

    :cond_2
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    invoke-static {p0}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6

    if-eqz p0, :cond_5

    .line 53
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    .line 55
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string p1, "[0-9]+"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "\n\u5224\u5b9a\uff1a\u4e0d\u662f\u7eaf\u6570\u5b57"

    .line 56
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_4
    const-string p0, "\n\u5224\u5b9a\uff1a\u6570\u503c\u4e3a 0 \u6216\u4e0d\u5408\u6cd5"

    .line 58
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_5
    :goto_1
    const-string p0, "\n\u5224\u5b9a\uff1a\u89e3\u6790\u63a5\u53e3\u6ca1\u6709\u7ed9\u51fa owner.mid"

    .line 54
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_6
    const-string p1, "\n\u5224\u5b9a\uff1a\u5408\u6cd5\uff0c\u4e3b\u9875 "

    .line 61
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink;->spaceUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    :goto_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fromUserInput(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;
    .locals 3

    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 71
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 72
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p0, "\u8fd8\u6ca1\u8f93\u5165\u5185\u5bb9"

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v1, "[0-9]+"

    .line 73
    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 74
    invoke-static {p0}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UID\u300c"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u300d\u4e0d\u5408\u6cd5\uff08\u4e0d\u80fd\u662f 0\uff09"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0

    .line 75
    :cond_2
    new-instance v1, Lcom/novagrab/core/AuthorLink$Check;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0, v0}, Lcom/novagrab/core/AuthorLink$Check;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_3
    const-string v0, "://"

    .line 78
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 79
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "space.bilibili.com/"

    .line 80
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_4
    const-string p0, "\u65e2\u4e0d\u662f\u7eaf\u6570\u5b57 UID\uff0c\u4e5f\u4e0d\u662f space.bilibili.com \u7684\u4e3b\u9875\u94fe\u63a5"

    .line 83
    invoke-static {p0}, Lcom/novagrab/core/AuthorLink$Check;->bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0

    .line 86
    :cond_5
    :goto_1
    invoke-static {p0}, Lcom/novagrab/core/AuthorLink;->checkUrl(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object p0

    return-object p0
.end method

.method public static spaceUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 33
    invoke-static {p0}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 34
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://space.bilibili.com/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static validMid(Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 20
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 21
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x14

    if-le v1, v2, :cond_1

    goto :goto_2

    :cond_1
    move v1, v0

    move v2, v1

    .line 23
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_5

    .line 24
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_4

    const/16 v5, 0x39

    if-le v3, v5, :cond_2

    goto :goto_1

    :cond_2
    if-eq v3, v4, :cond_3

    const/4 v2, 0x1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return v0

    :cond_5
    return v2

    :cond_6
    :goto_2
    return v0
.end method
