.class Lcom/novagrab/ui/DetailActivity$1;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->bind()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$1;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 132
    iget-object p1, p0, Lcom/novagrab/ui/DetailActivity$1;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p1}, Lcom/novagrab/ui/DetailActivity;->access$000(Lcom/novagrab/ui/DetailActivity;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/novagrab/ui/DetailActivity;->access$002(Lcom/novagrab/ui/DetailActivity;Z)Z

    .line 133
    iget-object p1, p0, Lcom/novagrab/ui/DetailActivity$1;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p1}, Lcom/novagrab/ui/DetailActivity;->access$100(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$1;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$000(Lcom/novagrab/ui/DetailActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x28

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 134
    iget-object p1, p0, Lcom/novagrab/ui/DetailActivity$1;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p1}, Lcom/novagrab/ui/DetailActivity;->access$200(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$1;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p0}, Lcom/novagrab/ui/DetailActivity;->access$000(Lcom/novagrab/ui/DetailActivity;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "\u6536\u8d77"

    goto :goto_1

    :cond_1
    const-string p0, "\u5c55\u5f00\u5168\u90e8"

    :goto_1
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
