.class Lcom/novagrab/ui/PlayerActivity$11;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    .line 207
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$11;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 209
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$11;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->showError(II)V
    invoke-static {p1, p2, p3}, Lcom/novagrab/ui/PlayerActivity;->access$1100(Lcom/novagrab/ui/PlayerActivity;II)V

    .line 210
    const/4 p1, 0x1

    return p1
.end method
