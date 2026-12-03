.class public final Lcom/novagrab/core/HttpResp;
.super Ljava/lang/Object;
.source "HttpResp.java"


# instance fields
.field public final body:Ljava/lang/String;

.field public final bytes:[B

.field public final code:I

.field public final contentType:Ljava/lang/String;

.field public final finalUrl:Ljava/lang/String;


# direct methods
.method public constructor <init>(I[BLjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    if-nez p2, :cond_0

    const/4 p1, 0x0

    new-array p2, p1, [B

    .line 13
    :cond_0
    iput-object p2, p0, Lcom/novagrab/core/HttpResp;->bytes:[B

    .line 14
    new-instance p1, Ljava/lang/String;

    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object p1, p0, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    .line 15
    iput-object p3, p0, Lcom/novagrab/core/HttpResp;->finalUrl:Ljava/lang/String;

    if-nez p4, :cond_1

    const-string p4, ""

    .line 16
    :cond_1
    iput-object p4, p0, Lcom/novagrab/core/HttpResp;->contentType:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public ok()Z
    .locals 1

    .line 19
    iget p0, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v0, 0xc8

    if-lt p0, v0, :cond_0

    const/16 v0, 0x12c

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
