.class Lcom/novagrab/ui/AuthorActivity$7;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->runChain()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/AuthorActivity;

.field final synthetic val$cookie:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 182
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$7;->val$cookie:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 184
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 185
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Referer"

    const-string v4, "https://www.bilibili.com/"

    .line 186
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    iget-object v5, p0, Lcom/novagrab/ui/AuthorActivity$7;->val$cookie:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const-string v6, "Cookie"

    if-nez v5, :cond_0

    iget-object v5, p0, Lcom/novagrab/ui/AuthorActivity$7;->val$cookie:Ljava/lang/String;

    invoke-interface {v0, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    :cond_0
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 189
    invoke-interface {v5, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/ui/AuthorActivity;->access$500(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/ui/AuthorActivity;->access$500(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 191
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://www.bilibili.com/video/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v2}, Lcom/novagrab/ui/AuthorActivity;->access$500(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 190
    :cond_2
    :goto_0
    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$7;->val$cookie:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$7;->val$cookie:Ljava/lang/String;

    invoke-interface {v5, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    :cond_3
    new-instance v1, Lcom/novagrab/core/UidFinder;

    new-instance v2, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v2}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    invoke-direct {v1, v2, v0, v5}, Lcom/novagrab/core/UidFinder;-><init>(Lcom/novagrab/core/HttpClient;Ljava/util/Map;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    .line 194
    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$500(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v2}, Lcom/novagrab/ui/AuthorActivity;->access$1200(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v3}, Lcom/novagrab/ui/AuthorActivity;->access$1300(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/novagrab/core/UidFinder;->find(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/novagrab/core/UidFinder$Result;

    move-result-object v0

    .line 195
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$7;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/AuthorActivity$7$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/AuthorActivity$7$1;-><init>(Lcom/novagrab/ui/AuthorActivity$7;Lcom/novagrab/core/UidFinder$Result;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    return-void
.end method
