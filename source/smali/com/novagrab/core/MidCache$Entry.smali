.class public final Lcom/novagrab/core/MidCache$Entry;
.super Ljava/lang/Object;
.source "MidCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/MidCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field public final mid:Ljava/lang/String;

.field public final source:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/novagrab/core/MidCache$Entry;->mid:Ljava/lang/String;

    iput-object p2, p0, Lcom/novagrab/core/MidCache$Entry;->source:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public ok()Z
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/novagrab/core/MidCache$Entry;->mid:Ljava/lang/String;

    invoke-static {p0}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
