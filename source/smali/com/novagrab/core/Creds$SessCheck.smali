.class public final Lcom/novagrab/core/Creds$SessCheck;
.super Ljava/lang/Object;
.source "Creds.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/Creds;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SessCheck"
.end annotation


# instance fields
.field public final ok:Z

.field public final reason:Ljava/lang/String;

.field public final value:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-boolean p1, p0, Lcom/novagrab/core/Creds$SessCheck;->ok:Z

    iput-object p2, p0, Lcom/novagrab/core/Creds$SessCheck;->value:Ljava/lang/String;

    iput-object p3, p0, Lcom/novagrab/core/Creds$SessCheck;->reason:Ljava/lang/String;

    return-void
.end method
