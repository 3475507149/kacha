.class Lcom/novagrab/ui/FeedbackActivity$7$1;
.super Ljava/lang/Object;
.source "FeedbackActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/FeedbackActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/FeedbackActivity$7;

.field final synthetic val$out:Lcom/novagrab/net/Mail$Out;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/FeedbackActivity$7;Lcom/novagrab/net/Mail$Out;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 165
    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->this$1:Lcom/novagrab/ui/FeedbackActivity$7;

    iput-object p2, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->val$out:Lcom/novagrab/net/Mail$Out;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 167
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->this$1:Lcom/novagrab/ui/FeedbackActivity$7;

    iget-object v0, v0, Lcom/novagrab/ui/FeedbackActivity$7;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/novagrab/ui/FeedbackActivity;->access$902(Lcom/novagrab/ui/FeedbackActivity;Z)Z

    .line 168
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->this$1:Lcom/novagrab/ui/FeedbackActivity$7;

    iget-object v0, v0, Lcom/novagrab/ui/FeedbackActivity$7;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    invoke-static {v0}, Lcom/novagrab/ui/FeedbackActivity;->access$1000(Lcom/novagrab/ui/FeedbackActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 169
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->this$1:Lcom/novagrab/ui/FeedbackActivity$7;

    iget-object v0, v0, Lcom/novagrab/ui/FeedbackActivity$7;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    invoke-static {v0}, Lcom/novagrab/ui/FeedbackActivity;->access$1000(Lcom/novagrab/ui/FeedbackActivity;)Landroid/widget/Button;

    move-result-object v0

    const-string v1, "\u53d1\u9001\u53cd\u9988"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 170
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->val$out:Lcom/novagrab/net/Mail$Out;

    iget-boolean v0, v0, Lcom/novagrab/net/Mail$Out;->ok:Z

    if-eqz v0, :cond_0

    .line 171
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->this$1:Lcom/novagrab/ui/FeedbackActivity$7;

    iget-object v0, v0, Lcom/novagrab/ui/FeedbackActivity$7;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u53cd\u9988\u7f16\u53f7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->this$1:Lcom/novagrab/ui/FeedbackActivity$7;

    iget-object v2, v2, Lcom/novagrab/ui/FeedbackActivity$7;->val$num:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u3002\u5237\u65b0\u4e00\u4e0b QQ \u90ae\u7bb1\u5c31\u80fd\u770b\u5230\uff1b\u6ca1\u5728\u6536\u4ef6\u7bb1\u5c31\u7ffb\u4e00\u4e0b\u5783\u573e\u90ae\u4ef6\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u5df2\u5bc4\u51fa"

    invoke-static {v0, v2, v1}, Lcom/novagrab/ui/FeedbackActivity;->access$500(Lcom/novagrab/ui/FeedbackActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->this$1:Lcom/novagrab/ui/FeedbackActivity$7;

    iget-object v0, v0, Lcom/novagrab/ui/FeedbackActivity$7;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    invoke-static {v0}, Lcom/novagrab/ui/FeedbackActivity;->access$400(Lcom/novagrab/ui/FeedbackActivity;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 174
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->this$1:Lcom/novagrab/ui/FeedbackActivity$7;

    iget-object v0, v0, Lcom/novagrab/ui/FeedbackActivity$7;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6ca1\u53d1\u51fa\u53bb\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/ui/FeedbackActivity$7$1;->val$out:Lcom/novagrab/net/Mail$Out;

    iget-object v2, v2, Lcom/novagrab/net/Mail$Out;->msg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u591a\u534a\u662f\u6388\u6743\u7801\u4e0d\u5bf9\u6216\u7f51\u7edc\u4e0d\u901a\u3002\u53ef\u4ee5\u5148\u53bb\u300c\u53d1\u9001\u8bbe\u7f6e\u300d\u91cd\u65b0\u586b\u6388\u6743\u7801\uff0c\u6216\u8005\u70b9\u300c\u7528\u7cfb\u7edf\u90ae\u4ef6\u53d1\u9001\u300d\u4ea4\u7ed9\u90ae\u4ef6 App\u3002"

    invoke-static {v0, v1, v2}, Lcom/novagrab/ui/FeedbackActivity;->access$500(Lcom/novagrab/ui/FeedbackActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    :goto_0
    return-void
.end method
