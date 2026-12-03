.class Lcom/novagrab/ui/AuthorActivity$5;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/AuthorActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$5;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 146
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$5;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p1}, Lcom/novagrab/ui/AuthorActivity;->access$600(Lcom/novagrab/ui/AuthorActivity;)Lcom/novagrab/core/MidCache;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$5;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$500(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/novagrab/core/MidCache;->clearBvid(Ljava/lang/String;)V

    .line 147
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$5;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p1}, Lcom/novagrab/ui/AuthorActivity;->access$700(Lcom/novagrab/ui/AuthorActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "\u5df2\u6e05\u9664\u672c\u89c6\u9891\u7684 UID \u7f13\u5b58\uff0c\u4e0b\u6b21\u8fdb\u6765\u91cd\u65b0\u8d70\u515c\u5e95\u94fe\u3002"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$5;->this$0:Lcom/novagrab/ui/AuthorActivity;

    const-string p1, "\u7f13\u5b58\u5df2\u6e05\u9664"

    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
