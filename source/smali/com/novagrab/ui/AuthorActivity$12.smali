.class Lcom/novagrab/ui/AuthorActivity$12;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->loadFav()V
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

    .line 342
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 344
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$1800(Lcom/novagrab/ui/AuthorActivity;)Lcom/novagrab/core/SpaceApi;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/ui/AuthorActivity;->access$1700(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/novagrab/core/SpaceApi;->favFoldersR(J)Lcom/novagrab/core/SpaceApi$R;

    move-result-object v0

    .line 345
    iget-object v1, v0, Lcom/novagrab/core/SpaceApi$R;->folders:Ljava/util/List;

    .line 346
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v2}, Lcom/novagrab/ui/AuthorActivity;->access$1800(Lcom/novagrab/ui/AuthorActivity;)Lcom/novagrab/core/SpaceApi;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/novagrab/core/SpaceApi$Folder;

    iget-wide v3, v3, Lcom/novagrab/core/SpaceApi$Folder;->id:J

    const/4 v5, 0x1

    invoke-virtual {v2, v3, v4, v5}, Lcom/novagrab/core/SpaceApi;->favItems(JI)Lcom/novagrab/core/SpaceApi$R;

    move-result-object v2

    .line 347
    :goto_0
    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity$12;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v3}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v3

    new-instance v4, Lcom/novagrab/ui/AuthorActivity$12$1;

    invoke-direct {v4, p0, v1, v0, v2}, Lcom/novagrab/ui/AuthorActivity$12$1;-><init>(Lcom/novagrab/ui/AuthorActivity$12;Ljava/util/List;Lcom/novagrab/core/SpaceApi$R;Lcom/novagrab/core/SpaceApi$R;)V

    invoke-virtual {v3, v4}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    return-void
.end method
