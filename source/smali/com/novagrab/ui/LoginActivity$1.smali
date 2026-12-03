.class Lcom/novagrab/ui/LoginActivity$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/ui/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/LoginActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/LoginActivity;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/novagrab/ui/LoginActivity$1;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 47
    iget-object v0, p0, Lcom/novagrab/ui/LoginActivity$1;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-static {v0}, Lcom/novagrab/ui/LoginActivity;->access$000(Lcom/novagrab/ui/LoginActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/LoginActivity$1;->this$0:Lcom/novagrab/ui/LoginActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/novagrab/ui/LoginActivity;->access$100(Lcom/novagrab/ui/LoginActivity;Z)V

    .line 49
    iget-object v0, p0, Lcom/novagrab/ui/LoginActivity$1;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-static {v0}, Lcom/novagrab/ui/LoginActivity;->access$000(Lcom/novagrab/ui/LoginActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/novagrab/ui/LoginActivity$1;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-static {v0}, Lcom/novagrab/ui/LoginActivity;->access$200(Lcom/novagrab/ui/LoginActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2bc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method
