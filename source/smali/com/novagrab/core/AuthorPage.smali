.class public final Lcom/novagrab/core/AuthorPage;
.super Ljava/lang/Object;
.source "AuthorPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/AuthorPage$Item;
    }
.end annotation


# instance fields
.field public face:Ljava/lang/String;

.field public follower:J

.field public following:J

.field public final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/AuthorPage$Item;",
            ">;"
        }
    .end annotation
.end field

.field public level:I

.field public likes:J

.field public listBlocked:Z

.field public listNote:Ljava/lang/String;

.field public mid:J

.field public name:Ljava/lang/String;

.field public sign:Ljava/lang/String;

.field public videoCount:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 10
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage;->name:Ljava/lang/String;

    .line 11
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage;->face:Ljava/lang/String;

    .line 12
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage;->sign:Ljava/lang/String;

    const-wide/16 v1, -0x1

    .line 14
    iput-wide v1, p0, Lcom/novagrab/core/AuthorPage;->follower:J

    .line 15
    iput-wide v1, p0, Lcom/novagrab/core/AuthorPage;->following:J

    .line 16
    iput-wide v1, p0, Lcom/novagrab/core/AuthorPage;->videoCount:J

    .line 17
    iput-wide v1, p0, Lcom/novagrab/core/AuthorPage;->likes:J

    .line 19
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/novagrab/core/AuthorPage;->items:Ljava/util/List;

    .line 22
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage;->listNote:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public followerText()Ljava/lang/String;
    .locals 4

    .line 95
    iget-wide v0, p0, Lcom/novagrab/core/AuthorPage;->follower:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gez p0, :cond_0

    const-string p0, "\u2014"

    goto :goto_0

    :cond_0
    invoke-static {v0, v1}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public followingText()Ljava/lang/String;
    .locals 4

    .line 97
    iget-wide v0, p0, Lcom/novagrab/core/AuthorPage;->following:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gez p0, :cond_0

    const-string p0, "\u2014"

    goto :goto_0

    :cond_0
    invoke-static {v0, v1}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public hasList()Z
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/novagrab/core/AuthorPage;->items:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public videoCountText()Ljava/lang/String;
    .locals 4

    .line 99
    iget-wide v0, p0, Lcom/novagrab/core/AuthorPage;->videoCount:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gez p0, :cond_0

    const-string p0, "\u2014"

    goto :goto_0

    :cond_0
    invoke-static {v0, v1}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method
