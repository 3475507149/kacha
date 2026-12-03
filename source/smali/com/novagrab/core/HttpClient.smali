.class public interface abstract Lcom/novagrab/core/HttpClient;
.super Ljava/lang/Object;
.source "HttpClient.java"


# virtual methods
.method public abstract get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/novagrab/core/HttpResp;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public getRange(Ljava/lang/String;Ljava/util/Map;JJ)Lcom/novagrab/core/HttpResp;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;JJ)",
            "Lcom/novagrab/core/HttpResp;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    invoke-interface {p0, p1, p2}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0

    return-object p0
.end method

.method public abstract head(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/novagrab/core/HttpResp;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
