.class Lcom/novagrab/ui/DetailActivity$20;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Lcom/novagrab/dl/Downloader$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->startDownload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 637
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 645
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    new-instance v1, Lcom/novagrab/ui/DetailActivity$20$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/novagrab/ui/DetailActivity$20$2;-><init>(Lcom/novagrab/ui/DetailActivity$20;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/novagrab/ui/DetailActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onError(Lcom/novagrab/core/GrabException;)V
    .locals 2

    .line 663
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    new-instance v1, Lcom/novagrab/ui/DetailActivity$20$3;

    invoke-direct {v1, p0, p1}, Lcom/novagrab/ui/DetailActivity$20$3;-><init>(Lcom/novagrab/ui/DetailActivity$20;Lcom/novagrab/core/GrabException;)V

    invoke-virtual {v0, v1}, Lcom/novagrab/ui/DetailActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onProgress(Lcom/novagrab/dl/Downloader;)V
    .locals 2

    .line 639
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    new-instance v1, Lcom/novagrab/ui/DetailActivity$20$1;

    invoke-direct {v1, p0, p1}, Lcom/novagrab/ui/DetailActivity$20$1;-><init>(Lcom/novagrab/ui/DetailActivity$20;Lcom/novagrab/dl/Downloader;)V

    invoke-virtual {v0, v1}, Lcom/novagrab/ui/DetailActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
