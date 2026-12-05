.class Lcom/novagrab/ui/DetailActivity$10$1;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/DetailActivity$10;

.field final synthetic val$r:Lcom/novagrab/core/GrabResult;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$10;Lcom/novagrab/core/GrabResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 186
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$10$1;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$10$1;->val$r:Lcom/novagrab/core/GrabResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 188
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$10$1;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$10$1;->val$r:Lcom/novagrab/core/GrabResult;

    invoke-static {v0, v1}, Lcom/novagrab/ui/DetailActivity;->access$1402(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/GrabResult;)Lcom/novagrab/core/GrabResult;

    .line 189
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$10$1;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$1500(Lcom/novagrab/ui/DetailActivity;)V

    :try_start_0
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$10$1;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5207\u5230 P"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$10$1;->val$r:Lcom/novagrab/core/GrabResult;

    iget-object v2, v2, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget v2, v2, Lcom/novagrab/core/VideoInfo;->pageIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x2f  # '/'

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$10$1;->val$r:Lcom/novagrab/core/GrabResult;

    iget-object v2, v2, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget v2, v2, Lcom/novagrab/core/VideoInfo;->pageCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method
