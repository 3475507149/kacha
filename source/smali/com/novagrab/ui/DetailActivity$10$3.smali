.class Lcom/novagrab/ui/DetailActivity$10$3;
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

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$10;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$10$3;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$10$3;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$10$3;->this$1:Lcom/novagrab/ui/DetailActivity$10;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$10$3;->val$msg:Ljava/lang/String;

    const/16 v2, 0x3a  # ':'

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_0
    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method
