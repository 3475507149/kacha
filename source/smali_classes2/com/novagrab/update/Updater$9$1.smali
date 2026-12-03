.class Lcom/novagrab/update/Updater$9$1;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/update/Updater$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/update/Updater$9;

.field final synthetic val$ee:Ljava/lang/String;

.field final synthetic val$ff:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/novagrab/update/Updater$9;Ljava/io/File;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 530
    iput-object p1, p0, Lcom/novagrab/update/Updater$9$1;->this$0:Lcom/novagrab/update/Updater$9;

    iput-object p2, p0, Lcom/novagrab/update/Updater$9$1;->val$ff:Ljava/io/File;

    iput-object p3, p0, Lcom/novagrab/update/Updater$9$1;->val$ee:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x0

    .line 532
    invoke-static {v0}, Lcom/novagrab/update/Updater;->access$1002(Z)Z

    .line 534
    :try_start_0
    iget-object v0, p0, Lcom/novagrab/update/Updater$9$1;->this$0:Lcom/novagrab/update/Updater$9;

    iget-object v0, v0, Lcom/novagrab/update/Updater$9;->val$dlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 537
    :catchall_0
    iget-object v0, p0, Lcom/novagrab/update/Updater$9$1;->val$ff:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 538
    iget-object v0, p0, Lcom/novagrab/update/Updater$9$1;->this$0:Lcom/novagrab/update/Updater$9;

    iget-object v0, v0, Lcom/novagrab/update/Updater$9;->val$act:Landroid/app/Activity;

    iget-object p0, p0, Lcom/novagrab/update/Updater$9$1;->val$ff:Ljava/io/File;

    invoke-static {v0, p0}, Lcom/novagrab/update/Updater;->access$1100(Landroid/app/Activity;Ljava/io/File;)V

    goto :goto_0

    .line 539
    :cond_0
    invoke-static {}, Lcom/novagrab/update/Updater;->access$800()Z

    move-result v0

    if-nez v0, :cond_1

    .line 540
    iget-object v0, p0, Lcom/novagrab/update/Updater$9$1;->this$0:Lcom/novagrab/update/Updater$9;

    iget-object v0, v0, Lcom/novagrab/update/Updater$9;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "download failed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/update/Updater$9$1;->val$ee:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/novagrab/update/Updater;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 541
    iget-object v0, p0, Lcom/novagrab/update/Updater$9$1;->this$0:Lcom/novagrab/update/Updater$9;

    iget-object v0, v0, Lcom/novagrab/update/Updater$9;->val$act:Landroid/app/Activity;

    iget-object p0, p0, Lcom/novagrab/update/Updater$9$1;->val$ee:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\u4e0b\u8f7d\u5931\u8d25"

    invoke-static {v0, v1, p0}, Lcom/novagrab/update/Updater;->access$1200(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
