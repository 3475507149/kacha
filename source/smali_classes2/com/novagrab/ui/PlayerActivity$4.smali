.class Lcom/novagrab/ui/PlayerActivity$4;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 141
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$4;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 143
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$4;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->fallback:Z
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$100(Lcom/novagrab/ui/PlayerActivity;)Z

    move-result p1

    if-nez p1, :cond_32

    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$4;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$900(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/MediaController;

    move-result-object p1

    if-nez p1, :cond_11

    goto :goto_32

    .line 146
    :cond_11
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$4;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$900(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/MediaController;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/MediaController;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_27

    .line 147
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$4;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$900(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/MediaController;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/MediaController;->hide()V

    goto :goto_31

    .line 149
    :cond_27
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity$4;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;
    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->access$900(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/MediaController;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/MediaController;->show(I)V

    .line 151
    :goto_31
    return-void

    .line 144
    :cond_32
    :goto_32
    return-void
.end method
