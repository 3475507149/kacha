.class Lcom/novagrab/update/MailPicker$1;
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

.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$subject:Ljava/lang/String;

.field final synthetic val$to:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lcom/novagrab/update/MailPicker$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/novagrab/update/MailPicker$1;->val$pkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/novagrab/update/MailPicker$1;->val$to:Ljava/lang/String;

    iput-object p4, p0, Lcom/novagrab/update/MailPicker$1;->val$subject:Ljava/lang/String;

    iput-object p5, p0, Lcom/novagrab/update/MailPicker$1;->val$body:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 88
    invoke-static {}, Lcom/novagrab/update/MailPicker;->access$000()[Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 89
    iget-object v0, p0, Lcom/novagrab/update/MailPicker$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/novagrab/update/MailPicker$1;->val$pkg:Ljava/lang/String;

    iget-object v2, p0, Lcom/novagrab/update/MailPicker$1;->val$to:Ljava/lang/String;

    iget-object v3, p0, Lcom/novagrab/update/MailPicker$1;->val$subject:Ljava/lang/String;

    iget-object p0, p0, Lcom/novagrab/update/MailPicker$1;->val$body:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p0}, Lcom/novagrab/update/MailPicker;->access$100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
