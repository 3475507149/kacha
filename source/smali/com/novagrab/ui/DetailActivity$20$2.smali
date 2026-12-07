.class Lcom/novagrab/ui/DetailActivity$20$2;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity$20;->onDone(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/DetailActivity$20;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$note:Ljava/lang/String;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$20;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 645
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$20$2;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/novagrab/ui/DetailActivity$20$2;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcom/novagrab/ui/DetailActivity$20$2;->val$note:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    # 存到哪：用户选过别的目录就把文件复制过去（没有就什么都不做）
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$20$2;->val$uri:Landroid/net/Uri;

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$20$2;->val$name:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/kacha/dest/Saver;->onDone(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V

    .line 647
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$20$2;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lcom/novagrab/ui/DetailActivity;->access$2902(Lcom/novagrab/ui/DetailActivity;Landroid/net/Uri;)Landroid/net/Uri;

    .line 648
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3000(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 649
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3100(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 650
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3200(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5b8c\u6210\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$20$2;->val$name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 651
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3300(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$20$2;->val$note:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\u4f4d\u7f6e\uff1aDownload/Kacha/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$20$2;->val$name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 652
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3400(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 653
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3500(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;

    move-result-object v0

    const-string v1, "\u5173\u95ed"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 654
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$3500(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/DetailActivity$20$2$1;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$20$2$1;-><init>(Lcom/novagrab/ui/DetailActivity$20$2;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 657
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/kacha/dest/Saver;->donePrefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->val$name:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
