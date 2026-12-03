.class Lcom/novagrab/update/Updater$4;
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
.field final synthetic val$d:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 369
    iput-object p1, p0, Lcom/novagrab/update/Updater$4;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 371
    invoke-static {p1}, Lcom/novagrab/update/Updater;->access$602(Lcom/novagrab/update/Updater$Remote;)Lcom/novagrab/update/Updater$Remote;

    .line 372
    iget-object p0, p0, Lcom/novagrab/update/Updater$4;->val$d:Landroid/app/Dialog;

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
