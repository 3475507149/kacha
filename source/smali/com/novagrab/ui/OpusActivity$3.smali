.class Lcom/novagrab/ui/OpusActivity$3;
.super Ljava/lang/Object;
.source "OpusActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/OpusActivity;->load()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/OpusActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/OpusActivity;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/novagrab/ui/OpusActivity$3;->this$0:Lcom/novagrab/ui/OpusActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 78
    new-instance v0, Lcom/novagrab/core/SpaceApi;

    new-instance v1, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v1}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    new-instance v2, Lcom/novagrab/core/BiliApi;

    new-instance v3, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v3}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    iget-object v4, p0, Lcom/novagrab/ui/OpusActivity$3;->this$0:Lcom/novagrab/ui/OpusActivity;

    .line 79
    invoke-static {v4}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v4

    invoke-virtual {v4}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object v4

    iget-object v5, p0, Lcom/novagrab/ui/OpusActivity$3;->this$0:Lcom/novagrab/ui/OpusActivity;

    .line 80
    invoke-static {v5}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object v5

    invoke-virtual {v5}, Lcom/novagrab/net/Prefs;->buvid()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lcom/novagrab/core/BiliApi;-><init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/Creds;Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/SpaceApi;-><init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/BiliApi;)V

    .line 81
    iget-object v1, p0, Lcom/novagrab/ui/OpusActivity$3;->this$0:Lcom/novagrab/ui/OpusActivity;

    invoke-static {v1}, Lcom/novagrab/ui/OpusActivity;->access$100(Lcom/novagrab/ui/OpusActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/novagrab/core/SpaceApi;->opusDetail(Ljava/lang/String;)Lcom/novagrab/core/OpusDetail;

    move-result-object v0

    .line 82
    iget-object v1, p0, Lcom/novagrab/ui/OpusActivity$3;->this$0:Lcom/novagrab/ui/OpusActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/OpusActivity$3$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/OpusActivity$3$1;-><init>(Lcom/novagrab/ui/OpusActivity$3;Lcom/novagrab/core/OpusDetail;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    return-void
.end method
