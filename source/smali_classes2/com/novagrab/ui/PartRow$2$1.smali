.class Lcom/novagrab/ui/PartRow$2$1;
.super Ljava/lang/Object;
.source "PartRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PartRow$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/PartRow$2;

.field final synthetic val$bad:Ljava/lang/Throwable;

.field final synthetic val$got:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/PartRow$2;Ljava/lang/Object;Ljava/lang/Throwable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 241
    iput-object p1, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iput-object p2, p0, Lcom/novagrab/ui/PartRow$2$1;->val$got:Ljava/lang/Object;

    iput-object p3, p0, Lcom/novagrab/ui/PartRow$2$1;->val$bad:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 243
    const/4 v0, 0x0

    # setter for: Lcom/novagrab/ui/PartRow;->BUSY:Z
    invoke-static {v0}, Lcom/novagrab/ui/PartRow;->access$202(Z)Z

    .line 244
    iget-object v0, p0, Lcom/novagrab/ui/PartRow$2$1;->val$got:Ljava/lang/Object;

    const-string v1, "\u5207\u5230 P"

    if-nez v0, :cond_4d

    .line 245
    iget-object v0, p0, Lcom/novagrab/ui/PartRow$2$1;->val$bad:Ljava/lang/Throwable;

    # invokes: Lcom/novagrab/ui/PartRow;->brief(Ljava/lang/Throwable;)Ljava/lang/String;
    invoke-static {v0}, Lcom/novagrab/ui/PartRow;->access$300(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 246
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iget v2, v2, Lcom/novagrab/ui/PartRow$2;->val$page:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/novagrab/ui/PartRow;->status(Ljava/lang/String;)V
    invoke-static {v1}, Lcom/novagrab/ui/PartRow;->access$400(Ljava/lang/String;)V

    .line 247
    iget-object v1, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iget-object v1, v1, Lcom/novagrab/ui/PartRow$2;->val$act:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5207\u96c6\u5931\u8d25 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/novagrab/ui/PartRow;->access$500(Landroid/app/Activity;Ljava/lang/String;)V

    .line 248
    return-void

    .line 251
    :cond_4d
    :try_start_4d
    iget-object v0, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iget-object v0, v0, Lcom/novagrab/ui/PartRow$2;->val$act:Landroid/app/Activity;

    const-string v2, "input"

    iget-object v3, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iget-object v3, v3, Lcom/novagrab/ui/PartRow$2;->val$url:Ljava/lang/String;

    # invokes: Lcom/novagrab/ui/PartRow;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    invoke-static {v0, v2, v3}, Lcom/novagrab/ui/PartRow;->access$600(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 252
    iget-object v0, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iget-object v0, v0, Lcom/novagrab/ui/PartRow$2;->val$act:Landroid/app/Activity;

    const-string v2, "result"

    iget-object v3, p0, Lcom/novagrab/ui/PartRow$2$1;->val$got:Ljava/lang/Object;

    # invokes: Lcom/novagrab/ui/PartRow;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    invoke-static {v0, v2, v3}, Lcom/novagrab/ui/PartRow;->access$600(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 253
    iget-object v0, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iget-object v0, v0, Lcom/novagrab/ui/PartRow$2;->val$act:Landroid/app/Activity;

    const-string v2, "render"

    # invokes: Lcom/novagrab/ui/PartRow;->call(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static {v0, v2}, Lcom/novagrab/ui/PartRow;->access$700(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_6e
    .catchall {:try_start_4d .. :try_end_6e} :catchall_8e

    .line 259
    nop

    .line 260
    iget-object v0, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iget-object v0, v0, Lcom/novagrab/ui/PartRow$2;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5207\u5230 P"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iget v2, v2, Lcom/novagrab/ui/PartRow$2;->val$page:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/novagrab/ui/PartRow;->access$500(Landroid/app/Activity;Ljava/lang/String;)V

    .line 261
    return-void

    .line 254
    :catchall_8e
    move-exception v0

    .line 255
    # invokes: Lcom/novagrab/ui/PartRow;->brief(Ljava/lang/Throwable;)Ljava/lang/String;
    invoke-static {v0}, Lcom/novagrab/ui/PartRow;->access$300(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 256
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iget v2, v2, Lcom/novagrab/ui/PartRow$2;->val$page:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u540e\u5237\u65b0\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/novagrab/ui/PartRow;->status(Ljava/lang/String;)V
    invoke-static {v1}, Lcom/novagrab/ui/PartRow;->access$400(Ljava/lang/String;)V

    .line 257
    iget-object v1, p0, Lcom/novagrab/ui/PartRow$2$1;->this$0:Lcom/novagrab/ui/PartRow$2;

    iget-object v1, v1, Lcom/novagrab/ui/PartRow$2;->val$act:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5207\u96c6\u540e\u5237\u65b0\u5931\u8d25 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lcom/novagrab/ui/PartRow;->access$500(Landroid/app/Activity;Ljava/lang/String;)V

    .line 258
    return-void
.end method
