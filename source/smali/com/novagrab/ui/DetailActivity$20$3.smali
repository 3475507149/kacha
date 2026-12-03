.class Lcom/novagrab/ui/DetailActivity$20$3;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity$20;->onError(Lcom/novagrab/core/GrabException;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/DetailActivity$20;

.field final synthetic val$e:Lcom/novagrab/core/GrabException;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$20;Lcom/novagrab/core/GrabException;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 663
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$20$3;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$20$3;->val$e:Lcom/novagrab/core/GrabException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 665
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$3;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3000(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 666
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$3;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3400(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 667
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$3;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3500(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;

    move-result-object v0

    const-string v1, "\u5173\u95ed"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 668
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$3;->val$e:Lcom/novagrab/core/GrabException;

    iget-object v0, v0, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->CANCELLED:Lcom/novagrab/core/ErrorKind;

    if-ne v0, v1, :cond_0

    .line 669
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$3;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3200(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u5df2\u53d6\u6d88"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 670
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$20$3;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p0}, Lcom/novagrab/ui/DetailActivity;->access$3300(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;

    move-result-object p0

    const-string v0, "\u4e34\u65f6\u6587\u4ef6\u5df2\u5220\u9664\u3002"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 672
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$3;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3200(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$20$3;->val$e:Lcom/novagrab/core/GrabException;

    iget-object v2, v2, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    iget-object v2, v2, Lcom/novagrab/core/ErrorKind;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 673
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$3;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3300(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$20$3;->val$e:Lcom/novagrab/core/GrabException;

    iget-object v2, v2, Lcom/novagrab/core/GrabException;->detail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, ""

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity$20$3;->val$e:Lcom/novagrab/core/GrabException;

    iget-object v3, v3, Lcom/novagrab/core/GrabException;->detail:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$20$3;->val$e:Lcom/novagrab/core/GrabException;

    iget-object p0, p0, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    iget-object p0, p0, Lcom/novagrab/core/ErrorKind;->hint:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method
