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

    .line 68
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 70
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->prepared:Z
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$000(Lcom/novagrab/ui/PlayerActivity;)Z

    move-result v0

    if-nez v0, :cond_7c

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->fallback:Z
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$100(Lcom/novagrab/ui/PlayerActivity;)Z

    move-result v0

    if-nez v0, :cond_7c

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$200(Lcom/novagrab/ui/PlayerActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_7c

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "watchdog 8000ms \u6ca1\u51c6\u5907\u597d -> \u9000\u56de\u7cfb\u7edf\u4e32\u6d41 code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 72
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v1

    if-nez v1, :cond_2e

    const-string v1, "-1"

    goto :goto_3c

    :cond_2e
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v1

    invoke-virtual {v1}, Lcom/novagrab/dl/HttpSource;->code()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_3c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " err="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 73
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v1

    if-nez v1, :cond_51

    const-string v1, ""

    goto :goto_5b

    :cond_51
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v1

    invoke-virtual {v1}, Lcom/novagrab/dl/HttpSource;->err()Ljava/lang/String;

    move-result-object v1

    :goto_5b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " reads="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->reads()I
    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->access$400(Lcom/novagrab/ui/PlayerActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 71
    # invokes: Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$500(Ljava/lang/String;)V

    .line 74
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v1, 0x0

    # invokes: Lcom/novagrab/ui/PlayerActivity;->fail(ZII)V
    invoke-static {v0, v1, v1, v1}, Lcom/novagrab/ui/PlayerActivity;->access$600(Lcom/novagrab/ui/PlayerActivity;ZII)V

    .line 76
    :cond_7c
    return-void
.end method
