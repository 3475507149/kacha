.class public Lcom/novagrab/ui/LoginActivity;
.super Landroid/app/Activity;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/ui/LoginActivity$ProgressBarShim;
    }
.end annotation


# static fields
.field private static final COOKIE_URL:Ljava/lang/String; = "https://www.bilibili.com"

.field public static final LOGIN_URL:Ljava/lang/String; = "https://passport.bilibili.com/login"

.field private static final POLL_MS:J = 0x2bcL


# instance fields
.field private captured:Z

.field private capturedCreds:Lcom/novagrab/core/Creds;

.field private final h:Landroid/os/Handler;

.field private loading:Lcom/novagrab/ui/LoginActivity$ProgressBarShim;

.field private final poll:Ljava/lang/Runnable;

.field private state:Landroid/widget/TextView;

.field private web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 25
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/novagrab/ui/LoginActivity;->h:Landroid/os/Handler;

    .line 36
    sget-object v0, Lcom/novagrab/core/Creds;->EMPTY:Lcom/novagrab/core/Creds;

    iput-object v0, p0, Lcom/novagrab/ui/LoginActivity;->capturedCreds:Lcom/novagrab/core/Creds;

    .line 45
    new-instance v0, Lcom/novagrab/ui/LoginActivity$1;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/LoginActivity$1;-><init>(Lcom/novagrab/ui/LoginActivity;)V

    iput-object v0, p0, Lcom/novagrab/ui/LoginActivity;->poll:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/LoginActivity;)Z
    .locals 0

    .line 25
    iget-boolean p0, p0, Lcom/novagrab/ui/LoginActivity;->captured:Z

    return p0
.end method

.method static synthetic access$100(Lcom/novagrab/ui/LoginActivity;Z)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/novagrab/ui/LoginActivity;->tryCapture(Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/novagrab/ui/LoginActivity;)Landroid/os/Handler;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/novagrab/ui/LoginActivity;)Lcom/novagrab/ui/LoginActivity$ProgressBarShim;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity;->loading:Lcom/novagrab/ui/LoginActivity$ProgressBarShim;

    return-object p0
.end method

.method private readCreds()Lcom/novagrab/core/Creds;
    .locals 3

    .line 128
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    const-string v1, "https://www.bilibili.com"

    .line 129
    invoke-virtual {v0, v1}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 130
    invoke-static {v1}, Lcom/novagrab/core/Creds;->parseCookieHeader(Ljava/lang/String;)Lcom/novagrab/core/Creds;

    move-result-object v1

    .line 131
    invoke-virtual {v1}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 133
    :cond_0
    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    const-string v2, "bilibili.com"

    .line 134
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 135
    invoke-virtual {v0, p0}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Creds;->parseCookieHeader(Ljava/lang/String;)Lcom/novagrab/core/Creds;

    move-result-object p0

    .line 136
    invoke-virtual {p0}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    return-object v1

    .line 140
    :catchall_0
    sget-object p0, Lcom/novagrab/core/Creds;->EMPTY:Lcom/novagrab/core/Creds;

    return-object p0
.end method

