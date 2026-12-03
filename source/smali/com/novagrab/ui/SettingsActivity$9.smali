.class Lcom/novagrab/ui/SettingsActivity$9;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/SettingsActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 99
    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity$9;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 101
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity$9;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {p1}, Lcom/novagrab/ui/SettingsActivity;->access$1100(Lcom/novagrab/ui/SettingsActivity;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity$9;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {p0}, Lcom/novagrab/ui/SettingsActivity;->access$1200(Lcom/novagrab/ui/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p0

    const-string p1, "\u8f93\u5165\u6846\u5df2\u6e05\u7a7a\u3002\u8981\u6e05\u6389\u5df2\u7ecf\u4fdd\u5b58\u7684\u51ed\u8bc1\uff0c\u7528\u4e0a\u9762\u7684\u300c\u9000\u51fa\u767b\u5f55\u300d\u3002"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
