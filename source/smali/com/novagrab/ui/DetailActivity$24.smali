.class Lcom/novagrab/ui/DetailActivity$24;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->exportDanmaku(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;

.field final synthetic val$base:Ljava/lang/String;

.field final synthetic val$xml:Z


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 807
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$24;->this$0:Lcom/novagrab/ui/DetailActivity;

    iput-boolean p2, p0, Lcom/novagrab/ui/DetailActivity$24;->val$xml:Z

    iput-object p3, p0, Lcom/novagrab/ui/DetailActivity$24;->val$base:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "\u5df2\u5bfc\u51fa "

    const-string v1, "dm_"

    .line 809
    iget-boolean v2, p0, Lcom/novagrab/ui/DetailActivity$24;->val$xml:Z

    if-eqz v2, :cond_0

    const-string v3, "xml"

    goto :goto_0

    :cond_0
    const-string v3, "ass"

    :goto_0
    if-eqz v2, :cond_1

    .line 810
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$24;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v2}, Lcom/novagrab/ui/DetailActivity;->access$1400(Lcom/novagrab/ui/DetailActivity;)Lcom/novagrab/core/GrabResult;

    move-result-object v2

    iget-object v2, v2, Lcom/novagrab/core/GrabResult;->danmaku:Lcom/novagrab/core/DanmakuSet;

    invoke-virtual {v2}, Lcom/novagrab/core/DanmakuSet;->toXml()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 811
    :cond_1
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$24;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v2}, Lcom/novagrab/ui/DetailActivity;->access$1400(Lcom/novagrab/ui/DetailActivity;)Lcom/novagrab/core/GrabResult;

    move-result-object v2

    iget-object v2, v2, Lcom/novagrab/core/GrabResult;->danmaku:Lcom/novagrab/core/DanmakuSet;

    iget-object v4, p0, Lcom/novagrab/ui/DetailActivity$24;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v4}, Lcom/novagrab/ui/DetailActivity;->access$1400(Lcom/novagrab/ui/DetailActivity;)Lcom/novagrab/core/GrabResult;

    move-result-object v4

    iget-object v4, v4, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v4, v4, Lcom/novagrab/core/VideoInfo;->title:Ljava/lang/String;

    const/16 v5, 0x780

    const/16 v6, 0x438

    invoke-virtual {v2, v4, v5, v6}, Lcom/novagrab/core/DanmakuSet;->toAss(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    .line 812
    :goto_1
    iget-object v4, p0, Lcom/novagrab/ui/DetailActivity$24;->val$base:Ljava/lang/String;

    iget-object v5, p0, Lcom/novagrab/ui/DetailActivity$24;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v5}, Lcom/novagrab/dl/MediaStoreSink;->existingDownloads(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    invoke-static {v4, v3, v5}, Lcom/novagrab/core/Naming;->unique(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Ljava/lang/String;

    move-result-object v4

    .line 815
    :try_start_0
    new-instance v5, Ljava/io/File;

    iget-object v6, p0, Lcom/novagrab/ui/DetailActivity$24;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-virtual {v6}, Lcom/novagrab/ui/DetailActivity;->getCacheDir()Ljava/io/File;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v6, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 816
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-string v3, "UTF-8"

    .line 817
    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 818
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 819
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$24;->this$0:Lcom/novagrab/ui/DetailActivity;

    .line 820
    iget-boolean v2, p0, Lcom/novagrab/ui/DetailActivity$24;->val$xml:Z

    if-eqz v2, :cond_2

    const-string v2, "text/xml"

    goto :goto_2

    :cond_2
    const-string v2, "text/plain"

    .line 819
    :goto_2
    invoke-static {v1, v5, v4, v2}, Lcom/novagrab/dl/MediaStoreSink;->publishDownload(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 821
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 822
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$24;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v0}, Lcom/novagrab/ui/DetailActivity;->access$1400(Lcom/novagrab/ui/DetailActivity;)Lcom/novagrab/core/GrabResult;

    move-result-object v0

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->danmaku:Lcom/novagrab/core/DanmakuSet;

    invoke-virtual {v0}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u6761\u5230 Download/Kacha/"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 824
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 827
    :goto_3
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$24;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/DetailActivity$24$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/DetailActivity$24$1;-><init>(Lcom/novagrab/ui/DetailActivity$24;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    return-void
.end method
