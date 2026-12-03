.class Lcom/novagrab/ui/DetailActivity$21$1;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity$21;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/DetailActivity$21;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$21;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 755
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$21$1;->this$1:Lcom/novagrab/ui/DetailActivity$21;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$21$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 757
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$21$1;->this$1:Lcom/novagrab/ui/DetailActivity$21;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$21;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3700(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 758
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$21$1;->this$1:Lcom/novagrab/ui/DetailActivity$21;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$21;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$21$1;->val$msg:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
