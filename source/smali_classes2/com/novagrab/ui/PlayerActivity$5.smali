.class Lcom/novagrab/ui/PlayerActivity$5;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PlayerActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 111
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$5;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    .line 118
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 3

    .line 113
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$5;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v0, 0x1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z
    invoke-static {p1, v0}, Lcom/novagrab/ui/PlayerActivity;->access$702(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 114
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$5;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->startPlayback()V
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$800(Lcom/novagrab/ui/PlayerActivity;)V

    .line 115
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 3

    .line 121
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$5;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v0, 0x0

    # setter for: Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z
    invoke-static {p1, v0}, Lcom/novagrab/ui/PlayerActivity;->access$702(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 122
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$5;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-virtual {p1}, Lcom/novagrab/ui/PlayerActivity;->pause()V

    .line 123
    return-void
.end method
