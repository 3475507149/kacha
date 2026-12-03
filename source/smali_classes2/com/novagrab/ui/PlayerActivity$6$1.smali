.class Lcom/novagrab/ui/PlayerActivity$6$1;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PlayerActivity$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/PlayerActivity$6;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/PlayerActivity$6;)V
    .registers 2

    .line 220
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$6$1;->this$1:Lcom/novagrab/ui/PlayerActivity$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 222
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$6$1;->this$1:Lcom/novagrab/ui/PlayerActivity$6;

    iget-object v0, v0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v1, 0x0

    # setter for: Lcom/novagrab/ui/PlayerActivity;->busy:Z
    invoke-static {v0, v1}, Lcom/novagrab/ui/PlayerActivity;->access$1502(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 223
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$6$1;->this$1:Lcom/novagrab/ui/PlayerActivity$6;

    iget-object v0, v0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->startPlayback()V
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$1100(Lcom/novagrab/ui/PlayerActivity;)V

    .line 224
    return-void
.end method
