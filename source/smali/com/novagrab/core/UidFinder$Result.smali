.class public final Lcom/novagrab/core/UidFinder$Result;
.super Ljava/lang/Object;
.source "UidFinder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/UidFinder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final level:I

.field public final mid:Ljava/lang/String;

.field public note:Ljava/lang/String;

.field public final source:Ljava/lang/String;

.field public final steps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/UidFinder$Step;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    const-string v0, ""

    .line 44
    iput-object v0, p0, Lcom/novagrab/core/UidFinder$Result;->note:Ljava/lang/String;

    if-nez p1, :cond_0

    move-object p1, v0

    .line 47
    :cond_0
    iput-object p1, p0, Lcom/novagrab/core/UidFinder$Result;->mid:Ljava/lang/String;

    .line 48
    iput p2, p0, Lcom/novagrab/core/UidFinder$Result;->level:I

    if-nez p3, :cond_1

    move-object p3, v0

    .line 49
    :cond_1
    iput-object p3, p0, Lcom/novagrab/core/UidFinder$Result;->source:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public diagnostic()Ljava/lang/String;
    .locals 4

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 62
    iget-object v1, p0, Lcom/novagrab/core/UidFinder$Result;->steps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v3, 0xa

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/novagrab/core/UidFinder$Step;

    invoke-virtual {v2}, Lcom/novagrab/core/UidFinder$Step;->line()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 63
    :cond_0
    iget-object v1, p0, Lcom/novagrab/core/UidFinder$Result;->note:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/novagrab/core/UidFinder$Result;->note:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 64
    :cond_1
    invoke-virtual {p0}, Lcom/novagrab/core/UidFinder$Result;->ok()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u7ed3\u8bba\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/novagrab/core/UidFinder$Result;->sourceText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\uff0cUID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/core/UidFinder$Result;->mid:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    const-string p0, "\u7ed3\u8bba\uff1a\u81ea\u52a8\u53d6 UID \u5931\u8d25\uff08\u56db\u7ea7\u90fd\u6ca1\u62ff\u5230\u5408\u6cd5 UID\uff09"

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public ok()Z
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/novagrab/core/UidFinder$Result;->mid:Ljava/lang/String;

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public sourceText()Ljava/lang/String;
    .locals 2

    .line 55
    invoke-virtual {p0}, Lcom/novagrab/core/UidFinder$Result;->ok()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, "\u81ea\u52a8\u53d6 UID \u5931\u8d25"

    return-object p0

    .line 56
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u7b2c "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/novagrab/core/UidFinder$Result;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u7ea7 \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/core/UidFinder$Result;->source:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
