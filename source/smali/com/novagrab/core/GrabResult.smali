.class public final Lcom/novagrab/core/GrabResult;
.super Ljava/lang/Object;
.source "GrabResult.java"


# instance fields
.field public danmaku:Lcom/novagrab/core/DanmakuSet;

.field public final danmakuLog:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public danmakuNote:Ljava/lang/String;

.field public info:Lcom/novagrab/core/VideoInfo;

.field public link:Lcom/novagrab/core/LinkInfo;

.field public tracks:Lcom/novagrab/core/Tracks;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 9
    iput-object v0, p0, Lcom/novagrab/core/GrabResult;->danmakuNote:Ljava/lang/String;

    .line 11
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/GrabResult;->danmakuLog:Ljava/util/List;

    return-void
.end method
