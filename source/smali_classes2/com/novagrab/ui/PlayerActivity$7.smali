.class Lcom/novagrab/ui/PlayerActivity$7;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PlayerActivity;->beginPlay(Ljava/lang/String;)V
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

    .line 290
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 8

    .line 292
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getVideoHeight()I

    move-result v2

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-virtual {v0, v1, v2}, Lcom/novagrab/ui/PlayerActivity;->kachaFit(II)V

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$800(Lcom/novagrab/ui/PlayerActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$1600(Lcom/novagrab/ui/PlayerActivity;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 293
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v1, 0x1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->prepared:Z
    invoke-static {v0, v1}, Lcom/novagrab/ui/PlayerActivity;->access$002(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 294
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->preparedAt:J
    invoke-static {v0, v1, v2}, Lcom/novagrab/ui/PlayerActivity;->access$1702(Lcom/novagrab/ui/PlayerActivity;J)J

    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPrepared dur="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->safeDur(Landroid/media/MediaPlayer;)Ljava/lang/String;
    invoke-static {v1, p1}, Lcom/novagrab/ui/PlayerActivity;->access$1800(Lcom/novagrab/ui/PlayerActivity;Landroid/media/MediaPlayer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 296
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v1

    if-nez v1, :cond_44

    const-string v1, "-1"

    goto :goto_52

    :cond_44
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v1

    invoke-virtual {v1}, Lcom/novagrab/dl/HttpSource;->code()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_52
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " got="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 297
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v1

    const-wide/16 v2, 0x0

    if-nez v1, :cond_68

    move-wide v4, v2

    goto :goto_72

    :cond_68
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v1

    invoke-virtual {v1}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v4

    :goto_72
    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 298
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v1

    if-nez v1, :cond_85

    goto :goto_8f

    :cond_85
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v1

    invoke-virtual {v1}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v2

    :goto_8f
    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 295
    # invokes: Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$500(Ljava/lang/String;)V

    .line 299
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$7;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->refreshBanner()V
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$700(Lcom/novagrab/ui/PlayerActivity;)V

    .line 301
    :try_start_9f
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V
    :try_end_a2
    .catchall {:try_start_9f .. :try_end_a2} :catchall_a3

    .line 304
    goto :goto_a9

    .line 302
    :catchall_a3
    move-exception p1

    .line 303
    const-string v0, "start \u5931\u8d25"

    # invokes: Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V
    invoke-static {v0, p1}, Lcom/novagrab/ui/PlayerActivity;->access$1900(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 305
    :goto_a9
    return-void
.end method
