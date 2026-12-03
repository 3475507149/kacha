.class Lcom/novagrab/update/Updater$1;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/update/Updater;->check(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$ui:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/os/Handler;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/novagrab/update/Updater$1;->val$ui:Landroid/os/Handler;

    iput-object p2, p0, Lcom/novagrab/update/Updater$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 81
    invoke-static {}, Lcom/novagrab/update/Updater;->access$000()Lcom/novagrab/update/Updater$Remote;

    move-result-object v0

    .line 83
    iget-object v1, p0, Lcom/novagrab/update/Updater$1;->val$ui:Landroid/os/Handler;

    new-instance v2, Lcom/novagrab/update/Updater$1$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/update/Updater$1$1;-><init>(Lcom/novagrab/update/Updater$1;Lcom/novagrab/update/Updater$Remote;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
