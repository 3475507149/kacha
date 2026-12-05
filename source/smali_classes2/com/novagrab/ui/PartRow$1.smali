.class Lcom/novagrab/ui/PartRow$1;
.super Ljava/lang/Object;
.source "PartRow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PartRow;->attach0(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$page:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 164
    iput-object p1, p0, Lcom/novagrab/ui/PartRow$1;->val$act:Landroid/app/Activity;

    iput p2, p0, Lcom/novagrab/ui/PartRow$1;->val$page:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 167
    :try_start_0
    iget-object p1, p0, Lcom/novagrab/ui/PartRow$1;->val$act:Landroid/app/Activity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6b63\u5728\u5207\u5230 P"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/novagrab/ui/PartRow$1;->val$page:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 168
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 169
    iget-object p1, p0, Lcom/novagrab/ui/PartRow$1;->val$act:Landroid/app/Activity;

    instance-of v0, p1, Lcom/novagrab/ui/DetailActivity;

    if-eqz v0, :cond_2d

    .line 170
    check-cast p1, Lcom/novagrab/ui/DetailActivity;

    iget v0, p0, Lcom/novagrab/ui/PartRow$1;->val$page:I

    invoke-virtual {p1, v0}, Lcom/novagrab/ui/DetailActivity;->kachaPage(I)V

    goto :goto_36

    .line 172
    :cond_2d
    const-string v0, "\u9009\u96c6: \u9875\u9762\u7c7b\u578b\u4e0d\u8ba4\u8bc6"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 173
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_36
    .catchall {:try_start_0 .. :try_end_36} :catchall_37

    .line 177
    :goto_36
    goto :goto_54

    .line 175
    :catchall_37
    move-exception p1

    .line 176
    iget-object v0, p0, Lcom/novagrab/ui/PartRow$1;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9009\u96c6\u70b9\u51fb\u5931\u8d25 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    # invokes: Lcom/novagrab/ui/PartRow;->brief(Ljava/lang/Throwable;)Ljava/lang/String;
    invoke-static {p1}, Lcom/novagrab/ui/PartRow;->access$000(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/novagrab/ui/PartRow;->access$100(Landroid/app/Activity;Ljava/lang/String;)V

    .line 178
    :goto_54
    return-void
.end method
