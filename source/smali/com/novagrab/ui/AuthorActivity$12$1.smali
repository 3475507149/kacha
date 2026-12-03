.class Lcom/novagrab/ui/AuthorActivity$12$1;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/AuthorActivity$12;

.field final synthetic val$first:Lcom/novagrab/core/SpaceApi$R;

.field final synthetic val$fr:Lcom/novagrab/core/SpaceApi$R;

.field final synthetic val$fs:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity$12;Ljava/util/List;Lcom/novagrab/core/SpaceApi$R;Lcom/novagrab/core/SpaceApi$R;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 347
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fs:Ljava/util/List;

    iput-object p3, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fr:Lcom/novagrab/core/SpaceApi$R;

    iput-object p4, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$first:Lcom/novagrab/core/SpaceApi$R;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 349
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2100(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "fav"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fs:Ljava/util/List;

    invoke-static {v0, v2}, Lcom/novagrab/ui/AuthorActivity;->access$3102(Lcom/novagrab/ui/AuthorActivity;Ljava/util/List;)Ljava/util/List;

    .line 351
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2200(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fr:Lcom/novagrab/core/SpaceApi$R;

    iget-object v2, v2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2300(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fr:Lcom/novagrab/core/SpaceApi$R;

    invoke-virtual {v2}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2400(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fr:Lcom/novagrab/core/SpaceApi$R;

    iget-object v2, v2, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$3200(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fr:Lcom/novagrab/core/SpaceApi$R;

    iget-object v2, v2, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fr:Lcom/novagrab/core/SpaceApi$R;

    iget-object v2, v2, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    :goto_0
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u6536\u85cf\u5939\u5217\u8868 "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fr:Lcom/novagrab/core/SpaceApi$R;

    invoke-virtual {v4}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u2192 \u5171 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fs:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u4e2a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v3, v2}, Lcom/novagrab/ui/AuthorActivity;->access$2500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 357
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fr:Lcom/novagrab/core/SpaceApi$R;

    iget-object v0, v0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v1, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2200(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    sget-object v1, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1

    .line 359
    :cond_1
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fs:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/novagrab/core/SpaceApi$Folder;

    iget-wide v4, v2, Lcom/novagrab/core/SpaceApi$Folder;->id:J

    invoke-static {v0, v4, v5}, Lcom/novagrab/ui/AuthorActivity;->access$3302(Lcom/novagrab/ui/AuthorActivity;J)J

    .line 360
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$fs:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/novagrab/core/SpaceApi$Folder;

    iget-object v1, v1, Lcom/novagrab/core/SpaceApi$Folder;->title:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/novagrab/ui/AuthorActivity;->access$3402(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 361
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5f53\u524d\u663e\u793a\u300c"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v2, v2, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v2}, Lcom/novagrab/ui/AuthorActivity;->access$3400(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u300d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lcom/novagrab/ui/AuthorActivity;->access$2500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$first:Lcom/novagrab/core/SpaceApi$R;

    if-eqz v0, :cond_3

    .line 363
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2200(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$first:Lcom/novagrab/core/SpaceApi$R;

    iget-object v1, v1, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2300(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$first:Lcom/novagrab/core/SpaceApi$R;

    invoke-virtual {v1}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2400(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$first:Lcom/novagrab/core/SpaceApi$R;

    iget-object v1, v1, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 367
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v1, v1, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/ui/AuthorActivity;->access$2600(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$first:Lcom/novagrab/core/SpaceApi$R;

    iget-object v1, v1, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v2, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$first:Lcom/novagrab/core/SpaceApi$R;

    iget-object v1, v1, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/novagrab/core/PageMerge;->append(Ljava/util/List;Ljava/util/List;)I

    .line 369
    :cond_2
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2900(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$first:Lcom/novagrab/core/SpaceApi$R;

    iget-boolean v1, v1, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2700(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 371
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5939\u5185 pn=1 \u2192 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$first:Lcom/novagrab/core/SpaceApi$R;

    iget-object v2, v2, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2192 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->val$first:Lcom/novagrab/core/SpaceApi$R;

    invoke-virtual {v2}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v3, v1}, Lcom/novagrab/ui/AuthorActivity;->access$2500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 374
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$3000(Lcom/novagrab/ui/AuthorActivity;)V

    .line 375
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$800(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$12$1;->this$1:Lcom/novagrab/ui/AuthorActivity$12;

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p0}, Lcom/novagrab/ui/AuthorActivity;->access$2000(Lcom/novagrab/ui/AuthorActivity;)V

    :cond_4
    return-void
.end method
