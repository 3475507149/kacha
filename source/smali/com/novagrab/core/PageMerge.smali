.class public final Lcom/novagrab/core/PageMerge;
.super Ljava/lang/Object;
.source "PageMerge.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static append(Ljava/util/List;Ljava/util/List;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/novagrab/core/AuthorPage$Item;",
            ">;",
            "Ljava/util/List<",
            "Lcom/novagrab/core/AuthorPage$Item;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 13
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 14
    :cond_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 15
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/novagrab/core/AuthorPage$Item;

    invoke-static {v3}, Lcom/novagrab/core/PageMerge;->key(Lcom/novagrab/core/AuthorPage$Item;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 17
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/novagrab/core/AuthorPage$Item;

    .line 18
    invoke-static {v2}, Lcom/novagrab/core/PageMerge;->key(Lcom/novagrab/core/AuthorPage$Item;)Ljava/lang/String;

    move-result-object v3

    .line 19
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    .line 20
    :cond_3
    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 21
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    return v0
.end method

.method public static copy(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public static isEnd(ZII)Z
    .locals 1

    const/4 v0, 0x1

    if-gtz p1, :cond_0

    return v0

    :cond_0
    if-nez p0, :cond_1

    return v0

    :cond_1
    if-lez p2, :cond_2

    if-ge p1, p2, :cond_2

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static key(Lcom/novagrab/core/AuthorPage$Item;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 29
    :cond_0
    iget-object v1, p0, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object p0, p0, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    return-object p0

    .line 30
    :cond_1
    iget-object v1, p0, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "av"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 31
    :cond_2
    iget-object v1, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object p0, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    return-object p0

    .line 32
    :cond_3
    iget-object v1, p0, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    :goto_0
    return-object v0
.end method
