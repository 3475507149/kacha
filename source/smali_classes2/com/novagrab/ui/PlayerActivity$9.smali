.class Lcom/novagrab/ui/PlayerActivity$9;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

    .line 316
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$9;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .registers 2

    .line 318
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$9;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$900(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/MediaController;

    move-result-object p1

    if-eqz p1, :cond_11

    .line 319
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$9;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$900(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/MediaController;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/MediaController;->show()V

    .line 321
    :cond_11
    return-void
.end method
