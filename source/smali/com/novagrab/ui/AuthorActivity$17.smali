.class Lcom/novagrab/ui/AuthorActivity$17;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->parseInApp(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/AuthorActivity;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 659
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$17;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$17;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 662
    :try_start_0
    new-instance v0, Lcom/novagrab/core/Grabber;

    new-instance v1, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v1}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$17;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v2}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v2

    invoke-virtual {v2}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object v2

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity$17;->this$0:Lcom/novagrab/ui/AuthorActivity;

    .line 663
    invoke-static {v3}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object v3

    invoke-virtual {v3}, Lcom/novagrab/net/Prefs;->buvid()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/novagrab/core/Grabber;-><init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/Creds;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$17;->val$url:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/novagrab/core/Grabber;->grab(Ljava/lang/String;Z)Lcom/novagrab/core/GrabResult;

    move-result-object v0

    .line 664
    invoke-static {v0}, Lcom/novagrab/ui/ResultCache;->put(Lcom/novagrab/core/GrabResult;)Ljava/lang/String;

    move-result-object v0

    .line 665
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$17;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/AuthorActivity$17$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/AuthorActivity$17$1;-><init>(Lcom/novagrab/ui/AuthorActivity$17;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Lcom/novagrab/core/GrabException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 680
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$17;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/AuthorActivity$17$3;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/AuthorActivity$17$3;-><init>(Lcom/novagrab/ui/AuthorActivity$17;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 674
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$17;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/AuthorActivity$17$2;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/AuthorActivity$17$2;-><init>(Lcom/novagrab/ui/AuthorActivity$17;Lcom/novagrab/core/GrabException;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method
