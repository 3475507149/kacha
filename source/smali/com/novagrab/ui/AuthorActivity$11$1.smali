.class Lcom/novagrab/ui/AuthorActivity$11$1;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/AuthorActivity$11;

.field final synthetic val$r:Lcom/novagrab/core/SpaceApi$R;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity$11;Lcom/novagrab/core/SpaceApi$R;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 313
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 314
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v1, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v2, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    if-ne v1, v2, :cond_0

    iget-object v1, v0, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    iput-object v1, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    .line 315
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2100(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "archive"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2200(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v4, v4, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2300(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    invoke-virtual {v4}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2400(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v4, v4, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u6295\u7a3f pn="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget v5, v5, Lcom/novagrab/ui/AuthorActivity$11;->val$pn:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u2192 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v6, v6, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    invoke-virtual {v5}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v3, v4}, Lcom/novagrab/ui/AuthorActivity;->access$2500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v0, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v4, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-ne v0, v4, :cond_5

    .line 321
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2600(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1

    .line 322
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v2, v2, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v2}, Lcom/novagrab/ui/AuthorActivity;->access$2600(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    :cond_1
    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-object v2, v2, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-static {v0, v2}, Lcom/novagrab/core/PageMerge;->append(Ljava/util/List;Ljava/util/List;)I

    move-result v2

    .line 324
    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v4, v4, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v4}, Lcom/novagrab/ui/AuthorActivity;->access$2700(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v4

    iget-object v5, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget v5, v5, Lcom/novagrab/ui/AuthorActivity$11;->val$pn:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget v4, v4, Lcom/novagrab/core/SpaceApi$R;->total:I

    if-ltz v4, :cond_2

    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v4, v4, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v4}, Lcom/novagrab/ui/AuthorActivity;->access$2800(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v4

    iget-object v5, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget v5, v5, Lcom/novagrab/core/SpaceApi$R;->total:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    :cond_2
    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-boolean v4, v4, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    const/4 v5, 0x1

    if-eqz v4, :cond_3

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget v2, v2, Lcom/novagrab/core/SpaceApi$R;->total:I

    if-ltz v2, :cond_4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget v2, v2, Lcom/novagrab/core/SpaceApi$R;->total:I

    if-lt v0, v2, :cond_4

    :cond_3
    move v1, v5

    .line 327
    :cond_4
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2900(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    xor-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 329
    :cond_5
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2900(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 330
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2600(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2600(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    :cond_6
    :goto_0
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$3000(Lcom/novagrab/ui/AuthorActivity;)V

    .line 333
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$800(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$11$1;->this$1:Lcom/novagrab/ui/AuthorActivity$11;

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$11;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p0}, Lcom/novagrab/ui/AuthorActivity;->access$2000(Lcom/novagrab/ui/AuthorActivity;)V

    :cond_7
    return-void
.end method
