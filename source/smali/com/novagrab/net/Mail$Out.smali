.class public final Lcom/novagrab/net/Mail$Out;
.super Ljava/lang/Object;
.source "Mail.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/net/Mail;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Out"
.end annotation


# instance fields
.field public final msg:Ljava/lang/String;

.field public final ok:Z


# direct methods
.method public constructor <init>(ZLjava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-boolean p1, p0, Lcom/novagrab/net/Mail$Out;->ok:Z

    .line 30
    iput-object p2, p0, Lcom/novagrab/net/Mail$Out;->msg:Ljava/lang/String;

    .line 31
    return-void
.end method
