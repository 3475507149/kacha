.class Lcom/novagrab/core/TitleMatch$1;
.super Ljava/lang/Object;
.source "TitleMatch.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/core/TitleMatch;->rank(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/novagrab/core/TitleMatch$Scored;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/novagrab/core/TitleMatch$Scored;Lcom/novagrab/core/TitleMatch$Scored;)I
    .locals 4

    .line 89
    iget-wide v0, p2, Lcom/novagrab/core/TitleMatch$Scored;->score:D

    iget-wide v2, p1, Lcom/novagrab/core/TitleMatch$Scored;->score:D

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    if-eqz p0, :cond_0

    return p0

    .line 91
    :cond_0
    iget-object p0, p2, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    iget-wide v0, p0, Lcom/novagrab/core/SearchApi$Item;->play:J

    iget-object p0, p1, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    iget-wide p0, p0, Lcom/novagrab/core/SearchApi$Item;->play:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 87
    check-cast p1, Lcom/novagrab/core/TitleMatch$Scored;

    check-cast p2, Lcom/novagrab/core/TitleMatch$Scored;

    invoke-virtual {p0, p1, p2}, Lcom/novagrab/core/TitleMatch$1;->compare(Lcom/novagrab/core/TitleMatch$Scored;Lcom/novagrab/core/TitleMatch$Scored;)I

    move-result p0

    return p0
.end method
