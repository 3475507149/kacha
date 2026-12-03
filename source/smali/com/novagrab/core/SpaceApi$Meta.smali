.class public final Lcom/novagrab/core/SpaceApi$Meta;
.super Ljava/lang/Object;
.source "SpaceApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/SpaceApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Meta"
.end annotation


# instance fields
.field public accInfoLine:Ljava/lang/String;

.field public accState:Lcom/novagrab/core/TabState;

.field public follower:J

.field public following:J

.field public likes:J

.field public videos:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 56
    iput-wide v0, p0, Lcom/novagrab/core/SpaceApi$Meta;->follower:J

    iput-wide v0, p0, Lcom/novagrab/core/SpaceApi$Meta;->following:J

    iput-wide v0, p0, Lcom/novagrab/core/SpaceApi$Meta;->videos:J

    iput-wide v0, p0, Lcom/novagrab/core/SpaceApi$Meta;->likes:J

    const-string v0, ""

    .line 57
    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$Meta;->accInfoLine:Ljava/lang/String;

    .line 58
    sget-object v0, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$Meta;->accState:Lcom/novagrab/core/TabState;

    return-void
.end method
