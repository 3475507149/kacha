.class Lcom/novagrab/ui/MainActivity$5$2;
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

.field final synthetic val$e:Lcom/novagrab/core/GrabException;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/MainActivity$5;Lcom/novagrab/core/GrabException;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$5$2;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iput-object p2, p0, Lcom/novagrab/ui/MainActivity$5$2;->val$e:Lcom/novagrab/core/GrabException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 157
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$5$2;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iget-object v0, v0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v0}, Lcom/novagrab/ui/MainActivity;->access$400(Lcom/novagrab/ui/MainActivity;)V

    .line 158
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$5$2;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iget-object v0, v0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    iget-object v1, p0, Lcom/novagrab/ui/MainActivity$5$2;->val$e:Lcom/novagrab/core/GrabException;

    iget-object v1, v1, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    iget-object v1, v1, Lcom/novagrab/core/ErrorKind;->title:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 159
    iget-object v3, p0, Lcom/novagrab/ui/MainActivity$5$2;->val$e:Lcom/novagrab/core/GrabException;

    iget-object v3, v3, Lcom/novagrab/core/GrabException;->detail:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, ""

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/novagrab/ui/MainActivity$5$2;->val$e:Lcom/novagrab/core/GrabException;

    iget-object v4, v4, Lcom/novagrab/core/GrabException;->detail:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$5$2;->val$e:Lcom/novagrab/core/GrabException;

    iget-object p0, p0, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    iget-object p0, p0, Lcom/novagrab/core/ErrorKind;->hint:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x1

    .line 158
    invoke-static {v0, v1, p0, v2}, Lcom/novagrab/ui/MainActivity;->access$600(Lcom/novagrab/ui/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
