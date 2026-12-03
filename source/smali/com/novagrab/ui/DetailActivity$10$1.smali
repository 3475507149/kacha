.class Lcom/novagrab/ui/DetailActivity$10$1;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/DetailActivity$10;

.field final synthetic val$r:Lcom/novagrab/core/GrabResult;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$10;Lcom/novagrab/core/GrabResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 186
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$10$1;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$10$1;->val$r:Lcom/novagrab/core/GrabResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$10$1;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$10$1;->val$r:Lcom/novagrab/core/GrabResult;

    invoke-static {v0, v1}, Lcom/novagrab/ui/DetailActivity;->access$1402(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/GrabResult;)Lcom/novagrab/core/GrabResult;

    .line 189
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$10$1;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p0}, Lcom/novagrab/ui/DetailActivity;->access$1500(Lcom/novagrab/ui/DetailActivity;)V

    return-void
.end method
