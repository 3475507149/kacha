.class Lcom/novagrab/ui/DetailActivity$24$1;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity$24;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/DetailActivity$24;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$24;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 827
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$24$1;->this$1:Lcom/novagrab/ui/DetailActivity$24;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$24$1;->val$msg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 828
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$24$1;->this$1:Lcom/novagrab/ui/DetailActivity$24;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$24;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$24$1;->val$msg:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
