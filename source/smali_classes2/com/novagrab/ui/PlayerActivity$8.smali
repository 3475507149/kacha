.class Lcom/novagrab/ui/PlayerActivity$8;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnInfoListener;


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

    .line 307
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$8;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInfo(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 309
    const/4 p1, 0x3

    if-ne p2, p1, :cond_34

    .line 310
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$8;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 p2, 0x1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->firstFrame:Z
    invoke-static {p1, p2}, Lcom/novagrab/ui/PlayerActivity;->access$2002(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 311
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u9996\u5e27\u5df2\u51fa (md) got="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/novagrab/ui/PlayerActivity$8;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {p2}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object p2

    if-nez p2, :cond_1f

    const-wide/16 p2, 0x0

    goto :goto_29

    :cond_1f
    iget-object p2, p0, Lcom/novagrab/ui/PlayerActivity$8;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {p2}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object p2

    invoke-virtual {p2}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide p2

    :goto_29
    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$500(Ljava/lang/String;)V

    .line 313
    :cond_34
    const/4 p1, 0x0

    return p1
.end method
