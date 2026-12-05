.class Lcom/novagrab/ui/PlayerActivity$11;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PlayerActivity;->startFallback()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/PlayerActivity;)V
    .registers 2

    .line 369
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$11;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 5

    .line 371
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v2

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$11;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-virtual {v0, v1, v2}, Lcom/novagrab/ui/PlayerActivity;->kachaFit(II)V

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$11;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v1, 0x1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->prepared:Z
    invoke-static {v0, v1}, Lcom/novagrab/ui/PlayerActivity;->access$002(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 372
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$11;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->preparedAt:J
    invoke-static {v0, v1, v2}, Lcom/novagrab/ui/PlayerActivity;->access$1702(Lcom/novagrab/ui/PlayerActivity;J)J

    .line 373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fallback onPrepared dur="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$11;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->safeDur(Landroid/media/MediaPlayer;)Ljava/lang/String;
    invoke-static {v1, p1}, Lcom/novagrab/ui/PlayerActivity;->access$1800(Lcom/novagrab/ui/PlayerActivity;Landroid/media/MediaPlayer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$500(Ljava/lang/String;)V

    .line 375
    :try_start_2b
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    .line 378
    goto :goto_35

    .line 376
    :catchall_2f
    move-exception p1

    .line 377
    const-string v0, "fallback start \u5931\u8d25"

    # invokes: Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v0, p1}, Lcom/novagrab/ui/PlayerActivity;->access$1900(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 379
    :goto_35
    return-void
.end method
