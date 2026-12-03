.class public final Lcom/novagrab/core/Mp4Mux$Result;
.super Ljava/lang/Object;
.source "Mp4Mux.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/Mp4Mux;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public audioFragments:I

.field public bytes:J

.field public fragments:I

.field public note:Ljava/lang/String;

.field public videoFragments:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 28
    iput-object v0, p0, Lcom/novagrab/core/Mp4Mux$Result;->note:Ljava/lang/String;

    return-void
.end method
