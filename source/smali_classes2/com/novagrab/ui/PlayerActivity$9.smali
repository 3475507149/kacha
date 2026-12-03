.class Lcom/novagrab/ui/PlayerActivity$9;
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

    .line 193
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$9;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .registers 5

    .line 195
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$9;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v1, 0x1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->prepared:Z
    invoke-static {v0, v1}, Lcom/novagrab/ui/PlayerActivity;->access$002(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 196
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$9;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->preparedAt:J
    invoke-static {v0, v1, v2}, Lcom/novagrab/ui/PlayerActivity;->access$1002(Lcom/novagrab/ui/PlayerActivity;J)J

    .line 197
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 198
    return-void
.end method
