.class Lcom/novagrab/ui/AuthorActivity$17$1;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/AuthorActivity$17;

.field final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity$17;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 665
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$17$1;->this$1:Lcom/novagrab/ui/AuthorActivity$17;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$17$1;->val$token:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 667
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$17$1;->this$1:Lcom/novagrab/ui/AuthorActivity$17;

    iget-object v1, v1, Lcom/novagrab/ui/AuthorActivity$17;->this$0:Lcom/novagrab/ui/AuthorActivity;

    const-class v2, Lcom/novagrab/ui/DetailActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "token"

    .line 668
    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$17$1;->val$token:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 669
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$17$1;->this$1:Lcom/novagrab/ui/AuthorActivity$17;

    iget-object v1, v1, Lcom/novagrab/ui/AuthorActivity$17;->val$url:Ljava/lang/String;

    const-string v2, "input"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 670
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$17$1;->this$1:Lcom/novagrab/ui/AuthorActivity$17;

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$17;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-virtual {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
