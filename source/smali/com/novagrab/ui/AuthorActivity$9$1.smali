.class Lcom/novagrab/ui/AuthorActivity$9$1;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/AuthorActivity$9;

.field final synthetic val$r:Lcom/novagrab/core/SpaceApi$R;

.field final synthetic val$reset:Z


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity$9;Lcom/novagrab/core/SpaceApi$R;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 283
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$9$1;->this$1:Lcom/novagrab/ui/AuthorActivity$9;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$9$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iput-boolean p3, p0, Lcom/novagrab/ui/AuthorActivity$9$1;->val$reset:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 285
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$9$1;->this$1:Lcom/novagrab/ui/AuthorActivity$9;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$9;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$9$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-boolean v2, p0, Lcom/novagrab/ui/AuthorActivity$9$1;->val$reset:Z

    const-string v3, "dynamic"

    invoke-static {v0, v3, v1, v2}, Lcom/novagrab/ui/AuthorActivity;->access$1900(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Lcom/novagrab/core/SpaceApi$R;Z)V

    .line 286
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$9$1;->this$1:Lcom/novagrab/ui/AuthorActivity$9;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$9;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$9$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    iget-boolean v2, v1, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    if-eqz v2, :cond_0

    iget-object v2, v1, Lcom/novagrab/core/SpaceApi$R;->cursor:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/novagrab/ui/AuthorActivity;->access$9100(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v2, ""

    invoke-static {v0, v2}, Lcom/novagrab/ui/AuthorActivity;->access$9100(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V

    :goto_0
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$9$1;->this$1:Lcom/novagrab/ui/AuthorActivity$9;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$9;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$2000(Lcom/novagrab/ui/AuthorActivity;)V

    return-void
.end method
