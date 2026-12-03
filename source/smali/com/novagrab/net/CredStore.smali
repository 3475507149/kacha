.class public final Lcom/novagrab/net/CredStore;
.super Ljava/lang/Object;
.source "CredStore.java"


# static fields
.field private static final FILE:Ljava/lang/String; = "novagrab"

.field private static final K_JCT:Ljava/lang/String; = "cred_bili_jct"

.field private static final K_SESS:Ljava/lang/String; = "cred_sessdata"

.field private static final K_UID:Ljava/lang/String; = "cred_dede_uid"

.field private static inst:Lcom/novagrab/net/CredStore;


# instance fields
.field private final sp:Landroid/content/SharedPreferences;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "novagrab"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/net/CredStore;->sp:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static declared-synchronized get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;
    .locals 2

    const-class v0, Lcom/novagrab/net/CredStore;

    monitor-enter v0

    .line 31
    :try_start_0
    sget-object v1, Lcom/novagrab/net/CredStore;->inst:Lcom/novagrab/net/CredStore;

    if-nez v1, :cond_0

    new-instance v1, Lcom/novagrab/net/CredStore;

    invoke-direct {v1, p0}, Lcom/novagrab/net/CredStore;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/novagrab/net/CredStore;->inst:Lcom/novagrab/net/CredStore;

    .line 32
    :cond_0
    sget-object p0, Lcom/novagrab/net/CredStore;->inst:Lcom/novagrab/net/CredStore;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static putOrRemove(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p2, :cond_1

    .line 49
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    :cond_1
    :goto_0
    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :goto_1
    return-void
.end method


# virtual methods
.method public clearCreds()V
    .locals 1

    .line 54
    iget-object p0, p0, Lcom/novagrab/net/CredStore;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "cred_sessdata"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "cred_bili_jct"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "cred_dede_uid"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public creds()Lcom/novagrab/core/Creds;
    .locals 5

    .line 36
    new-instance v0, Lcom/novagrab/core/Creds;

    iget-object v1, p0, Lcom/novagrab/net/CredStore;->sp:Landroid/content/SharedPreferences;

    const-string v2, "cred_sessdata"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/net/CredStore;->sp:Landroid/content/SharedPreferences;

    const-string v4, "cred_bili_jct"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Lcom/novagrab/net/CredStore;->sp:Landroid/content/SharedPreferences;

    const-string v4, "cred_dede_uid"

    invoke-interface {p0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/novagrab/core/Creds;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public loggedIn()Z
    .locals 0

    .line 82
    invoke-virtual {p0}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result p0

    return p0
.end method

.method public logout(Landroid/content/Context;)V
    .locals 2

    .line 62
    invoke-virtual {p0}, Lcom/novagrab/net/CredStore;->clearCreds()V

    const/4 p0, 0x1

    .line 64
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    .line 65
    invoke-virtual {v0, p0}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    const/4 v1, 0x0

    .line 66
    invoke-virtual {v0, v1}, Landroid/webkit/CookieManager;->removeAllCookies(Landroid/webkit/ValueCallback;)V

    .line 67
    invoke-virtual {v0, v1}, Landroid/webkit/CookieManager;->removeSessionCookies(Landroid/webkit/ValueCallback;)V

    .line 68
    invoke-virtual {v0}, Landroid/webkit/CookieManager;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 70
    :catchall_0
    :try_start_1
    invoke-static {}, Landroid/webkit/WebStorage;->getInstance()Landroid/webkit/WebStorage;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebStorage;->deleteAllData()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 71
    :catchall_1
    :try_start_2
    invoke-static {p1}, Landroid/webkit/WebViewDatabase;->getInstance(Landroid/content/Context;)Landroid/webkit/WebViewDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebViewDatabase;->clearFormData()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 72
    :catchall_2
    :try_start_3
    invoke-static {p1}, Landroid/webkit/WebViewDatabase;->getInstance(Landroid/content/Context;)Landroid/webkit/WebViewDatabase;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebViewDatabase;->clearHttpAuthUsernamePassword()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 74
    :catchall_3
    :try_start_4
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 75
    invoke-virtual {v0, p0}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 76
    invoke-virtual {v0}, Landroid/webkit/WebView;->clearFormData()V

    .line 77
    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 78
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :catchall_4
    return-void
.end method

.method public save(Lcom/novagrab/core/Creds;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 41
    :cond_0
    iget-object p0, p0, Lcom/novagrab/net/CredStore;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "cred_sessdata"

    .line 42
    iget-object v1, p1, Lcom/novagrab/core/Creds;->sessdata:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/novagrab/net/CredStore;->putOrRemove(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "cred_bili_jct"

    .line 43
    iget-object v1, p1, Lcom/novagrab/core/Creds;->biliJct:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Lcom/novagrab/net/CredStore;->putOrRemove(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "cred_dede_uid"

    .line 44
    iget-object p1, p1, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    invoke-static {p0, v0, p1}, Lcom/novagrab/net/CredStore;->putOrRemove(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
