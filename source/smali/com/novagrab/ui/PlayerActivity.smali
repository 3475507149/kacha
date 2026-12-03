.class public Lcom/novagrab/ui/PlayerActivity;
.super Landroid/app/Activity;
.source "PlayerActivity.java"


# instance fields
.field private video:Landroid/widget/VideoView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/VideoView;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 25
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f040005

    .line 26
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->setContentView(I)V

    .line 27
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f030050

    .line 28
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/VideoView;

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    const p1, 0x7f030005

    .line 29
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 30
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 31
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "banner"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 32
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 33
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    .line 34
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    const p1, 0x7f03000e

    .line 36
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$1;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$1;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v0, :cond_2

    .line 39
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    .line 44
    :cond_1
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 45
    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Referer"

    const-string v2, "https://www.bilibili.com/"

    .line 46
    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    new-instance v1, Landroid/widget/MediaController;

    invoke-direct {v1, p0}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    .line 48
    iget-object v2, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v1, v2}, Landroid/widget/MediaController;->setAnchorView(Landroid/view/View;)V

    .line 49
    iget-object v2, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v2, v1}, Landroid/widget/VideoView;->setMediaController(Landroid/widget/MediaController;)V

    .line 50
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0, p1}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;Ljava/util/Map;)V

    .line 51
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$2;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$2;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 56
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$3;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$3;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "\u6ca1\u6709\u64ad\u653e\u5730\u5740"

    .line 40
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 41
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 71
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 72
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {p0}, Landroid/widget/VideoView;->pause()V

    :cond_0
    return-void
.end method
