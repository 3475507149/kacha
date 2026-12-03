.class Lcom/novagrab/ui/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/MainActivity;->searchByTitle(Lcom/novagrab/core/RecentStore$Entry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/MainActivity;

.field final synthetic val$e:Lcom/novagrab/core/RecentStore$Entry;

.field final synthetic val$kw:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/MainActivity;Ljava/lang/String;Lcom/novagrab/core/RecentStore$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 238
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$9;->this$0:Lcom/novagrab/ui/MainActivity;

    iput-object p2, p0, Lcom/novagrab/ui/MainActivity$9;->val$kw:Ljava/lang/String;

    iput-object p3, p0, Lcom/novagrab/ui/MainActivity$9;->val$e:Lcom/novagrab/core/RecentStore$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 240
    new-instance v0, Lcom/novagrab/core/SearchApi;

    new-instance v1, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v1}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    iget-object v2, p0, Lcom/novagrab/ui/MainActivity$9;->this$0:Lcom/novagrab/ui/MainActivity;

    .line 241
    invoke-static {v2}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object v2

    invoke-virtual {v2}, Lcom/novagrab/net/Prefs;->buvid()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/SearchApi;-><init>(Lcom/novagrab/core/HttpClient;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/novagrab/ui/MainActivity$9;->val$kw:Ljava/lang/String;

    .line 242
    invoke-virtual {v0, v1}, Lcom/novagrab/core/SearchApi;->search(Ljava/lang/String;)Lcom/novagrab/core/SearchApi$R;

    move-result-object v0

    .line 243
    iget-object v1, p0, Lcom/novagrab/ui/MainActivity$9;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/MainActivity$9$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/MainActivity$9$1;-><init>(Lcom/novagrab/ui/MainActivity$9;Lcom/novagrab/core/SearchApi$R;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    return-void
.end method
