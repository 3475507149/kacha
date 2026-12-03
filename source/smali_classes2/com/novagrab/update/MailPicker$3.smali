.class Lcom/novagrab/update/MailPicker$3;
.super Ljava/lang/Object;
.source "MailPicker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$subject:Ljava/lang/String;

.field final synthetic val$to:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lcom/novagrab/update/MailPicker$3;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/novagrab/update/MailPicker$3;->val$to:Ljava/lang/String;

    iput-object p3, p0, Lcom/novagrab/update/MailPicker$3;->val$subject:Ljava/lang/String;

    iput-object p4, p0, Lcom/novagrab/update/MailPicker$3;->val$body:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 137
    invoke-static {}, Lcom/novagrab/update/MailPicker;->access$000()[Landroid/app/Dialog;

    move-result-object p1

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 138
    iget-object p1, p0, Lcom/novagrab/update/MailPicker$3;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/novagrab/update/MailPicker$3;->val$to:Ljava/lang/String;

    iget-object v1, p0, Lcom/novagrab/update/MailPicker$3;->val$subject:Ljava/lang/String;

    iget-object p0, p0, Lcom/novagrab/update/MailPicker$3;->val$body:Ljava/lang/String;

    invoke-static {p1, v0, v1, p0}, Lcom/novagrab/update/MailPicker;->chooser(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
