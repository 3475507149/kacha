.class Lcom/novagrab/update/Updater$9;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/update/Updater;->downloadAndInstall(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$b:Lcom/novagrab/update/Updater$Bars;

.field final synthetic val$dlg:Landroid/app/Dialog;

.field final synthetic val$r:Lcom/novagrab/update/Updater$Remote;

.field final synthetic val$ui:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Lcom/novagrab/update/Updater$Bars;Landroid/os/Handler;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 519
    iput-object p1, p0, Lcom/novagrab/update/Updater$9;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/novagrab/update/Updater$9;->val$r:Lcom/novagrab/update/Updater$Remote;

    iput-object p3, p0, Lcom/novagrab/update/Updater$9;->val$b:Lcom/novagrab/update/Updater$Bars;

    iput-object p4, p0, Lcom/novagrab/update/Updater$9;->val$ui:Landroid/os/Handler;

    iput-object p5, p0, Lcom/novagrab/update/Updater$9;->val$dlg:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    .line 524
    :try_start_0
    iget-object v1, p0, Lcom/novagrab/update/Updater$9;->val$act:Landroid/app/Activity;

    iget-object v2, p0, Lcom/novagrab/update/Updater$9;->val$r:Lcom/novagrab/update/Updater$Remote;

    iget-object v3, p0, Lcom/novagrab/update/Updater$9;->val$b:Lcom/novagrab/update/Updater$Bars;

    iget-object v4, p0, Lcom/novagrab/update/Updater$9;->val$ui:Landroid/os/Handler;

    invoke-static {v1, v2, v3, v4}, Lcom/novagrab/update/Updater;->access$900(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Lcom/novagrab/update/Updater$Bars;Landroid/os/Handler;)Ljava/io/File;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 526
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 530
    :goto_0
    iget-object v2, p0, Lcom/novagrab/update/Updater$9;->val$ui:Landroid/os/Handler;

    new-instance v3, Lcom/novagrab/update/Updater$9$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/novagrab/update/Updater$9$1;-><init>(Lcom/novagrab/update/Updater$9;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
