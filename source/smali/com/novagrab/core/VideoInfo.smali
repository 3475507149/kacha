.class public final Lcom/novagrab/core/VideoInfo;
.super Ljava/lang/Object;
.source "VideoInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/VideoInfo$Page;
    }
.end annotation


# instance fields
.field public aid:Ljava/lang/String;

.field public authorAvatar:Ljava/lang/String;

.field public authorId:Ljava/lang/String;

.field public authorName:Ljava/lang/String;

.field public authorUrl:Ljava/lang/String;

.field public bvid:Ljava/lang/String;

.field public cid:J

.field public coinCount:J

.field public coverUrl:Ljava/lang/String;

.field public danmakuCount:J

.field public desc:Ljava/lang/String;

.field public durationSec:I

.field public favCount:J

.field public id:Ljava/lang/String;

.field public likeCount:J

.field public loggedIn:Z

.field public pageCount:I

.field public pageIndex:I

.field public final pages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/VideoInfo$Page;",
            ">;"
        }
    .end annotation
.end field

.field public platform:Lcom/novagrab/core/Platform;

.field public playCount:J

.field public pubdate:J

.field public replyCount:J

.field public sessionNote:Ljava/lang/String;

.field public shareCount:J

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    sget-object v0, Lcom/novagrab/core/Platform;->UNKNOWN:Lcom/novagrab/core/Platform;

    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->platform:Lcom/novagrab/core/Platform;

    const-string v0, ""

    .line 8
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->id:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->aid:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->title:Ljava/lang/String;

    .line 11
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->desc:Ljava/lang/String;

    .line 12
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->coverUrl:Ljava/lang/String;

    .line 13
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->authorName:Ljava/lang/String;

    .line 14
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->authorAvatar:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->authorId:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->authorUrl:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 17
    iput-wide v1, p0, Lcom/novagrab/core/VideoInfo;->pubdate:J

    const/4 v3, 0x0

    .line 18
    iput v3, p0, Lcom/novagrab/core/VideoInfo;->durationSec:I

    const-wide/16 v4, -0x1

    .line 19
    iput-wide v4, p0, Lcom/novagrab/core/VideoInfo;->playCount:J

    .line 20
    iput-wide v4, p0, Lcom/novagrab/core/VideoInfo;->likeCount:J

    .line 21
    iput-wide v4, p0, Lcom/novagrab/core/VideoInfo;->danmakuCount:J

    .line 22
    iput-wide v4, p0, Lcom/novagrab/core/VideoInfo;->replyCount:J

    .line 23
    iput-wide v4, p0, Lcom/novagrab/core/VideoInfo;->shareCount:J

    .line 24
    iput-wide v4, p0, Lcom/novagrab/core/VideoInfo;->favCount:J

    .line 25
    iput-wide v4, p0, Lcom/novagrab/core/VideoInfo;->coinCount:J

    .line 26
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    .line 27
    iput-wide v1, p0, Lcom/novagrab/core/VideoInfo;->cid:J

    const/4 v1, 0x1

    .line 28
    iput v1, p0, Lcom/novagrab/core/VideoInfo;->pageCount:I

    .line 29
    iput v1, p0, Lcom/novagrab/core/VideoInfo;->pageIndex:I

    .line 30
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/novagrab/core/VideoInfo;->pages:Ljava/util/List;

    .line 32
    iput-boolean v3, p0, Lcom/novagrab/core/VideoInfo;->loggedIn:Z

    .line 34
    iput-object v0, p0, Lcom/novagrab/core/VideoInfo;->sessionNote:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public durationText()Ljava/lang/String;
    .locals 2

    .line 46
    iget p0, p0, Lcom/novagrab/core/VideoInfo;->durationSec:I

    .line 47
    div-int/lit16 v0, p0, 0xe10

    rem-int/lit16 v1, p0, 0xe10

    div-int/lit8 v1, v1, 0x3c

    rem-int/lit8 p0, p0, 0x3c

    if-lez v0, :cond_0

    .line 48
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%d:%02d:%02d"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 49
    :cond_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%d:%02d"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
