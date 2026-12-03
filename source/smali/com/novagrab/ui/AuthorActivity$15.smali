.class Lcom/novagrab/ui/AuthorActivity$15;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->renderFavChips()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/AuthorActivity;

.field final synthetic val$f:Lcom/novagrab/core/SpaceApi$Folder;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity;Lcom/novagrab/core/SpaceApi$Folder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 504
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$15;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$15;->val$f:Lcom/novagrab/core/SpaceApi$Folder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 506
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$15;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$15;->val$f:Lcom/novagrab/core/SpaceApi$Folder;

    iget-wide v0, v0, Lcom/novagrab/core/SpaceApi$Folder;->id:J

    invoke-static {p1, v0, v1}, Lcom/novagrab/ui/AuthorActivity;->access$3302(Lcom/novagrab/ui/AuthorActivity;J)J

    .line 507
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$15;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$15;->val$f:Lcom/novagrab/core/SpaceApi$Folder;

    iget-object v0, v0, Lcom/novagrab/core/SpaceApi$Folder;->title:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/novagrab/ui/AuthorActivity;->access$3402(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 508
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$15;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p1}, Lcom/novagrab/ui/AuthorActivity;->access$2600(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "fav"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 509
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$15;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p1}, Lcom/novagrab/ui/AuthorActivity;->access$2700(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$15;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p1}, Lcom/novagrab/ui/AuthorActivity;->access$900(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$15;->this$0:Lcom/novagrab/ui/AuthorActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u5207\u5230\u300c"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$15;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v2}, Lcom/novagrab/ui/AuthorActivity;->access$3400(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u300d"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, v0}, Lcom/novagrab/ui/AuthorActivity;->access$2500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$15;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$15;->val$f:Lcom/novagrab/core/SpaceApi$Folder;

    iget-wide v0, p0, Lcom/novagrab/core/SpaceApi$Folder;->id:J

    const/4 p0, 0x1

    invoke-static {p1, v0, v1, p0, p0}, Lcom/novagrab/ui/AuthorActivity;->access$3600(Lcom/novagrab/ui/AuthorActivity;JIZ)V

    return-void
.end method
