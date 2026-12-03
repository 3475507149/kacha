.class Lcom/novagrab/update/Updater$3;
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
.method constructor <init>(Landroid/app/Dialog;Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 363
    iput-object p1, p0, Lcom/novagrab/update/Updater$3;->val$d:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/novagrab/update/Updater$3;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/novagrab/update/Updater$3;->val$r:Lcom/novagrab/update/Updater$Remote;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 365
    iget-object p1, p0, Lcom/novagrab/update/Updater$3;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 366
    iget-object p1, p0, Lcom/novagrab/update/Updater$3;->val$act:Landroid/app/Activity;

    iget-object p0, p0, Lcom/novagrab/update/Updater$3;->val$r:Lcom/novagrab/update/Updater$Remote;

    invoke-static {p1, p0}, Lcom/novagrab/update/Updater;->access$500(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V

    return-void
.end method
