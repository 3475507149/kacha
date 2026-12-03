.class Lcom/novagrab/ui/MainActivity$5$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/MainActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/MainActivity$5;

.field final synthetic val$r:Lcom/novagrab/core/GrabResult;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/MainActivity$5;Lcom/novagrab/core/GrabResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 143
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$5$1;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iput-object p2, p0, Lcom/novagrab/ui/MainActivity$5$1;->val$r:Lcom/novagrab/core/GrabResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 145
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$5$1;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iget-object v0, v0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v0}, Lcom/novagrab/ui/MainActivity;->access$400(Lcom/novagrab/ui/MainActivity;)V

    .line 146
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$5$1;->val$r:Lcom/novagrab/core/GrabResult;

    invoke-static {v0}, Lcom/novagrab/ui/ResultCache;->put(Lcom/novagrab/core/GrabResult;)Ljava/lang/String;

    move-result-object v0

    .line 147
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/novagrab/ui/MainActivity$5$1;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iget-object v2, v2, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    const-class v3, Lcom/novagrab/ui/DetailActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "token"

    .line 148
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 149
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$5$1;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iget-object v0, v0, Lcom/novagrab/ui/MainActivity$5;->val$text:Ljava/lang/String;

    const-string v2, "input"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 150
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$5$1;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iget-object v0, v0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-virtual {v0, v1}, Lcom/novagrab/ui/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 151
    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$5$1;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p0}, Lcom/novagrab/ui/MainActivity;->access$500(Lcom/novagrab/ui/MainActivity;)V

    return-void
.end method
