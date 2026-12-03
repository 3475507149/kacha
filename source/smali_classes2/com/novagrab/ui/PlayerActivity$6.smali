.class Lcom/novagrab/ui/PlayerActivity$6;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PlayerActivity;->startPlayback()V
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

    .line 149
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 5

    .line 151
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$500(Lcom/novagrab/ui/PlayerActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$900(Lcom/novagrab/ui/PlayerActivity;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 152
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v1, 0x1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->prepared:Z
    invoke-static {v0, v1}, Lcom/novagrab/ui/PlayerActivity;->access$002(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 153
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->preparedAt:J
    invoke-static {v0, v1, v2}, Lcom/novagrab/ui/PlayerActivity;->access$1002(Lcom/novagrab/ui/PlayerActivity;J)J

    .line 154
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->refreshBanner()V
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$400(Lcom/novagrab/ui/PlayerActivity;)V

    .line 155
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 156
    return-void
.end method
