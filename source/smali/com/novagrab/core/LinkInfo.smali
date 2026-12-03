.class public final Lcom/novagrab/core/LinkInfo;
.super Ljava/lang/Object;
.source "LinkInfo.java"


# instance fields
.field public final id:Ljava/lang/String;

.field public final needsRedirect:Z

.field public final platform:Lcom/novagrab/core/Platform;

.field public final rawText:Ljava/lang/String;

.field public final url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/novagrab/core/Platform;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/novagrab/core/LinkInfo;->platform:Lcom/novagrab/core/Platform;

    const-string p1, ""

    if-nez p2, :cond_0

    move-object p2, p1

    .line 15
    :cond_0
    iput-object p2, p0, Lcom/novagrab/core/LinkInfo;->id:Ljava/lang/String;

    if-nez p3, :cond_1

    move-object p3, p1

    .line 16
    :cond_1
    iput-object p3, p0, Lcom/novagrab/core/LinkInfo;->url:Ljava/lang/String;

    .line 17
    iput-boolean p4, p0, Lcom/novagrab/core/LinkInfo;->needsRedirect:Z

    if-nez p5, :cond_2

    move-object p5, p1

    .line 18
    :cond_2
    iput-object p5, p0, Lcom/novagrab/core/LinkInfo;->rawText:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/novagrab/core/LinkInfo;->platform:Lcom/novagrab/core/Platform;

    iget-object v1, v1, Lcom/novagrab/core/Platform;->cn:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/novagrab/core/LinkInfo;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/novagrab/core/LinkInfo;->needsRedirect:Z

    if-eqz v1, :cond_0

    const-string v1, " (\u77ed\u94fe)"

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/core/LinkInfo;->url:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
