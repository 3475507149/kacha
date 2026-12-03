.class public final Lcom/novagrab/core/Json;
.super Ljava/lang/Object;
.source "Json.java"


# instance fields
.field private i:I

.field private final s:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    return-void
.end method

.method public static arr(Ljava/lang/Object;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 38
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/util/List;

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    return-object p0
.end method

.method private array()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 120
    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/novagrab/core/Json;->i:I

    invoke-direct {p0}, Lcom/novagrab/core/Json;->ws()V

    .line 121
    invoke-direct {p0}, Lcom/novagrab/core/Json;->peek()C

    move-result v1

    const/16 v2, 0x5d

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/novagrab/core/Json;->i:I

    return-object v0

    .line 123
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/novagrab/core/Json;->ws()V

    .line 124
    invoke-direct {p0}, Lcom/novagrab/core/Json;->value()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    invoke-direct {p0}, Lcom/novagrab/core/Json;->ws()V

    .line 126
    invoke-direct {p0}, Lcom/novagrab/core/Json;->peek()C

    move-result v1

    const/16 v3, 0x2c

    if-ne v1, v3, :cond_1

    .line 127
    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/novagrab/core/Json;->i:I

    goto :goto_0

    :cond_1
    if-ne v1, v2, :cond_2

    .line 128
    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/novagrab/core/Json;->i:I

    return-object v0

    .line 129
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6570\u7ec4\u672a\u95ed\u5408 @"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static bool(Ljava/util/Map;Ljava/lang/String;Z)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Z)Z"
        }
    .end annotation

    if-nez p0, :cond_0

    return p2

    .line 43
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 44
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 45
    :cond_1
    instance-of p1, p0, Ljava/lang/Double;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    const-wide/16 v2, 0x0

    cmpl-double p0, p0, v2

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    return v0

    .line 46
    :cond_3
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_6

    const-string p1, "true"

    move-object p2, p0

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    move v0, v1

    :cond_5
    :goto_1
    return v0

    :cond_6
    return p2
.end method

.method public static child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 83
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    invoke-static {p0}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static dbl(Ljava/util/Map;Ljava/lang/String;D)D
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "D)D"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 74
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 75
    :goto_0
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    return-wide p0

    .line 76
    :cond_1
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 77
    :try_start_0
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    :cond_2
    return-wide p2
.end method

.method private expect(Ljava/lang/String;)V
    .locals 3

    .line 179
    iget-object v0, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v0, p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 180
    iget v0, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/novagrab/core/Json;->i:I

    return-void

    .line 179
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u671f\u671b "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " @"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static lng(Ljava/util/Map;Ljava/lang/String;J)J
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "J)J"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 65
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 66
    :goto_0
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    return-wide p0

    .line 67
    :cond_1
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 68
    :try_start_0
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    :cond_2
    return-wide p2
.end method

.method private number()Ljava/lang/Double;
    .locals 3

    .line 163
    iget v0, p0, Lcom/novagrab/core/Json;->i:I

    .line 164
    :goto_0
    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    iget-object v2, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 165
    iget-object v1, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    iget v2, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    if-eq v1, v2, :cond_0

    const/16 v2, 0x2b

    if-eq v1, v2, :cond_0

    const/16 v2, 0x2e

    if-eq v1, v2, :cond_0

    const/16 v2, 0x65

    if-eq v1, v2, :cond_0

    const/16 v2, 0x45

    if-eq v1, v2, :cond_0

    const/16 v2, 0x30

    if-lt v1, v2, :cond_1

    const/16 v2, 0x39

    if-gt v1, v2, :cond_1

    .line 166
    :cond_0
    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/novagrab/core/Json;->i:I

    goto :goto_0

    .line 169
    :cond_1
    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    if-eq v0, v1, :cond_2

    .line 170
    iget-object p0, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    .line 169
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u975e\u6cd5\u5b57\u7b26 @"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static obj(Ljava/lang/Object;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 33
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/util/Map;

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    :goto_0
    return-object p0
.end method

.method private object()Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 98
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 99
    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/novagrab/core/Json;->i:I

    invoke-direct {p0}, Lcom/novagrab/core/Json;->ws()V

    .line 100
    invoke-direct {p0}, Lcom/novagrab/core/Json;->peek()C

    move-result v1

    const/16 v2, 0x7d

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/novagrab/core/Json;->i:I

    return-object v0

    .line 102
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/novagrab/core/Json;->ws()V

    .line 103
    invoke-direct {p0}, Lcom/novagrab/core/Json;->string()Ljava/lang/String;

    move-result-object v1

    .line 104
    invoke-direct {p0}, Lcom/novagrab/core/Json;->ws()V

    .line 105
    invoke-direct {p0}, Lcom/novagrab/core/Json;->peek()C

    move-result v3

    const/16 v4, 0x3a

    if-ne v3, v4, :cond_3

    .line 106
    iget v3, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/novagrab/core/Json;->i:I

    .line 107
    invoke-direct {p0}, Lcom/novagrab/core/Json;->ws()V

    .line 108
    invoke-direct {p0}, Lcom/novagrab/core/Json;->value()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    invoke-direct {p0}, Lcom/novagrab/core/Json;->ws()V

    .line 110
    invoke-direct {p0}, Lcom/novagrab/core/Json;->peek()C

    move-result v1

    const/16 v3, 0x2c

    if-ne v1, v3, :cond_1

    .line 111
    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/novagrab/core/Json;->i:I

    goto :goto_0

    :cond_1
    if-ne v1, v2, :cond_2

    .line 112
    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/novagrab/core/Json;->i:I

    return-object v0

    .line 113
    :cond_2
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5bf9\u8c61\u672a\u95ed\u5408 @"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 105
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u7f3a\u5c11\u5192\u53f7 @"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static parse(Ljava/lang/String;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 21
    new-instance v0, Lcom/novagrab/core/Json;

    invoke-direct {v0, p0}, Lcom/novagrab/core/Json;-><init>(Ljava/lang/String;)V

    .line 22
    invoke-direct {v0}, Lcom/novagrab/core/Json;->ws()V

    .line 24
    :try_start_0
    invoke-direct {v0}, Lcom/novagrab/core/Json;->value()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 27
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "JSON \u89e3\u6790\u4e2d\u65ad\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0

    .line 20
    :cond_0
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v0, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u54cd\u5e94\u4e3a\u7a7a"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method

