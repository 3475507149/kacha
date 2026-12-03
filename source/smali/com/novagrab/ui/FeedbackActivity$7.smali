.class Lcom/novagrab/ui/FeedbackActivity$7;
.super Ljava/lang/Object;
.source "FeedbackActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/FeedbackActivity;->onSend()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/FeedbackActivity;

.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$num:Ljava/lang/String;

.field final synthetic val$subject:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/FeedbackActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 161
    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity$7;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    iput-object p2, p0, Lcom/novagrab/ui/FeedbackActivity$7;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/novagrab/ui/FeedbackActivity$7;->val$subject:Ljava/lang/String;

    iput-object p4, p0, Lcom/novagrab/ui/FeedbackActivity$7;->val$body:Ljava/lang/String;

    iput-object p5, p0, Lcom/novagrab/ui/FeedbackActivity$7;->val$num:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 163
    const-string v0, "smtp.qq.com"

    const/16 v1, 0x1d1

    const-string v2, "3475507149@qq.com"

    iget-object v3, p0, Lcom/novagrab/ui/FeedbackActivity$7;->val$key:Ljava/lang/String;

    const-string v4, "Kacha \u53cd\u9988"

    const-string v5, "3475507149@qq.com"

    const-string v6, "3475507149@qq.com"

    iget-object v7, p0, Lcom/novagrab/ui/FeedbackActivity$7;->val$subject:Ljava/lang/String;

    iget-object v8, p0, Lcom/novagrab/ui/FeedbackActivity$7;->val$body:Ljava/lang/String;

    invoke-static/range {v0 .. v8}, Lcom/novagrab/net/Mail;->send(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/net/Mail$Out;

    move-result-object v0

    .line 164
    iget-boolean v1, v0, Lcom/novagrab/net/Mail$Out;->ok:Z

    if-eqz v1, :cond_0

    const-string v1, "fb ok"

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fb fail "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/novagrab/net/Mail$Out;->msg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-static {v1}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    .line 165
    iget-object v1, p0, Lcom/novagrab/ui/FeedbackActivity$7;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    new-instance v2, Lcom/novagrab/ui/FeedbackActivity$7$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/FeedbackActivity$7$1;-><init>(Lcom/novagrab/ui/FeedbackActivity$7;Lcom/novagrab/net/Mail$Out;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/ui/FeedbackActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 179
    return-void
.end method
