.class Lcom/kacha/dest/Saver$1;
.super Ljava/lang/Object;
.source "Saver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kacha/dest/Saver;->onDone(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$src:Landroid/net/Uri;

.field final synthetic val$tree:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 137
    iput-object p1, p0, Lcom/kacha/dest/Saver$1;->val$tree:Ljava/lang/String;

    iput-object p2, p0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/kacha/dest/Saver$1;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcom/kacha/dest/Saver$1;->val$src:Landroid/net/Uri;

    iput-object p5, p0, Lcom/kacha/dest/Saver$1;->val$label:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 139
    nop

    .line 140
    nop

    .line 142
    :try_start_2
    iget-object v0, p0, Lcom/kacha/dest/Saver$1;->val$tree:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 143
    nop

    .line 144
    invoke-static {v0}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    .line 143
    invoke-static {v0, v1}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 145
    iget-object v1, p0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 146
    iget-object v2, p0, Lcom/kacha/dest/Saver$1;->val$name:Ljava/lang/String;

    # invokes: Lcom/kacha/dest/Saver;->mime(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v2}, Lcom/kacha/dest/Saver;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/kacha/dest/Saver$1;->val$name:Ljava/lang/String;

    invoke-static {v1, v0, v2, v3}, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 147
    if-eqz v0, :cond_2c

    .line 150
    iget-object v2, p0, Lcom/kacha/dest/Saver$1;->val$src:Landroid/net/Uri;

    # invokes: Lcom/kacha/dest/Saver;->copy(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/net/Uri;)V
    invoke-static {v1, v2, v0}, Lcom/kacha/dest/Saver;->access$100(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/net/Uri;)V

    .line 153
    const/4 v0, 0x0

    goto :goto_39

    .line 148
    :cond_2c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u7cfb\u7edf\u62d2\u7edd\u4e86\u5728\u8fd9\u4e2a\u76ee\u5f55\u65b0\u5efa\u6587\u4ef6"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_34
    .catchall {:try_start_2 .. :try_end_34} :catchall_34

    .line 151
    :catchall_34
    move-exception v0

    .line 152
    invoke-static {v0}, Lcom/kacha/dest/Saver;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    .line 154
    :goto_39
    nop

    .line 155
    nop

    .line 156
    iget-object v1, p0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    new-instance v2, Lcom/kacha/dest/Saver$1$1;

    invoke-direct {v2, p0, v0}, Lcom/kacha/dest/Saver$1$1;-><init>(Lcom/kacha/dest/Saver$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 170
    return-void
.end method
