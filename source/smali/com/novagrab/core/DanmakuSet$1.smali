.class Lcom/novagrab/core/DanmakuSet$1;
.super Ljava/lang/Object;
.source "DanmakuSet.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/core/DanmakuSet;->parse(Ljava/lang/String;)Lcom/novagrab/core/DanmakuSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/novagrab/core/Danmaku;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/novagrab/core/Danmaku;Lcom/novagrab/core/Danmaku;)I
    .locals 2

    .line 49
    iget-wide p0, p1, Lcom/novagrab/core/Danmaku;->time:D

    iget-wide v0, p2, Lcom/novagrab/core/Danmaku;->time:D

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 47
    check-cast p1, Lcom/novagrab/core/Danmaku;

    check-cast p2, Lcom/novagrab/core/Danmaku;

    invoke-virtual {p0, p1, p2}, Lcom/novagrab/core/DanmakuSet$1;->compare(Lcom/novagrab/core/Danmaku;Lcom/novagrab/core/Danmaku;)I

    move-result p0

    return p0
.end method
