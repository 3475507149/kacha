.class public final Lcom/novagrab/core/Danmaku;
.super Ljava/lang/Object;
.source "Danmaku.java"


# instance fields
.field public final color:I

.field public midHash:Ljava/lang/String;

.field public final mode:I

.field public final rawP:Ljava/lang/String;

.field public final sentAt:J

.field public final size:I

.field public final text:Ljava/lang/String;

.field public final time:D


# direct methods
.method public constructor <init>(DIIIJLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 13
    iput-object v0, p0, Lcom/novagrab/core/Danmaku;->midHash:Ljava/lang/String;

    .line 16
    iput-wide p1, p0, Lcom/novagrab/core/Danmaku;->time:D

    iput p3, p0, Lcom/novagrab/core/Danmaku;->mode:I

    iput p4, p0, Lcom/novagrab/core/Danmaku;->size:I

    iput p5, p0, Lcom/novagrab/core/Danmaku;->color:I

    .line 17
    iput-wide p6, p0, Lcom/novagrab/core/Danmaku;->sentAt:J

    iput-object p8, p0, Lcom/novagrab/core/Danmaku;->rawP:Ljava/lang/String;

    iput-object p9, p0, Lcom/novagrab/core/Danmaku;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(DIIIJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct/range {p0 .. p9}, Lcom/novagrab/core/Danmaku;-><init>(DIIIJLjava/lang/String;Ljava/lang/String;)V

    if-nez p10, :cond_0

    const-string p10, ""

    .line 22
    :cond_0
    iput-object p10, p0, Lcom/novagrab/core/Danmaku;->midHash:Ljava/lang/String;

    return-void
.end method
