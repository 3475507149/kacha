.class Lcom/novagrab/ui/DetailActivity$19$1;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity$19;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/DetailActivity$19;

.field final synthetic val$p:Lcom/novagrab/core/AudioProbe;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$19;Lcom/novagrab/core/AudioProbe;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 524
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$19$1;->this$1:Lcom/novagrab/ui/DetailActivity$19;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$19$1;->val$p:Lcom/novagrab/core/AudioProbe;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 526
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$19$1;->this$1:Lcom/novagrab/ui/DetailActivity$19;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$19;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$2500(Lcom/novagrab/ui/DetailActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$19$1;->this$1:Lcom/novagrab/ui/DetailActivity$19;

    iget-object v1, v1, Lcom/novagrab/ui/DetailActivity$19;->val$q:Lcom/novagrab/core/Quality;

    invoke-virtual {v1}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$19$1;->val$p:Lcom/novagrab/core/AudioProbe;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$19$1;->this$1:Lcom/novagrab/ui/DetailActivity$19;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$19;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$2600(Lcom/novagrab/ui/DetailActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$19$1;->this$1:Lcom/novagrab/ui/DetailActivity$19;

    iget-object v1, v1, Lcom/novagrab/ui/DetailActivity$19;->val$q:Lcom/novagrab/core/Quality;

    invoke-virtual {v1}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 528
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$19$1;->this$1:Lcom/novagrab/ui/DetailActivity$19;

    iget-object v1, v1, Lcom/novagrab/ui/DetailActivity$19;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v1}, Lcom/novagrab/ui/DetailActivity;->access$2700(Lcom/novagrab/ui/DetailActivity;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$19$1;->this$1:Lcom/novagrab/ui/DetailActivity$19;

    iget-object v2, v2, Lcom/novagrab/ui/DetailActivity$19;->val$q:Lcom/novagrab/core/Quality;

    invoke-virtual {v2}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 529
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$19$1;->this$1:Lcom/novagrab/ui/DetailActivity$19;

    iget-object v2, v2, Lcom/novagrab/ui/DetailActivity$19;->val$q:Lcom/novagrab/core/Quality;

    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity$19$1;->val$p:Lcom/novagrab/core/AudioProbe;

    invoke-virtual {v2, v3}, Lcom/novagrab/core/Quality;->audioTitle(Lcom/novagrab/core/AudioProbe;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    if-eqz v1, :cond_1

    .line 530
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$19$1;->this$1:Lcom/novagrab/ui/DetailActivity$19;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$19;->val$q:Lcom/novagrab/core/Quality;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$19$1;->val$p:Lcom/novagrab/core/AudioProbe;

    invoke-virtual {v0, p0}, Lcom/novagrab/core/Quality;->audioSubtitle(Lcom/novagrab/core/AudioProbe;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method
