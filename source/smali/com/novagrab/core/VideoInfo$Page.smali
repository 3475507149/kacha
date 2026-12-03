.class public final Lcom/novagrab/core/VideoInfo$Page;
.super Ljava/lang/Object;
.source "VideoInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/VideoInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Page"
.end annotation


# instance fields
.field public cid:J

.field public durationSec:I

.field public part:Ljava/lang/String;


# direct methods
.method public constructor <init>(JLjava/lang/String;I)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-wide p1, p0, Lcom/novagrab/core/VideoInfo$Page;->cid:J

    iput-object p3, p0, Lcom/novagrab/core/VideoInfo$Page;->part:Ljava/lang/String;

    iput p4, p0, Lcom/novagrab/core/VideoInfo$Page;->durationSec:I

    return-void
.end method
