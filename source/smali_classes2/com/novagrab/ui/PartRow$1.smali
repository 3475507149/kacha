.class Lcom/novagrab/ui/PartRow$1;
.super Ljava/lang/Object;
.source "PartRow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PartRow;->attach(Landroid/app/Activity;)V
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

    .line 105
    iput-object p1, p0, Lcom/novagrab/ui/PartRow$1;->val$act:Landroid/app/Activity;

    iput p2, p0, Lcom/novagrab/ui/PartRow$1;->val$page:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 108
    :try_start_0
    iget-object v0, p0, Lcom/novagrab/ui/PartRow$1;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b63\u5728\u5207\u5230 P"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/novagrab/ui/PartRow$1;->val$page:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 109
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 110
    iget-object v0, p0, Lcom/novagrab/ui/PartRow$1;->val$act:Landroid/app/Activity;

    instance-of v1, v0, Lcom/novagrab/ui/DetailActivity;

    if-nez v1, :cond_kacha

    return-void

    .line 111
    :cond_kacha
    check-cast v0, Lcom/novagrab/ui/DetailActivity;

    iget v1, p0, Lcom/novagrab/ui/PartRow$1;->val$page:I

    .line 112
    invoke-virtual {v0, v1}, Lcom/novagrab/ui/DetailActivity;->kachaPage(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    goto :goto_0

    .line 113
    :catchall_0
    move-exception v0

    .line 115
    :goto_0
    return-void
.end method
