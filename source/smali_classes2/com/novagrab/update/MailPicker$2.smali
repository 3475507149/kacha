.class Lcom/novagrab/update/MailPicker$2;
.super Ljava/lang/Object;
.source "MailPicker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/update/MailPicker;->pick(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/novagrab/update/MailPicker$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/novagrab/update/MailPicker$2;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 111
    invoke-static {}, Lcom/novagrab/update/MailPicker;->access$000()[Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 112
    iget-object v0, p0, Lcom/novagrab/update/MailPicker$2;->val$a:Landroid/app/Activity;

    iget-object p0, p0, Lcom/novagrab/update/MailPicker$2;->val$pkg:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/novagrab/update/MailPicker;->access$200(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
