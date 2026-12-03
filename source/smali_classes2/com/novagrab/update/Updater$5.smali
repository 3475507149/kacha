.class Lcom/novagrab/update/Updater$5;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/update/Updater;->dialog(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$r:Lcom/novagrab/update/Updater$Remote;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 375
    iput-object p1, p0, Lcom/novagrab/update/Updater$5;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/novagrab/update/Updater$5;->val$r:Lcom/novagrab/update/Updater$Remote;

    iput-object p3, p0, Lcom/novagrab/update/Updater$5;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 378
    :try_start_0
    iget-object p1, p0, Lcom/novagrab/update/Updater$5;->val$act:Landroid/app/Activity;

    const-string v0, "kacha_update"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 379
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "skip"

    iget-object v1, p0, Lcom/novagrab/update/Updater$5;->val$r:Lcom/novagrab/update/Updater$Remote;

    iget-object v1, v1, Lcom/novagrab/update/Updater$Remote;->version:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 p1, 0x0

    .line 382
    invoke-static {p1}, Lcom/novagrab/update/Updater;->access$602(Lcom/novagrab/update/Updater$Remote;)Lcom/novagrab/update/Updater$Remote;

    .line 383
    iget-object p0, p0, Lcom/novagrab/update/Updater$5;->val$d:Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
