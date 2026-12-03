.class Lcom/novagrab/ui/PlayerActivity$10;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    .line 323
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$10;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .registers 5

    .line 325
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "md onError what="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " extra="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " code="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 326
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$10;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v0

    if-nez v0, :cond_2a

    const-string v0, "-1"

    goto :goto_38

    :cond_2a
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$10;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->code()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_38
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " err="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 327
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$10;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v0

    if-nez v0, :cond_4d

    const-string v0, ""

    goto :goto_57

    :cond_4d
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$10;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->err()Ljava/lang/String;

    move-result-object v0

    :goto_57
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 325
    # invokes: Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$500(Ljava/lang/String;)V

    .line 328
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$10;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v0, 0x1

    # invokes: Lcom/novagrab/ui/PlayerActivity;->fail(ZII)V
    invoke-static {p1, v0, p2, p3}, Lcom/novagrab/ui/PlayerActivity;->access$600(Lcom/novagrab/ui/PlayerActivity;ZII)V

    .line 329
    return v0
.end method
