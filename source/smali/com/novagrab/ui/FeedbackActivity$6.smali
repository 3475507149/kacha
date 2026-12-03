.class Lcom/novagrab/ui/FeedbackActivity$6;
.super Ljava/lang/Object;
.source "FeedbackActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/FeedbackActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/FeedbackActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/FeedbackActivity;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity$6;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 106
    iget-object p1, p0, Lcom/novagrab/ui/FeedbackActivity$6;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    invoke-static {p1}, Lcom/novagrab/ui/FeedbackActivity;->access$400(Lcom/novagrab/ui/FeedbackActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x2

    if-ge p1, v0, :cond_0

    iget-object p1, p0, Lcom/novagrab/ui/FeedbackActivity$6;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    const-string v0, "\u5148\u5199\u70b9\u5185\u5bb9"

    const-string v1, "\u7a7a\u6d88\u606f\u53d1\u51fa\u53bb\u6ca1\u6709\u610f\u4e49\uff0c\u5199\u4e0a\u4f60\u60f3\u52a0\u7684\u529f\u80fd\u6216\u9047\u5230\u7684\u95ee\u9898\u3002"

    invoke-static {p1, v0, v1}, Lcom/novagrab/ui/FeedbackActivity;->access$500(Lcom/novagrab/ui/FeedbackActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 107
    :cond_0
    iget-object p1, p0, Lcom/novagrab/ui/FeedbackActivity$6;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    invoke-static {p1}, Lcom/novagrab/ui/FeedbackActivity;->access$600(Lcom/novagrab/ui/FeedbackActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/novagrab/ui/FeedbackActivity;->access$700(Lcom/novagrab/ui/FeedbackActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/novagrab/ui/FeedbackActivity;->access$800(Lcom/novagrab/ui/FeedbackActivity;Ljava/lang/String;)V

    .line 108
    return-void
.end method
