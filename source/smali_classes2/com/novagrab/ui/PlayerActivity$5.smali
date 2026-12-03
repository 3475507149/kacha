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

    .line 154
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$5;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    .line 162
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 3

    .line 156
    const-string p1, "surfaceCreated"

    # invokes: Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$500(Ljava/lang/String;)V

    .line 157
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$5;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v0, 0x1

    # setter for: Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z
    invoke-static {p1, v0}, Lcom/novagrab/ui/PlayerActivity;->access$1002(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 158
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$5;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->startPlayback()V
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$1100(Lcom/novagrab/ui/PlayerActivity;)V

    .line 159
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 3

    .line 165
    const-string p1, "surfaceDestroyed"

    # invokes: Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$500(Ljava/lang/String;)V

    .line 166
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$5;->this$0:Lcom/novagrab/ui/PlayerActivity;

    const/4 v0, 0x0

    # setter for: Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z
    invoke-static {p1, v0}, Lcom/novagrab/ui/PlayerActivity;->access$1002(Lcom/novagrab/ui/PlayerActivity;Z)Z

    .line 167
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$5;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-virtual {p1}, Lcom/novagrab/ui/PlayerActivity;->pause()V

    .line 168
    return-void
.end method
