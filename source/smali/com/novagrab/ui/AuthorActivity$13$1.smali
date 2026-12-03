.class Lcom/novagrab/ui/AuthorActivity$13$1;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/AuthorActivity$13;

.field final synthetic val$r:Lcom/novagrab/core/SpaceApi$R;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity$13;Lcom/novagrab/core/SpaceApi$R;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 387
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 389
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2100(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "fav"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 390
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2200(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v3, v3, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 391
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2300(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    invoke-virtual {v3}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2400(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v3, v3, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u6536\u85cf pn="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget v4, v4, Lcom/novagrab/ui/AuthorActivity$13;->val$pn:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u2192 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v5, v5, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    invoke-virtual {v4}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/novagrab/ui/AuthorActivity;->access$2500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v0, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v3, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-ne v0, v3, :cond_2

    .line 395
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-boolean v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->val$replace:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2600(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2600(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1

    .line 397
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v1, v1, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/ui/AuthorActivity;->access$2600(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 398
    :cond_1
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v1, v1, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/novagrab/core/PageMerge;->append(Ljava/util/List;Ljava/util/List;)I

    .line 399
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2700(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget v1, v1, Lcom/novagrab/ui/AuthorActivity$13;->val$pn:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 400
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2900(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-boolean v1, v1, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 402
    :cond_2
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2900(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 404
    :goto_0
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$3000(Lcom/novagrab/ui/AuthorActivity;)V

    .line 405
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$800(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$13$1;->this$1:Lcom/novagrab/ui/AuthorActivity$13;

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$13;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p0}, Lcom/novagrab/ui/AuthorActivity;->access$2000(Lcom/novagrab/ui/AuthorActivity;)V

    :cond_3
    return-void
.end method
