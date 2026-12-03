.class Lcom/novagrab/core/BiliApi$1;
.super Ljava/lang/Object;
.source "BiliApi.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/core/BiliApi;->tracks(Lcom/novagrab/core/VideoInfo;)Lcom/novagrab/core/Tracks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/novagrab/core/Quality;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/core/BiliApi;


# direct methods
.method constructor <init>(Lcom/novagrab/core/BiliApi;)V
    .locals 0

    .line 328
    iput-object p1, p0, Lcom/novagrab/core/BiliApi$1;->this$0:Lcom/novagrab/core/BiliApi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/novagrab/core/Quality;Lcom/novagrab/core/Quality;)I
    .locals 4

    .line 330
    iget-boolean p0, p1, Lcom/novagrab/core/Quality;->dash:Z

    iget-boolean v0, p2, Lcom/novagrab/core/Quality;->dash:Z

    if-eq p0, v0, :cond_1

    iget-boolean p0, p1, Lcom/novagrab/core/Quality;->dash:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0

    .line 331
    :cond_1
    iget p0, p1, Lcom/novagrab/core/Quality;->height:I

    iget v0, p2, Lcom/novagrab/core/Quality;->height:I

    if-eq p0, v0, :cond_2

    iget p0, p2, Lcom/novagrab/core/Quality;->height:I

    iget p1, p1, Lcom/novagrab/core/Quality;->height:I

    sub-int/2addr p0, p1

    return p0

    .line 332
    :cond_2
    iget p0, p1, Lcom/novagrab/core/Quality;->qn:I

    iget v0, p2, Lcom/novagrab/core/Quality;->qn:I

    if-eq p0, v0, :cond_3

    iget p0, p2, Lcom/novagrab/core/Quality;->qn:I

    iget p1, p1, Lcom/novagrab/core/Quality;->qn:I

    sub-int/2addr p0, p1

    return p0

    .line 333
    :cond_3
    iget-wide v0, p1, Lcom/novagrab/core/Quality;->bandwidth:J

    iget-wide v2, p2, Lcom/novagrab/core/Quality;->bandwidth:J

    cmp-long p0, v0, v2

    if-eqz p0, :cond_4

    iget-wide v0, p2, Lcom/novagrab/core/Quality;->bandwidth:J

    iget-wide p0, p1, Lcom/novagrab/core/Quality;->bandwidth:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0

    .line 334
    :cond_4
    iget-object p0, p1, Lcom/novagrab/core/Quality;->codec:Ljava/lang/String;

    iget-object p1, p2, Lcom/novagrab/core/Quality;->codec:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 328
    check-cast p1, Lcom/novagrab/core/Quality;

    check-cast p2, Lcom/novagrab/core/Quality;

    invoke-virtual {p0, p1, p2}, Lcom/novagrab/core/BiliApi$1;->compare(Lcom/novagrab/core/Quality;Lcom/novagrab/core/Quality;)I

    move-result p0

    return p0
.end method
