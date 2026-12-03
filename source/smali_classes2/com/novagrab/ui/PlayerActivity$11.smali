.class Lcom/novagrab/ui/PlayerActivity$11;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnInfoListener;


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

    .line 272
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$11;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInfo(Landroid/media/MediaPlayer;II)Z
    .registers 4

    .line 274
    const/4 p1, 0x3

    if-ne p2, p1, :cond_e

    .line 275
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$11;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 p2, 0x1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->firstFrame:Z
    invoke-static {p1, p2}, Lcom/novagrab/ui/PlayerActivity;->access$1602(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 276
    const-string p1, "\u9996\u5e27\u5df2\u51fa (fallback)"

    # invokes: Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$500(Ljava/lang/String;)V

    .line 278
    :cond_e
    const/4 p1, 0x0

    return p1
.end method