.method private tryCapture(Z)V
    .locals 3

    .line 100
    iget-boolean v0, p0, Lcom/novagrab/ui/LoginActivity;->captured:Z

    if-eqz v0, :cond_0

    return-void

    .line 101
    :cond_0
    invoke-direct {p0}, Lcom/novagrab/ui/LoginActivity;->readCreds()Lcom/novagrab/core/Creds;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p1, 0x1

    .line 103
    iput-boolean p1, p0, Lcom/novagrab/ui/LoginActivity;->captured:Z

    .line 104
    iput-object v0, p0, Lcom/novagrab/ui/LoginActivity;->capturedCreds:Lcom/novagrab/core/Creds;

    .line 105
    invoke-static {p0}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/novagrab/net/CredStore;->save(Lcom/novagrab/core/Creds;)V

    .line 106
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/CookieManager;->flush()V

    .line 107
    iget-object p1, p0, Lcom/novagrab/ui/LoginActivity;->state:Landroid/widget/TextView;

    const-string v1, "\u767b\u5f55\u6210\u529f"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v1, "status"

    .line 109
    invoke-virtual {v0}, Lcom/novagrab/core/Creds;->status()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, -0x1

    .line 110
    invoke-virtual {p0, v1, p1}, Lcom/novagrab/ui/LoginActivity;->setResult(ILandroid/content/Intent;)V

    .line 111
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u767b\u5f55"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/novagrab/core/Creds;->hasUserId()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\uff1aUID "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 112
    invoke-virtual {p0}, Lcom/novagrab/ui/LoginActivity;->finish()V

    return-void

    :cond_2
    if-eqz p1, :cond_3

    .line 116
    iget-object p1, p0, Lcom/novagrab/ui/LoginActivity;->state:Landroid/widget/TextView;

    const-string v0, "\u8fd8\u6ca1\u8bfb\u5230\u767b\u5f55\u6001"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 118
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u9875\u9762\u91cc\u53ef\u80fd\u8fd8\u6ca1\u8d70\u5b8c\u767b\u5f55\uff08\u626b\u7801\u786e\u8ba4\u540e\u4f1a\u8df3\u4e00\u6b21\u9875\uff09\uff0c\u4e5f\u53ef\u80fd\u767b\u5f55\u6ca1\u6210\u529f\u3002\n\n\u53ef\u4ee5\u7a0d\u7b49\u4e00\u79d2\u518d\u70b9\uff0c\u6216\u8005\u56de\u9875\u9762\u91cd\u65b0\u767b\u5f55\u3002\u8fd9\u91cc\u4e0d\u4f1a\u66ff\u4f60\u53bb\u731c\u6216\u7ed5\u8fc7\u9a8c\u8bc1\u3002"

    .line 119
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u7ee7\u7eed\u7b49"

    const/4 v0, 0x0

    .line 121
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 122
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_3
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 148
    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    .line 150
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 54
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f040002

    .line 55
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/LoginActivity;->setContentView(I)V

    const p1, 0x7f030043

    .line 56
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/LoginActivity;->state:Landroid/widget/TextView;

    .line 57
    new-instance p1, Lcom/novagrab/ui/LoginActivity$ProgressBarShim;

    const v0, 0x7f03002e

    invoke-virtual {p0, v0}, Lcom/novagrab/ui/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/novagrab/ui/LoginActivity$ProgressBarShim;-><init>(Lcom/novagrab/ui/LoginActivity;Landroid/view/View;)V

    iput-object p1, p0, Lcom/novagrab/ui/LoginActivity;->loading:Lcom/novagrab/ui/LoginActivity$ProgressBarShim;

    const p1, 0x7f030051

    .line 58
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    iput-object p1, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    .line 60
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v0, 0x1

    .line 61
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 62
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 63
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 64
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 65
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 66
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    const/4 v1, 0x0

    .line 67
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 68
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p1

    .line 69
    invoke-virtual {p1, v0}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 70
    iget-object v1, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, v1, v0}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 72
    iget-object p1, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lcom/novagrab/ui/LoginActivity$2;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/LoginActivity$2;-><init>(Lcom/novagrab/ui/LoginActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 82
    iget-object p1, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Landroid/webkit/WebChromeClient;

    invoke-direct {v0}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    const p1, 0x7f03000a

    .line 84
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/LoginActivity$3;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/LoginActivity$3;-><init>(Lcom/novagrab/ui/LoginActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f030014

    .line 87
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/LoginActivity$4;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/LoginActivity$4;-><init>(Lcom/novagrab/ui/LoginActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    iget-object p1, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    const-string v0, "https://passport.bilibili.com/login"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 92
    iget-object p1, p0, Lcom/novagrab/ui/LoginActivity;->h:Landroid/os/Handler;

    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity;->poll:Ljava/lang/Runnable;

    const-wide/16 v0, 0x2bc

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 155
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 156
    iget-object v0, p0, Lcom/novagrab/ui/LoginActivity;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/LoginActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 157
    iget-object v0, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 158
    new-instance v1, Landroid/webkit/WebViewClient;

    invoke-direct {v1}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 159
    iget-object v0, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    .line 160
    iput-object v0, p0, Lcom/novagrab/ui/LoginActivity;->web:Landroid/webkit/WebView;

    :cond_0
    return-void
.end method

.method public result()Lcom/novagrab/core/Creds;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity;->capturedCreds:Lcom/novagrab/core/Creds;

    return-object p0
.end method
