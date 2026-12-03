.class Lcom/novagrab/update/Updater$1$1;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/update/Updater$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/update/Updater$1;

.field final synthetic val$rr:Lcom/novagrab/update/Updater$Remote;


# direct methods
.method constructor <init>(Lcom/novagrab/update/Updater$1;Lcom/novagrab/update/Updater$Remote;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 83
    iput-object p1, p0, Lcom/novagrab/update/Updater$1$1;->this$0:Lcom/novagrab/update/Updater$1;

    iput-object p2, p0, Lcom/novagrab/update/Updater$1$1;->val$rr:Lcom/novagrab/update/Updater$Remote;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "prompt "

    const/4 v1, 0x0

    .line 85
    invoke-static {v1}, Lcom/novagrab/update/Updater;->access$102(Z)Z

    .line 87
    :try_start_0
    iget-object v2, p0, Lcom/novagrab/update/Updater$1$1;->val$rr:Lcom/novagrab/update/Updater$Remote;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/novagrab/update/Updater$1$1;->this$0:Lcom/novagrab/update/Updater$1;

    iget-object v2, v2, Lcom/novagrab/update/Updater$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 88
    :cond_0
    iget-object v2, p0, Lcom/novagrab/update/Updater$1$1;->this$0:Lcom/novagrab/update/Updater$1;

    iget-object v2, v2, Lcom/novagrab/update/Updater$1;->val$act:Landroid/app/Activity;

    invoke-static {v2}, Lcom/novagrab/update/Updater;->access$200(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    .line 89
    iget-object v3, p0, Lcom/novagrab/update/Updater$1$1;->val$rr:Lcom/novagrab/update/Updater$Remote;

    iget-object v3, v3, Lcom/novagrab/update/Updater$Remote;->version:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/novagrab/update/Updater;->cmp(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-gtz v3, :cond_1

    return-void

    .line 90
    :cond_1
    iget-object v3, p0, Lcom/novagrab/update/Updater$1$1;->this$0:Lcom/novagrab/update/Updater$1;

    iget-object v3, v3, Lcom/novagrab/update/Updater$1;->val$act:Landroid/app/Activity;

    const-string v4, "kacha_update"

    .line 91
    invoke-virtual {v3, v4, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 92
    iget-object v3, p0, Lcom/novagrab/update/Updater$1$1;->val$rr:Lcom/novagrab/update/Updater$Remote;

    iget-object v3, v3, Lcom/novagrab/update/Updater$Remote;->version:Ljava/lang/String;

    const-string v4, "skip"

    const-string v5, ""

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 93
    :cond_2
    iget-object v1, p0, Lcom/novagrab/update/Updater$1$1;->this$0:Lcom/novagrab/update/Updater$1;

    iget-object v1, v1, Lcom/novagrab/update/Updater$1;->val$act:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/novagrab/update/Updater$1$1;->val$rr:Lcom/novagrab/update/Updater$Remote;

    iget-object v0, v0, Lcom/novagrab/update/Updater$Remote;->version:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/novagrab/update/Updater;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 94
    iget-object v0, p0, Lcom/novagrab/update/Updater$1$1;->this$0:Lcom/novagrab/update/Updater$1;

    iget-object v0, v0, Lcom/novagrab/update/Updater$1;->val$act:Landroid/app/Activity;

    iget-object p0, p0, Lcom/novagrab/update/Updater$1$1;->val$rr:Lcom/novagrab/update/Updater$Remote;

    invoke-static {v0, p0, v2}, Lcom/novagrab/update/Updater;->access$400(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    const-string v0, "KachaUpdater"

    const-string v1, "check ui"

    .line 96
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1
    return-void
.end method
