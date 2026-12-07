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

.field final synthetic val$dir:Ljava/io/File;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$src:Landroid/net/Uri;


# direct methods
.method constructor <init>(Ljava/io/File;Ljava/lang/String;Landroid/app/Activity;Landroid/net/Uri;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/kacha/dest/Saver$1;->val$dir:Ljava/io/File;

    iput-object p2, p0, Lcom/kacha/dest/Saver$1;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lcom/kacha/dest/Saver$1;->val$src:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 110
    nop

    .line 111
    nop

    .line 113
    const/4 v0, 0x0

    :try_start_3
    iget-object v1, p0, Lcom/kacha/dest/Saver$1;->val$dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1c

    iget-object v1, p0, Lcom/kacha/dest/Saver$1;->val$dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_1c

    .line 114
    :cond_14
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u76ee\u6807\u6587\u4ef6\u5939\u4e0d\u5728\u4e86"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 116
    :cond_1c
    :goto_1c
    iget-object v1, p0, Lcom/kacha/dest/Saver$1;->val$dir:Ljava/io/File;

    iget-object v2, p0, Lcom/kacha/dest/Saver$1;->val$name:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/kacha/dest/Saver;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_35

    .line 117
    :try_start_24
    iget-object v2, p0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 118
    iget-object v3, p0, Lcom/kacha/dest/Saver$1;->val$src:Landroid/net/Uri;

    # invokes: Lcom/kacha/dest/Saver;->copy(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/io/File;)V
    invoke-static {v2, v3, v1}, Lcom/kacha/dest/Saver;->access$000(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/io/File;)V
    :try_end_2f
    .catchall {:try_start_24 .. :try_end_2f} :catchall_30

    .line 121
    goto :goto_3d

    .line 119
    :catchall_30
    move-exception v0

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_36

    :catchall_35
    move-exception v1

    .line 120
    :goto_36
    invoke-static {v1}, Lcom/kacha/dest/Saver;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    .line 122
    :goto_3d
    nop

    .line 123
    nop

    .line 124
    iget-object v2, p0, Lcom/kacha/dest/Saver$1;->val$act:Landroid/app/Activity;

    new-instance v3, Lcom/kacha/dest/Saver$1$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/kacha/dest/Saver$1$1;-><init>(Lcom/kacha/dest/Saver$1;Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 137
    return-void
.end method
