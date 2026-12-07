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

.field final synthetic val$fout:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/kacha/dest/Saver$1;Ljava/lang/String;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iput-object p2, p0, Lcom/kacha/dest/Saver$1$1;->val$ferr:Ljava/lang/String;

    iput-object p3, p0, Lcom/kacha/dest/Saver$1$1;->val$fout:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 126
    iget-object v0, p0, Lcom/kacha/dest/Saver$1$1;->val$ferr:Ljava/lang/String;

    if-eqz v0, :cond_27

    .line 127
    iget-object v0, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v0, v0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u590d\u5236\u5931\u8d25\uff1a"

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

    .line 128
    return-void

    .line 131
    :cond_27
    :try_start_27
    iget-object v0, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v0, v0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v1, v1, Lcom/kacha/dest/Saver$1;->val$src:Landroid/net/Uri;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_37
    .catchall {:try_start_27 .. :try_end_37} :catchall_38

    .line 133
    goto :goto_39

    .line 132
    :catchall_38
    move-exception v0

    .line 134
    :goto_39
    iget-object v0, p0, Lcom/kacha/dest/Saver$1$1;->this$0:Lcom/kacha/dest/Saver$1;

    iget-object v0, v0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5df2\u5b58\u5230 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/kacha/dest/Saver$1$1;->val$fout:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/kacha/dest/Saver;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 135
    return-void
.end method
