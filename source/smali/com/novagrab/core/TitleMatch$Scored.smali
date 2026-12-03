.class public final Lcom/novagrab/core/TitleMatch$Scored;
.super Ljava/lang/Object;
.source "TitleMatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/TitleMatch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Scored"
.end annotation


# instance fields
.field public final item:Lcom/novagrab/core/SearchApi$Item;

.field public final score:D


# direct methods
.method public constructor <init>(Lcom/novagrab/core/SearchApi$Item;D)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    .line 27
    iput-wide p2, p0, Lcom/novagrab/core/TitleMatch$Scored;->score:D

    return-void
.end method
