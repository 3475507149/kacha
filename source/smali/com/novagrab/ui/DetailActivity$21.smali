.class Lcom/novagrab/ui/DetailActivity$21;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->downloadCover()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 731
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$21;->this$0:Lcom/novagrab/ui/DetailActivity;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$21;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 733
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$21;->val$url:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/ui/ImageLoader;->fetchBytes(Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_3

    .line 735
    array-length v1, v0

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 738
    :cond_0
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$21;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v1}, Lcom/novagrab/ui/DetailActivity;->access$1400(Lcom/novagrab/ui/DetailActivity;)Lcom/novagrab/core/GrabResult;

    move-result-object v1

    iget-object v1, v1, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v1, v1, Lcom/novagrab/core/VideoInfo;->title:Ljava/lang/String;

    const-string v2, "jpg"

    invoke-static {v1, v2}, Lcom/novagrab/core/Naming;->coverBase(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 739
    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity$21;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v3}, Lcom/novagrab/dl/MediaStoreSink;->existingCovers(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/novagrab/core/Naming;->unique(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Ljava/lang/String;

    move-result-object v1

    .line 740
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity$21;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-virtual {v3}, Lcom/novagrab/ui/DetailActivity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "cover_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ".jpg"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 743
    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 744
    invoke-virtual {v4, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 745
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 746
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$21;->this$0:Lcom/novagrab/ui/DetailActivity;

    const-string v4, "image/jpeg"

    invoke-static {v0, v2, v1, v4}, Lcom/novagrab/dl/MediaStoreSink;->publishCover(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    move v3, v0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 751
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 752
    throw p0

    .line 751
    :catch_0
    :cond_1
    :goto_0
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    if-eqz v3, :cond_2

    .line 753
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u5c01\u9762\u5df2\u4fdd\u5b58\u5230 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/novagrab/core/Dest;->coverPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff08\u548c\u89c6\u9891\u540c\u4e00\u76ee\u5f55\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    const-string v0, "\u5c01\u9762\u4fdd\u5b58\u5931\u8d25"

    goto :goto_2

    :cond_3
    :goto_1
    const-string v0, "\u5c01\u9762\u4e0b\u8f7d\u5931\u8d25\uff08\u7f51\u7edc\u6216\u9632\u76d7\u94fe\uff09"

    .line 755
    :goto_2
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$21;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/DetailActivity$21$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/DetailActivity$21$1;-><init>(Lcom/novagrab/ui/DetailActivity$21;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    return-void
.end method
