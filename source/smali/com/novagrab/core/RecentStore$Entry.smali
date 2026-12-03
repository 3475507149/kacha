.class public final Lcom/novagrab/core/RecentStore$Entry;
.super Ljava/lang/Object;
.source "RecentStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/RecentStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field public link:Ljava/lang/String;

.field public platform:Ljava/lang/String;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 16
    iput-object v0, p0, Lcom/novagrab/core/RecentStore$Entry;->platform:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/novagrab/core/RecentStore$Entry;->link:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 16
    iput-object v0, p0, Lcom/novagrab/core/RecentStore$Entry;->platform:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/novagrab/core/RecentStore$Entry;->link:Ljava/lang/String;

    if-nez p1, :cond_0

    move-object p1, v0

    .line 23
    :cond_0
    iput-object p1, p0, Lcom/novagrab/core/RecentStore$Entry;->platform:Ljava/lang/String;

    if-nez p2, :cond_1

    move-object p2, v0

    .line 24
    :cond_1
    iput-object p2, p0, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    if-nez p3, :cond_2

    move-object p3, v0

    .line 25
    :cond_2
    iput-object p3, p0, Lcom/novagrab/core/RecentStore$Entry;->link:Ljava/lang/String;

    return-void
.end method

.method private static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    const-string v0, "|"

    const-string v1, "/"

    .line 43
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\r"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public display()Ljava/lang/String;
    .locals 2

    .line 34
    iget-object v0, p0, Lcom/novagrab/core/RecentStore$Entry;->platform:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/novagrab/core/RecentStore$Entry;->platform:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 35
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "\uff08\u65e0\u6807\u9898\uff09"

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    :goto_1
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public encode()Ljava/lang/String;
    .locals 3

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/novagrab/core/RecentStore$Entry;->platform:Ljava/lang/String;

    invoke-static {v1}, Lcom/novagrab/core/RecentStore$Entry;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/core/RecentStore$Entry;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/core/RecentStore$Entry;->link:Ljava/lang/String;

    invoke-static {p0}, Lcom/novagrab/core/RecentStore$Entry;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public openable()Z
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/novagrab/core/RecentStore$Entry;->link:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/ItemId;->bvid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/novagrab/core/RecentStore$Entry;->link:Ljava/lang/String;

    invoke-static {p0}, Lcom/novagrab/core/ItemId;->aid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
