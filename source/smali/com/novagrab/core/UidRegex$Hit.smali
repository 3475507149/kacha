.class public final Lcom/novagrab/core/UidRegex$Hit;
.super Ljava/lang/Object;
.source "UidRegex.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/UidRegex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Hit"
.end annotation


# instance fields
.field public final mid:Ljava/lang/String;

.field public final pattern:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/novagrab/core/UidRegex$Hit;->mid:Ljava/lang/String;

    iput-object p2, p0, Lcom/novagrab/core/UidRegex$Hit;->pattern:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public ok()Z
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/novagrab/core/UidRegex$Hit;->mid:Ljava/lang/String;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
