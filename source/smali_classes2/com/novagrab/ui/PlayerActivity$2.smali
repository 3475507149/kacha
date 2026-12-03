.class Lcom/novagrab/ui/PlayerActivity$2;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/ui/PlayerActivity;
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

    .line 89
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$2;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 91
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$2;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->refreshBanner()V
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$700(Lcom/novagrab/ui/PlayerActivity;)V

    .line 92
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$2;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$800(Lcom/novagrab/ui/PlayerActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 93
    return-void
.end method
