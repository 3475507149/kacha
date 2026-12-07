.class Lcom/kacha/dest/Saver$1$1;
.super Ljava/lang/Object;
.source "Saver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kacha/dest/Saver$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kacha/dest/Saver$1;

.field final synthetic val$ferr:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/kacha/dest/Saver$1;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iput-object p2, p0, Lcom/kacha/dest/Saver$1$1;->val$ferr:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 158
    iget-object v0, p0, Lcom/kacha/dest/Saver$1$1;->val$ferr:Ljava/lang/String;

    if-eqz v0, :cond_35

    .line 159
    iget-object v0, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v0, v0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u590d\u5236\u5230 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v2, v2, Lcom/kacha/dest/Saver$1;->val$label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/kacha/dest/Saver$1$1;->val$ferr:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff08\u539f\u4ef6\u8fd8\u5728 Download/Kacha\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/kacha/dest/Saver;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 161
    return-void

    .line 164
    :cond_35
    :try_start_35
    iget-object v0, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v0, v0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v1, v1, Lcom/kacha/dest/Saver$1;->val$src:Landroid/net/Uri;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_45
    .catchall {:try_start_35 .. :try_end_45} :catchall_46

    .line 166
    goto :goto_47

    .line 165
    :catchall_46
    move-exception v0

    .line 167
    :goto_47
    iget-object v0, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v0, v0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5b58\u5230 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v2, v2, Lcom/kacha/dest/Saver$1;->val$label:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v2, v2, Lcom/kacha/dest/Saver$1;->val$name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/kacha/dest/Saver;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 168
    return-void
.end method
