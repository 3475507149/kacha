.class Lcom/novagrab/ui/DetailActivity$10$2;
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

.field final synthetic val$e:Lcom/novagrab/core/GrabException;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$10;Lcom/novagrab/core/GrabException;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 193
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$10$2;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$10$2;->val$e:Lcom/novagrab/core/GrabException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$10$2;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$10$2;->val$e:Lcom/novagrab/core/GrabException;

    invoke-static {v0, p0}, Lcom/novagrab/ui/DetailActivity;->access$1600(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/GrabException;)V

    return-void
.end method
