.class public final Lcom/novagrab/core/AuthorLink$Check;
.super Ljava/lang/Object;
.source "AuthorLink.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/AuthorLink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Check"
.end annotation


# instance fields
.field public final mid:Ljava/lang/String;

.field public final ok:Z

.field public final reason:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-boolean p1, p0, Lcom/novagrab/core/AuthorLink$Check;->ok:Z

    iput-object p2, p0, Lcom/novagrab/core/AuthorLink$Check;->mid:Ljava/lang/String;

    iput-object p3, p0, Lcom/novagrab/core/AuthorLink$Check;->reason:Ljava/lang/String;

    return-void
.end method

.method public static bad(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;
    .locals 3

    .line 100
    new-instance v0, Lcom/novagrab/core/AuthorLink$Check;

    const/4 v1, 0x0

    const-string v2, ""

    invoke-direct {v0, v1, v2, p0}, Lcom/novagrab/core/AuthorLink$Check;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method
