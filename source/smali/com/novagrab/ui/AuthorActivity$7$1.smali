.class Lcom/novagrab/ui/AuthorActivity$7$1;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/AuthorActivity$7;

.field final synthetic val$r:Lcom/novagrab/core/UidFinder$Result;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity$7;Lcom/novagrab/core/UidFinder$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->this$1:Lcom/novagrab/ui/AuthorActivity$7;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->val$r:Lcom/novagrab/core/UidFinder$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 197
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->this$1:Lcom/novagrab/ui/AuthorActivity$7;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/novagrab/ui/AuthorActivity;->access$1402(Lcom/novagrab/ui/AuthorActivity;Z)Z

    .line 198
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->val$r:Lcom/novagrab/core/UidFinder$Result;

    invoke-virtual {v0}, Lcom/novagrab/core/UidFinder$Result;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->this$1:Lcom/novagrab/ui/AuthorActivity$7;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$600(Lcom/novagrab/ui/AuthorActivity;)Lcom/novagrab/core/MidCache;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->this$1:Lcom/novagrab/ui/AuthorActivity$7;

    iget-object v1, v1, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/ui/AuthorActivity;->access$500(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->val$r:Lcom/novagrab/core/UidFinder$Result;

    iget-object v2, v2, Lcom/novagrab/core/UidFinder$Result;->mid:Ljava/lang/String;

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->val$r:Lcom/novagrab/core/UidFinder$Result;

    invoke-virtual {v3}, Lcom/novagrab/core/UidFinder$Result;->sourceText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/novagrab/core/MidCache;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 200
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->this$1:Lcom/novagrab/ui/AuthorActivity$7;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->val$r:Lcom/novagrab/core/UidFinder$Result;

    iget-object v1, v1, Lcom/novagrab/core/UidFinder$Result;->mid:Ljava/lang/String;

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->val$r:Lcom/novagrab/core/UidFinder$Result;

    invoke-virtual {p0}, Lcom/novagrab/core/UidFinder$Result;->sourceText()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/novagrab/ui/AuthorActivity;->access$1500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 202
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->this$1:Lcom/novagrab/ui/AuthorActivity$7;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$7$1;->val$r:Lcom/novagrab/core/UidFinder$Result;

    invoke-virtual {p0}, Lcom/novagrab/core/UidFinder$Result;->diagnostic()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/novagrab/ui/AuthorActivity;->access$1600(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
