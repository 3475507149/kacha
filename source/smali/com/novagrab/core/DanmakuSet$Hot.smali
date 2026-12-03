.class public final Lcom/novagrab/core/DanmakuSet$Hot;
.super Ljava/lang/Object;
.source "DanmakuSet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/DanmakuSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Hot"
.end annotation


# instance fields
.field public final count:I

.field public final firstTime:D

.field public final mode:I

.field public final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;IDI)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/novagrab/core/DanmakuSet$Hot;->text:Ljava/lang/String;

    iput p2, p0, Lcom/novagrab/core/DanmakuSet$Hot;->count:I

    iput-wide p3, p0, Lcom/novagrab/core/DanmakuSet$Hot;->firstTime:D

    iput p5, p0, Lcom/novagrab/core/DanmakuSet$Hot;->mode:I

    return-void
.end method
