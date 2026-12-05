.class public final Lcom/novagrab/ui/CdnFix;
.super Ljava/lang/Object;
.source "CdnFix.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method static host(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 47
    if-nez p0, :cond_5

    .line 48
    const-string p0, ""

    return-object p0

    .line 50
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 51
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 52
    if-gez v0, :cond_13

    const/4 v0, 0x0

    goto :goto_15

    :cond_13
    add-int/lit8 v0, v0, 0x3

    .line 53
    :goto_15
    const/16 v1, 0x2f

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 54
    if-gez v1, :cond_22

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_26

    :cond_22
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_26
    return-object p0
.end method

.method static https(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 58
    if-nez p0, :cond_5

    .line 59
    const-string p0, ""

    return-object p0

    .line 61
    :cond_5
    const-string v0, "//"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 64
    :cond_21
    const-string v0, "http://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 67
    :cond_42
    return-object p0
.end method

.method static isPcdn(Ljava/lang/String;)Z
    .registers 2

    .line 42
    invoke-static {p0}, Lcom/novagrab/ui/CdnFix;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 43
    const-string v0, "mcdn"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1f

    const-string v0, "szbdyd"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1f

    const-string v0, "pcdn"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    :goto_20
    return p0
.end method

.method public static keep(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 25
    invoke-static {p0}, Lcom/novagrab/ui/CdnFix;->isPcdn(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_b

    :cond_7
    invoke-static {p0}, Lcom/novagrab/ui/CdnFix;->https(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_b
    return-object p0
.end method

.method public static pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 30
    if-eqz p0, :cond_21

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_21

    .line 33
    :cond_9
    invoke-static {p0}, Lcom/novagrab/ui/CdnFix;->isPcdn(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-static {p1}, Lcom/novagrab/ui/CdnFix;->isPcdn(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 34
    return-object p1

    .line 37
    :cond_1e
    goto :goto_26

    .line 36
    :catchall_1f
    move-exception p1

    goto :goto_26

    .line 31
    :cond_21
    :goto_21
    if-nez p1, :cond_27

    const-string p1, ""
    :try_end_25
    .catchall {:try_start_2 .. :try_end_25} :catchall_1f

    goto :goto_27

    .line 38
    :goto_26
    return-object p0

    .line 31
    :cond_27
    :goto_27
    return-object p1
.end method

.method public static url(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 19
    invoke-static {p0, p1}, Lcom/novagrab/ui/CdnFix;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 20
    invoke-static {p0}, Lcom/novagrab/ui/CdnFix;->isPcdn(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_f

    :cond_b
    invoke-static {p0}, Lcom/novagrab/ui/CdnFix;->https(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_f
    return-object p0
.end method
