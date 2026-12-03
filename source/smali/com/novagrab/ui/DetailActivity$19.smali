.class Lcom/novagrab/ui/DetailActivity$19;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->probeAudioRates()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;

.field final synthetic val$q:Lcom/novagrab/core/Quality;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/Quality;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 509
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$19;->this$0:Lcom/novagrab/ui/DetailActivity;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$19;->val$q:Lcom/novagrab/core/Quality;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 511
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 512
    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Referer"

    const-string v1, "https://www.bilibili.com/"

    .line 513
    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    :try_start_0
    new-instance v0, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v0}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$19;->val$q:Lcom/novagrab/core/Quality;

    iget-object v1, v1, Lcom/novagrab/core/Quality;->url:Ljava/lang/String;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0xfff

    invoke-virtual/range {v0 .. v6}, Lcom/novagrab/net/AndroidHttp;->getRange(Ljava/lang/String;Ljava/util/Map;JJ)Lcom/novagrab/core/HttpResp;

    move-result-object v0

    .line 517
    iget v1, v0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v2, 0xce

    if-eq v1, v2, :cond_1

    iget v1, v0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 519
    :cond_0
    sget-object v0, Lcom/novagrab/core/AudioProbe;->UNKNOWN:Lcom/novagrab/core/AudioProbe;

    goto :goto_1

    .line 518
    :cond_1
    :goto_0
    iget-object v0, v0, Lcom/novagrab/core/HttpResp;->bytes:[B

    invoke-static {v0}, Lcom/novagrab/core/AudioProbe;->parse([B)Lcom/novagrab/core/AudioProbe;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 523
    :goto_1
    iget v1, v0, Lcom/novagrab/core/AudioProbe;->sampleRate:I

    if-gtz v1, :cond_2

    return-void

    .line 524
    :cond_2
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$19;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/DetailActivity$19$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/DetailActivity$19$1;-><init>(Lcom/novagrab/ui/DetailActivity$19;Lcom/novagrab/core/AudioProbe;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    :catch_0
    return-void
.end method
