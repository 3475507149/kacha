.class public final Lcom/novagrab/core/MidCache;
.super Ljava/lang/Object;
.source "MidCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/MidCache$Entry;
    }
.end annotation


# instance fields
.field private final store:Lcom/novagrab/core/MidStore;


# direct methods
.method public constructor <init>(Lcom/novagrab/core/MidStore;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/novagrab/core/MidCache;->store:Lcom/novagrab/core/MidStore;

    return-void
.end method

.method private static key(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "uid_"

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


# virtual methods
.method public clearBvid(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 44
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 45
    :cond_0
    iget-object p0, p0, Lcom/novagrab/core/MidCache;->store:Lcom/novagrab/core/MidStore;

    invoke-static {p1}, Lcom/novagrab/core/MidCache;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/novagrab/core/MidStore;->remove(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public get(Ljava/lang/String;)Lcom/novagrab/core/MidCache$Entry;
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 25
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 26
    :cond_0
    iget-object p0, p0, Lcom/novagrab/core/MidCache;->store:Lcom/novagrab/core/MidStore;

    invoke-static {p1}, Lcom/novagrab/core/MidCache;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/novagrab/core/MidStore;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 27
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_2

    :cond_1
    const/16 p1, 0x7c

    .line 28
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-gez p1, :cond_2

    move-object v1, p0

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 29
    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-gez p1, :cond_3

    const-string p0, "\u7f13\u5b58"

    goto :goto_1

    :cond_3
    add-int/lit8 p1, p1, 0x1

    .line 30
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 31
    :goto_1
    invoke-static {v1}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    return-object v0

    .line 32
    :cond_4
    new-instance p1, Lcom/novagrab/core/MidCache$Entry;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Lcom/novagrab/core/MidCache$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_5
    :goto_2
    return-object v0
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 37
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 38
    :cond_0
    invoke-static {p2}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 39
    :cond_1
    iget-object p0, p0, Lcom/novagrab/core/MidCache;->store:Lcom/novagrab/core/MidStore;

    invoke-static {p1}, Lcom/novagrab/core/MidCache;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "|"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p3, :cond_2

    const-string p3, ""

    :cond_2
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Lcom/novagrab/core/MidStore;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v0
.end method