.method private peek()C
    .locals 2

    .line 174
    iget v0, p0, Lcom/novagrab/core/Json;->i:I

    iget-object v1, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 175
    iget-object v0, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    iget p0, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    return p0

    .line 174
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "\u610f\u5916\u7ed3\u675f"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 51
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    if-nez p0, :cond_1

    return-object p2

    .line 53
    :cond_1
    instance-of p1, p0, Ljava/lang/Double;

    if-eqz p1, :cond_2

    .line 54
    move-object p1, p0

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    .line 57
    invoke-static {p1, p2}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    cmpl-double v0, p1, v0

    if-nez v0, :cond_2

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x43abc16d674ec800L    # 1.0E18

    cmpg-double v0, v0, v2

    if-gez v0, :cond_2

    .line 58
    invoke-static {p1, p2}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->stripTrailingZeros()Ljava/math/BigDecimal;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigDecimal;->toPlainString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 61
    :cond_2
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private string()Ljava/lang/String;
    .locals 5

    .line 135
    invoke-direct {p0}, Lcom/novagrab/core/Json;->peek()C

    move-result v0

    const/16 v1, 0x22

    if-ne v0, v1, :cond_9

    .line 136
    iget v0, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/novagrab/core/Json;->i:I

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 138
    :goto_0
    iget v2, p0, Lcom/novagrab/core/Json;->i:I

    iget-object v3, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_8

    .line 139
    iget-object v2, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    iget v3, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v1, :cond_0

    .line 140
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v3, 0x5c

    if-ne v2, v3, :cond_7

    .line 142
    iget-object v2, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    iget v3, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x62

    if-eq v2, v3, :cond_6

    const/16 v3, 0x66

    if-eq v2, v3, :cond_5

    const/16 v3, 0x6e

    if-eq v2, v3, :cond_4

    const/16 v3, 0x72

    if-eq v2, v3, :cond_3

    const/16 v3, 0x74

    if-eq v2, v3, :cond_2

    const/16 v3, 0x75

    if-eq v2, v3, :cond_1

    .line 153
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 150
    :cond_1
    iget-object v2, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    iget v3, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v4, v3, 0x4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 151
    iget v2, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v2, v2, 0x4

    iput v2, p0, Lcom/novagrab/core/Json;->i:I

    goto :goto_0

    :cond_2
    const/16 v2, 0x9

    .line 145
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const/16 v2, 0xd

    .line 146
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_4
    const/16 v2, 0xa

    .line 144
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    const/16 v2, 0xc

    .line 148
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_6
    const/16 v2, 0x8

    .line 147
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 156
    :cond_7
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 159
    :cond_8
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "\u5b57\u7b26\u4e32\u672a\u95ed\u5408"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 135
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u671f\u671b\u5b57\u7b26\u4e32 @"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private value()Ljava/lang/Object;
    .locals 2

    .line 87
    invoke-direct {p0}, Lcom/novagrab/core/Json;->peek()C

    move-result v0

    const/16 v1, 0x7b

    if-ne v0, v1, :cond_0

    .line 88
    invoke-direct {p0}, Lcom/novagrab/core/Json;->object()Ljava/util/Map;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v1, 0x5b

    if-ne v0, v1, :cond_1

    .line 89
    invoke-direct {p0}, Lcom/novagrab/core/Json;->array()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1
    const/16 v1, 0x22

    if-ne v0, v1, :cond_2

    .line 90
    invoke-direct {p0}, Lcom/novagrab/core/Json;->string()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/16 v1, 0x74

    if-ne v0, v1, :cond_3

    const-string v0, "true"

    .line 91
    invoke-direct {p0, v0}, Lcom/novagrab/core/Json;->expect(Ljava/lang/String;)V

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :cond_3
    const/16 v1, 0x66

    if-ne v0, v1, :cond_4

    const-string v0, "false"

    .line 92
    invoke-direct {p0, v0}, Lcom/novagrab/core/Json;->expect(Ljava/lang/String;)V

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :cond_4
    const/16 v1, 0x6e

    if-ne v0, v1, :cond_5

    const-string v0, "null"

    .line 93
    invoke-direct {p0, v0}, Lcom/novagrab/core/Json;->expect(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 94
    :cond_5
    invoke-direct {p0}, Lcom/novagrab/core/Json;->number()Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method private ws()V
    .locals 2

    .line 184
    :goto_0
    iget v0, p0, Lcom/novagrab/core/Json;->i:I

    iget-object v1, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 185
    iget-object v0, p0, Lcom/novagrab/core/Json;->s:Ljava/lang/String;

    iget v1, p0, Lcom/novagrab/core/Json;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_0

    const/16 v1, 0xd

    if-eq v0, v1, :cond_0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_1

    .line 186
    :cond_0
    iget v0, p0, Lcom/novagrab/core/Json;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/novagrab/core/Json;->i:I

    goto :goto_0

    :cond_1
    return-void
.end method
