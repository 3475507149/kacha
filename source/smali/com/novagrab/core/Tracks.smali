.class public final Lcom/novagrab/core/Tracks;
.super Ljava/lang/Object;
.source "Tracks.java"


# instance fields
.field public final audio:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/Quality;",
            ">;"
        }
    .end annotation
.end field

.field public hasDash:Z

.field public hasProgressive:Z

.field public sessionNote:Ljava/lang/String;

.field public final video:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/Quality;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    .line 9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    const-string v0, ""

    .line 11
    iput-object v0, p0, Lcom/novagrab/core/Tracks;->sessionNote:Ljava/lang/String;

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lcom/novagrab/core/Tracks;->hasDash:Z

    .line 15
    iput-boolean v0, p0, Lcom/novagrab/core/Tracks;->hasProgressive:Z

    return-void
.end method


# virtual methods
.method public audioById(I)Lcom/novagrab/core/Quality;
    .locals 2

    .line 29
    iget-object p0, p0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/novagrab/core/Quality;

    iget v1, v0, Lcom/novagrab/core/Quality;->qn:I

    if-ne v1, p1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public audioLabel(Lcom/novagrab/core/Quality;)Ljava/lang/String;
    .locals 4

    if-nez p1, :cond_0

    const-string p0, "\u65e0\u97f3\u8f68"

    return-object p0

    .line 46
    :cond_0
    iget-wide v0, p1, Lcom/novagrab/core/Quality;->bandwidth:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 47
    iget p0, p1, Lcom/novagrab/core/Quality;->qn:I

    const/16 v2, 0x7608

    const-string v3, " kbps"

    if-ne p0, v2, :cond_1

    const-string p0, "64K"

    goto :goto_0

    :cond_1
    iget p0, p1, Lcom/novagrab/core/Quality;->qn:I

    const/16 v2, 0x7618

    if-ne p0, v2, :cond_2

    const-string p0, "132K"

    goto :goto_0

    :cond_2
    iget p0, p1, Lcom/novagrab/core/Quality;->qn:I

    const/16 v2, 0x7648

    if-ne p0, v2, :cond_3

    const-string p0, "192K"

    goto :goto_0

    .line 48
    :cond_3
    iget p0, p1, Lcom/novagrab/core/Quality;->qn:I

    const/16 v2, 0x762a

    if-ne p0, v2, :cond_4

    const-string p0, "\u675c\u6bd4\u5168\u666f\u58f0"

    goto :goto_0

    :cond_4
    iget p0, p1, Lcom/novagrab/core/Quality;->qn:I

    const/16 p1, 0x762b

    if-ne p0, p1, :cond_5

    const-string p0, "Hi-Res \u65e0\u635f"

    goto :goto_0

    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 49
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u00b7 "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public audioLineFor(Lcom/novagrab/core/Quality;)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    const-string p0, ""

    return-object p0

    .line 39
    :cond_0
    iget-boolean p1, p1, Lcom/novagrab/core/Quality;->dash:Z

    if-nez p1, :cond_1

    const-string p0, "\u5355\u6587\u4ef6\uff0c\u81ea\u5e26\u97f3\u9891"

    return-object p0

    .line 40
    :cond_1
    iget-object p1, p0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p0, "\u8be5\u6863\u65e0\u97f3\u8f68\uff08\u53ea\u80fd\u5b58\u753b\u9762\uff09"

    return-object p0

    .line 41
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u4e0b\u8f7d\u540e\u542b\u97f3\u9891 \u00b7 \u81ea\u52a8\u5408\u5e76 "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/novagrab/core/Tracks;->bestAudio()Lcom/novagrab/core/Quality;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/novagrab/core/Tracks;->audioLabel(Lcom/novagrab/core/Quality;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bestAudio()Lcom/novagrab/core/Quality;
    .locals 6

    .line 19
    iget-object p0, p0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/novagrab/core/Quality;

    if-eqz v0, :cond_1

    iget-wide v2, v1, Lcom/novagrab/core/Quality;->bandwidth:J

    iget-wide v4, v0, Lcom/novagrab/core/Quality;->bandwidth:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    :cond_1
    move-object v0, v1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public find(Ljava/lang/String;)Lcom/novagrab/core/Quality;
    .locals 2

    .line 24
    iget-object p0, p0, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/novagrab/core/Quality;

    invoke-virtual {v0}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method
