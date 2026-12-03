.class Lcom/novagrab/ui/AuthorActivity$17$2;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/AuthorActivity$17;

.field final synthetic val$e:Lcom/novagrab/core/GrabException;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity$17;Lcom/novagrab/core/GrabException;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 674
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$17$2;->this$1:Lcom/novagrab/ui/AuthorActivity$17;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$17$2;->val$e:Lcom/novagrab/core/GrabException;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 676
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$17$2;->this$1:Lcom/novagrab/ui/AuthorActivity$17;

    iget-object v0, v0, Lcom/novagrab/ui/AuthorActivity$17;->this$0:Lcom/novagrab/ui/AuthorActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u89e3\u6790\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$17$2;->val$e:Lcom/novagrab/core/GrabException;

    iget-object p0, p0, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    iget-object p0, p0, Lcom/novagrab/core/ErrorKind;->title:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
