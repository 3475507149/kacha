.class Lcom/novagrab/ui/DetailActivity$10;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->reparse()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 183
    :try_start_0
    new-instance v0, Lcom/novagrab/core/Grabber;

    new-instance v1, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v1}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    .line 184
    invoke-static {v2}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v2

    invoke-virtual {v2}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object v2

    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    .line 185
    invoke-static {v3}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object v3

    invoke-virtual {v3}, Lcom/novagrab/net/Prefs;->buvid()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/novagrab/core/Grabber;-><init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/Creds;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v1}, Lcom/novagrab/ui/DetailActivity;->access$1300(Lcom/novagrab/ui/DetailActivity;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/novagrab/core/Grabber;->grab(Ljava/lang/String;Z)Lcom/novagrab/core/GrabResult;

    move-result-object v0

    .line 186
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/DetailActivity$10$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/DetailActivity$10$1;-><init>(Lcom/novagrab/ui/DetailActivity$10;Lcom/novagrab/core/GrabResult;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Lcom/novagrab/core/GrabException; {:try_start_0 .. :try_end_0} :catch_0

    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5207\u96c6\u5931\u8d25 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    new-instance v2, Lcom/novagrab/ui/DetailActivity$10$3;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/DetailActivity$10$3;-><init>(Lcom/novagrab/ui/DetailActivity$10;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    goto :goto_0

    :catch_0
    move-exception v0

    .line 193
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity$10;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/DetailActivity$10$2;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/DetailActivity$10$2;-><init>(Lcom/novagrab/ui/DetailActivity$10;Lcom/novagrab/core/GrabException;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method
