.class Lcom/novagrab/ui/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/MainActivity;->doParse()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/MainActivity;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 134
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    iput-object p2, p0, Lcom/novagrab/ui/MainActivity$5;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "https://www.bilibili.com/video/av"

    const-string v1, "https://www.bilibili.com/video/"

    .line 137
    :try_start_0
    new-instance v2, Lcom/novagrab/core/Grabber;

    new-instance v3, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v3}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    iget-object v4, p0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    .line 138
    invoke-static {v4}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v4

    invoke-virtual {v4}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object v4

    iget-object v5, p0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    .line 139
    invoke-static {v5}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object v5

    invoke-virtual {v5}, Lcom/novagrab/net/Prefs;->buvid()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/novagrab/core/Grabber;-><init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/Creds;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/novagrab/ui/MainActivity$5;->val$text:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/novagrab/core/Grabber;->grab(Ljava/lang/String;Z)Lcom/novagrab/core/GrabResult;

    move-result-object v2

    .line 140
    iget-object v3, v2, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v3, v3, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v2, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v1, v1, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 141
    :cond_0
    iget-object v1, v2, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v1, v1, Lcom/novagrab/core/VideoInfo;->aid:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v0, v0, Lcom/novagrab/core/VideoInfo;->aid:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 142
    :goto_0
    iget-object v1, p0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v1}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object v1

    iget-object v3, v2, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v3, v3, Lcom/novagrab/core/VideoInfo;->platform:Lcom/novagrab/core/Platform;

    iget-object v3, v3, Lcom/novagrab/core/Platform;->cn:Ljava/lang/String;

    iget-object v4, v2, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v4, v4, Lcom/novagrab/core/VideoInfo;->title:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v0}, Lcom/novagrab/net/Prefs;->pushRecent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/MainActivity$5$1;

    invoke-direct {v1, p0, v2}, Lcom/novagrab/ui/MainActivity$5$1;-><init>(Lcom/novagrab/ui/MainActivity$5;Lcom/novagrab/core/GrabResult;)V

    invoke-virtual {v0, v1}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Lcom/novagrab/core/GrabException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 163
    iget-object v1, p0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/MainActivity$5$3;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/MainActivity$5$3;-><init>(Lcom/novagrab/ui/MainActivity$5;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    goto :goto_1

    :catch_1
    move-exception v0

    .line 155
    iget-object v1, p0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/MainActivity$5$2;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/MainActivity$5$2;-><init>(Lcom/novagrab/ui/MainActivity$5;Lcom/novagrab/core/GrabException;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    :goto_1
    return-void
.end method
