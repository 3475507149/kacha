.class public final Lcom/novagrab/core/Creds;
.super Ljava/lang/Object;
.source "Creds.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/Creds$SessCheck;
    }
.end annotation


# static fields
.field public static final EMPTY:Lcom/novagrab/core/Creds;

.field private static final EXTRA_CHARS:Ljava/lang/String; = "%*,._-~+/=:"


# instance fields
.field public final biliJct:Ljava/lang/String;

.field public final dedeUserId:Ljava/lang/String;

.field public final sessdata:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Lcom/novagrab/core/Creds;

    const-string v1, ""

    invoke-direct {v0, v1, v1, v1}, Lcom/novagrab/core/Creds;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/Creds;->EMPTY:Lcom/novagrab/core/Creds;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    invoke-static {p1}, Lcom/novagrab/core/Creds;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    .line 23
    invoke-static {p2}, Lcom/novagrab/core/Creds;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/core/Creds;->biliJct:Ljava/lang/String;

    .line 24
    invoke-static {p3}, Lcom/novagrab/core/Creds;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 26
    invoke-static {p1}, Lcom/novagrab/core/Creds;->isDigits(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    iput-object p1, p0, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    return-void
.end method

.method public static checkSessdata(Ljava/lang/String;)Lcom/novagrab/core/Creds$SessCheck;
    .locals 9

    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 95
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v7, 0x0

    if-eqz v1, :cond_1

    new-instance p0, Lcom/novagrab/core/Creds$SessCheck;

    const-string v1, "\u8fd8\u6ca1\u8f93\u5165\u5185\u5bb9"

    invoke-direct {p0, v7, v0, v1}, Lcom/novagrab/core/Creds$SessCheck;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 98
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v8, 0x9

    if-lt v1, v8, :cond_2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "SESSDATA="

    const/4 v5, 0x0

    const/16 v6, 0x9

    move-object v1, p0

    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 99
    invoke-virtual {p0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 101
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-lt v1, v2, :cond_5

    const-string v1, "\""

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    :cond_3
    const-string v1, "\'"

    .line 102
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 103
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 105
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance p0, Lcom/novagrab/core/Creds$SessCheck;

    const-string v1, "\u53ea\u6709\u952e\u540d\uff0c\u6ca1\u6709\u503c"

    invoke-direct {p0, v7, v0, v1}, Lcom/novagrab/core/Creds$SessCheck;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_6
    move v1, v7

    .line 107
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0x3b

    if-ge v1, v2, :cond_9

    .line 108
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v5, 0x20

    if-gt v2, v5, :cond_7

    .line 110
    new-instance p0, Lcom/novagrab/core/Creds$SessCheck;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u91cc\u9762\u6709\u7a7a\u683c\u6216\u6362\u884c\uff08\u7b2c "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/2addr v1, v3

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u4f4d\uff09\uff0c\u7c98\u7c98\u8d34\u65f6\u53ef\u80fd\u5e26\u8fdb\u4e86\u522b\u7684\u5185\u5bb9\uff0c\u53ea\u4fdd\u7559 SESSDATA \u90a3\u4e00\u6bb5\u7684\u503c"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v7, v0, v1}, Lcom/novagrab/core/Creds$SessCheck;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_7
    if-ne v2, v4, :cond_8

    .line 114
    new-instance p0, Lcom/novagrab/core/Creds$SessCheck;

    const-string v1, "\u542b\u5206\u53f7\uff1a\u8fd9\u770b\u8d77\u6765\u662f\u6574\u6bb5 Cookie\uff0c\u53ea\u586b SESSDATA \u7684\u503c\u5c31\u591f\u4e86"

    invoke-direct {p0, v7, v0, v1}, Lcom/novagrab/core/Creds$SessCheck;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 117
    :cond_9
    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_a

    new-instance p0, Lcom/novagrab/core/Creds$SessCheck;

    const-string v1, "\u542b\u5206\u53f7"

    invoke-direct {p0, v7, v0, v1}, Lcom/novagrab/core/Creds$SessCheck;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 119
    :cond_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x8

    if-ge v1, v2, :cond_b

    .line 120
    new-instance v1, Lcom/novagrab/core/Creds$SessCheck;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u592a\u77ed\u4e86\uff08\u53ea\u6709 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u4f4d\uff09\uff0cSESSDATA \u4e00\u822c\u662f\u51e0\u5341\u4f4d\u7684\u4e00\u957f\u4e32"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v7, v0, p0}, Lcom/novagrab/core/Creds$SessCheck;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 123
    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x200

    if-le v1, v2, :cond_c

    .line 124
    new-instance v1, Lcom/novagrab/core/Creds$SessCheck;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u592a\u957f\u4e86\uff08"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u4f4d\uff0c\u4e0a\u9650 512\uff09\uff0c\u53ef\u80fd\u7c98\u5230\u4e86\u522b\u7684\u4e1c\u897f"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v7, v0, p0}, Lcom/novagrab/core/Creds$SessCheck;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_c
    move v1, v7

    .line 126
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_13

    .line 127
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x61

    if-lt v2, v4, :cond_d

    const/16 v4, 0x7a

    if-le v2, v4, :cond_10

    :cond_d
    const/16 v4, 0x41

    if-lt v2, v4, :cond_e

    const/16 v4, 0x5a

    if-le v2, v4, :cond_10

    :cond_e
    const/16 v4, 0x30

    if-lt v2, v4, :cond_f

    const/16 v4, 0x39

    if-le v2, v4, :cond_10

    :cond_f
    const-string v4, "%*,._-~+/=:"

    .line 129
    invoke-virtual {v4, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_11

    :cond_10
    move v4, v3

    goto :goto_3

    :cond_11
    move v4, v7

    :goto_3
    if-nez v4, :cond_12

    .line 131
    new-instance p0, Lcom/novagrab/core/Creds$SessCheck;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u542b\u4e0d\u5141\u8bb8\u7684\u5b57\u7b26\u300c"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, "\u300d\uff08\u7b2c "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v1, v3

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u4f4d\uff09\uff1bSESSDATA \u53ea\u4f1a\u7531\u5b57\u6bcd\u3001\u6570\u5b57\u548c %*,._-~+/=: \u7ec4\u6210"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v7, v0, v1}, Lcom/novagrab/core/Creds$SessCheck;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p0

    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 135
    :cond_13
    new-instance v1, Lcom/novagrab/core/Creds$SessCheck;

    invoke-direct {v1, v3, p0, v0}, Lcom/novagrab/core/Creds$SessCheck;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 31
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x3b

    .line 33
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_2

    const/16 v1, 0xa

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_2

    const/16 v1, 0xd

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_1

    goto :goto_0

    :cond_1
    return-object p0

    :cond_2
    :goto_0
    return-object v0
.end method

.method public static fromPairs(Ljava/util/Map;)Lcom/novagrab/core/Creds;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/novagrab/core/Creds;"
        }
    .end annotation

    if-nez p0, :cond_0

    .line 179
    sget-object p0, Lcom/novagrab/core/Creds;->EMPTY:Lcom/novagrab/core/Creds;

    return-object p0

    .line 180
    :cond_0
    new-instance v0, Lcom/novagrab/core/Creds;

    const-string v1, "SESSDATA"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "bili_jct"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "DedeUserID"

    invoke-interface {p0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-direct {v0, v1, v2, p0}, Lcom/novagrab/core/Creds;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static isDigits(Ljava/lang/String;)Z
    .locals 4

    .line 38
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    move v0, v1

    .line 39
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 40
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x39

    if-le v2, v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v1

    .line 42
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v0, 0x14

    if-gt p0, v0, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method public static manual(Ljava/lang/String;)Lcom/novagrab/core/Creds;
    .locals 2

    .line 140
    new-instance v0, Lcom/novagrab/core/Creds;

    const-string v1, ""

    if-nez p0, :cond_0

    move-object p0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-direct {v0, p0, v1, v1}, Lcom/novagrab/core/Creds;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static mask(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 145
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 146
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 147
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x8

    if-gt v0, v1, :cond_2

    const-string p0, "****"

    return-object p0

    .line 148
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseCookieHeader(Ljava/lang/String;)Lcom/novagrab/core/Creds;
    .locals 7

    if-eqz p0, :cond_5

    .line 163
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 164
    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, ";"

    .line 165
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, p0, v3

    .line 166
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 167
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    const/16 v5, 0x3d

    .line 168
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gtz v5, :cond_2

    goto :goto_1

    .line 170
    :cond_2
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    .line 171
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 172
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_1

    .line 173
    :cond_3
    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 175
    :cond_4
    invoke-static {v0}, Lcom/novagrab/core/Creds;->fromPairs(Ljava/util/Map;)Lcom/novagrab/core/Creds;

    move-result-object p0

    return-object p0

    .line 163
    :cond_5
    :goto_2
    sget-object p0, Lcom/novagrab/core/Creds;->EMPTY:Lcom/novagrab/core/Creds;

    return-object p0
.end method


# virtual methods
.method public clipboardPayload()Ljava/lang/String;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    return-object p0
.end method

.method public cookieHeader(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p1, :cond_0

    const-string p1, ""

    goto :goto_0

    .line 57
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 58
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "buvid3="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; b_nut=1700000000; "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    :cond_1
    invoke-virtual {p0}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result p1

    const-string v1, "; "

    if-eqz p1, :cond_2

    const-string p1, "SESSDATA="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    :cond_2
    iget-object p1, p0, Lcom/novagrab/core/Creds;->biliJct:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "bili_jct="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/novagrab/core/Creds;->biliJct:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    :cond_3
    invoke-virtual {p0}, Lcom/novagrab/core/Creds;->hasUserId()Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "DedeUserID="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_1
    const-string p1, ";"

    .line 63
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_5
    return-object p0
.end method

.method public hasSessdata()Z
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public hasUserId()Z
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public isLoggedIn()Z
    .locals 0

    .line 47
    invoke-virtual {p0}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result p0

    return p0
.end method

.method public maskedSessdata()Ljava/lang/String;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    invoke-static {p0}, Lcom/novagrab/core/Creds;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public merge(Lcom/novagrab/core/Creds;)Lcom/novagrab/core/Creds;
    .locals 4

    if-nez p1, :cond_0

    return-object p0

    .line 193
    :cond_0
    new-instance v0, Lcom/novagrab/core/Creds;

    .line 194
    iget-object v1, p1, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v1, p1, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    .line 195
    :goto_0
    iget-object v2, p1, Lcom/novagrab/core/Creds;->biliJct:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/novagrab/core/Creds;->biliJct:Ljava/lang/String;

    goto :goto_1

    :cond_2
    iget-object v2, p1, Lcom/novagrab/core/Creds;->biliJct:Ljava/lang/String;

    .line 196
    :goto_1
    iget-object v3, p1, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object p0, p0, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    goto :goto_2

    :cond_3
    iget-object p0, p1, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    :goto_2
    invoke-direct {v0, v1, v2, p0}, Lcom/novagrab/core/Creds;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public sameAs(Lcom/novagrab/core/Creds;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 186
    :cond_0
    iget-object v1, p0, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    iget-object v2, p1, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/novagrab/core/Creds;->biliJct:Ljava/lang/String;

    iget-object v2, p1, Lcom/novagrab/core/Creds;->biliJct:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    iget-object p1, p1, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    .line 187
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public status()Ljava/lang/String;
    .locals 2

    .line 153
    invoke-virtual {p0}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "\u672a\u767b\u5f55\uff08\u8bbf\u5ba2\u6863\u4f4d\uff09"

    return-object p0

    .line 154
    :cond_0
    invoke-virtual {p0}, Lcom/novagrab/core/Creds;->hasUserId()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u767b\u5f55 \u00b7 UID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 SESSDATA "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/novagrab/core/Creds;->maskedSessdata()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 155
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u767b\u5f55\uff08\u672a\u53d6\u5230 UID\uff09\u00b7 SESSDATA "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/novagrab/core/Creds;->maskedSessdata()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
