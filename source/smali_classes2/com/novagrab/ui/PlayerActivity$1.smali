.class Lcom/novagrab/ui/PlayerActivity$1;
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

    .line 54
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 56
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->prepared:Z
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$000(Lcom/novagrab/ui/PlayerActivity;)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->fallback:Z
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$100(Lcom/novagrab/ui/PlayerActivity;)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$200(Lcom/novagrab/ui/PlayerActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 57
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v1, 0x0

    # invokes: Lcom/novagrab/ui/PlayerActivity;->handleError(II)V
    invoke-static {v0, v1, v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;II)V

    .line 59
    :cond_1e
    return-void
.end method
