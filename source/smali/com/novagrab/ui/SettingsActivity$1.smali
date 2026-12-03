.class Lcom/novagrab/ui/SettingsActivity$1;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/ui/SettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/SettingsActivity;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity$1;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 42
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity$1;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {v0}, Lcom/novagrab/ui/SettingsActivity;->access$000(Lcom/novagrab/ui/SettingsActivity;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 43
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity$1;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {v0}, Lcom/novagrab/ui/SettingsActivity;->access$110(Lcom/novagrab/ui/SettingsActivity;)I

    .line 44
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity$1;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {v0}, Lcom/novagrab/ui/SettingsActivity;->access$100(Lcom/novagrab/ui/SettingsActivity;)I

    move-result v0

    if-gtz v0, :cond_1

    .line 45
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity$1;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {p0}, Lcom/novagrab/ui/SettingsActivity;->access$200(Lcom/novagrab/ui/SettingsActivity;)V

    return-void

    .line 48
    :cond_1
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity$1;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {v0}, Lcom/novagrab/ui/SettingsActivity;->access$300(Lcom/novagrab/ui/SettingsActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u526a\u8d34\u677f\u91cc\u73b0\u5728\u662f\u5b8c\u6574 SESSDATA\uff0c\u522b\u5916\u4f20\u3002"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/SettingsActivity$1;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {v2}, Lcom/novagrab/ui/SettingsActivity;->access$100(Lcom/novagrab/ui/SettingsActivity;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u79d2\u540e\u81ea\u52a8\u6e05\u7a7a\uff0c\u4e5f\u53ef\u4ee5\u70b9\u4e0a\u9762\u7684\u300c\u6e05\u7a7a\u526a\u8d34\u677f\u300d\u7acb\u523b\u6e05\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity$1;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {v0}, Lcom/novagrab/ui/SettingsActivity;->access$400(Lcom/novagrab/ui/SettingsActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
