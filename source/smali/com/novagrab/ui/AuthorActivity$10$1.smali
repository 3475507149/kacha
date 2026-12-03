.class Lcom/novagrab/ui/AuthorActivity$10$1;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/AuthorActivity$10;

.field final synthetic val$r:Lcom/novagrab/core/SpaceApi$R;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity$10;Lcom/novagrab/core/SpaceApi$R;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 298
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$10$1;->this$1:Lcom/novagrab/ui/AuthorActivity$10;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$10$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 300
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$10$1;->this$1:Lcom/novagrab/ui/AuthorActivity$10;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$10;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$10$1;->val$r:Lcom/novagrab/core/SpaceApi$R;

    const/4 v2, 0x0

    const-string v3, "like"

    invoke-static {v0, v3, v1, v2}, Lcom/novagrab/ui/AuthorActivity;->access$1900(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Lcom/novagrab/core/SpaceApi$R;Z)V

    .line 301
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$10$1;->this$1:Lcom/novagrab/ui/AuthorActivity$10;

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$10;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p0}, Lcom/novagrab/ui/AuthorActivity;->access$2000(Lcom/novagrab/ui/AuthorActivity;)V

    return-void
.end method
