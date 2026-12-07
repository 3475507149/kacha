.class public Lcom/novagrab/ui/DetailActivity;
.super Landroid/app/Activity;
.source "DetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/ui/DetailActivity$SimpleWatcher;
    }
.end annotation


# instance fields
.field private active:Lcom/novagrab/dl/Downloader;

.field private audioBox:Landroid/widget/LinearLayout;

.field private final audioDetailViews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final audioNameViews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final audioProbes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/novagrab/core/AudioProbe;",
            ">;"
        }
    .end annotation
.end field

.field private audioRow:Landroid/widget/TextView;

.field private author:Landroid/widget/TextView;

.field private authorSub:Landroid/widget/TextView;

.field private btnAuthor:Landroid/widget/Button;

.field private btnCancel:Landroid/widget/Button;

.field private btnCover:Landroid/widget/Button;

.field private btnDmAss:Landroid/widget/Button;

.field private btnDmXml:Landroid/widget/Button;

.field private btnDownload:Landroid/widget/Button;

.field private btnPause:Landroid/widget/Button;

.field private btnPlay:Landroid/widget/Button;

.field private cover:Landroid/widget/ImageView;

.field private desc:Landroid/widget/TextView;

.field private descExpanded:Z

.field private descToggle:Landroid/widget/TextView;

.field private dmBatches:I

.field private dmExpanded:Z

.field private dmItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/Danmaku;",
            ">;"
        }
    .end annotation
.end field

.field private dmSummary:Landroid/widget/TextView;

.field private filename:Landroid/widget/EditText;

.field private footer:Landroid/widget/TextView;

.field private hotBox:Landroid/widget/LinearLayout;

.field private input:Ljava/lang/String;

.field private lastUri:Landroid/net/Uri;

.field private nameDirty:Z

.field private onlyAudio:Landroid/widget/CheckBox;

.field private pgBar:Landroid/widget/ProgressBar;

.field private pgDetail:Landroid/widget/TextView;

.field private pgPhase:Landroid/widget/TextView;

.field private progressBox:Landroid/widget/LinearLayout;

.field private qualityBox:Landroid/widget/LinearLayout;

.field private qualityNote:Landroid/widget/TextView;

.field private result:Lcom/novagrab/core/GrabResult;

.field private savePath:Landroid/widget/TextView;

.field private selected:Lcom/novagrab/core/Quality;

.field private selectedAudio:Lcom/novagrab/core/Quality;

.field private sessionNote:Landroid/widget/TextView;

.field private stat:Landroid/widget/TextView;

.field private title:Landroid/widget/TextView;

.field private tracks:Lcom/novagrab/core/Tracks;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 74
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->audioNameViews:Ljava/util/Map;

    .line 75
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->audioDetailViews:Ljava/util/Map;

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->audioProbes:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/DetailActivity;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/novagrab/ui/DetailActivity;->descExpanded:Z

    return p0
.end method

.method static synthetic access$002(Lcom/novagrab/ui/DetailActivity;Z)Z
    .locals 0

    .line 53
    iput-boolean p1, p0, Lcom/novagrab/ui/DetailActivity;->descExpanded:Z

    return p1
.end method

.method static synthetic access$100(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->desc:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->showCoverDialog()V

    return-void
.end method

.method static synthetic access$1102(Lcom/novagrab/ui/DetailActivity;Z)Z
    .locals 0

    .line 53
    iput-boolean p1, p0, Lcom/novagrab/ui/DetailActivity;->nameDirty:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->updateSavePath()V

    return-void
.end method

.method static synthetic access$1300(Lcom/novagrab/ui/DetailActivity;)Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->input:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/novagrab/ui/DetailActivity;)Lcom/novagrab/core/GrabResult;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/GrabResult;)Lcom/novagrab/core/GrabResult;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->render()V

    return-void
.end method

.method static synthetic access$1600(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/GrabException;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/novagrab/ui/DetailActivity;->showError(Lcom/novagrab/core/GrabException;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->reparse()V

    return-void
.end method

.method static synthetic access$1800(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/VideoInfo;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/novagrab/ui/DetailActivity;->openAuthor(Lcom/novagrab/core/VideoInfo;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/novagrab/ui/DetailActivity;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/novagrab/ui/DetailActivity;->dmExpanded:Z

    return p0
.end method

.method static synthetic access$1902(Lcom/novagrab/ui/DetailActivity;Z)Z
    .locals 0

    .line 53
    iput-boolean p1, p0, Lcom/novagrab/ui/DetailActivity;->dmExpanded:Z

    return p1
.end method

.method static synthetic access$200(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->descToggle:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2002(Lcom/novagrab/ui/DetailActivity;I)I
    .locals 0

    .line 53
    iput p1, p0, Lcom/novagrab/ui/DetailActivity;->dmBatches:I

    return p1
.end method

.method static synthetic access$2008(Lcom/novagrab/ui/DetailActivity;)I
    .locals 2

    .line 53
    iget v0, p0, Lcom/novagrab/ui/DetailActivity;->dmBatches:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/novagrab/ui/DetailActivity;->dmBatches:I

    return v0
.end method

.method static synthetic access$2100(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->renderDmList()V

    return-void
.end method

.method static synthetic access$2200(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/Quality;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/novagrab/ui/DetailActivity;->select(Lcom/novagrab/core/Quality;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/Quality;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/novagrab/ui/DetailActivity;->downloadAudioOnly(Lcom/novagrab/core/Quality;)V

    return-void
.end method

.method static synthetic access$2400(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/Quality;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/novagrab/ui/DetailActivity;->selectAudio(Lcom/novagrab/core/Quality;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/novagrab/ui/DetailActivity;)Ljava/util/Map;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->audioProbes:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/novagrab/ui/DetailActivity;)Ljava/util/Map;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->audioNameViews:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/novagrab/ui/DetailActivity;)Ljava/util/Map;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->audioDetailViews:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/dl/Downloader;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/novagrab/ui/DetailActivity;->renderProgress(Lcom/novagrab/dl/Downloader;)V

    return-void
.end method

.method static synthetic access$2902(Lcom/novagrab/ui/DetailActivity;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity;->lastUri:Landroid/net/Uri;

    return-object p1
.end method

.method static synthetic access$3000(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->btnDownload:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$3100(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->pgBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->pgPhase:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/TextView;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->pgDetail:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3400(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->btnPause:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$3500(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->btnCancel:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$3600(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->progressBox:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$3700(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/Button;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->btnCover:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$400(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->downloadCover()V

    return-void
.end method

.method static synthetic access$500(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->play()V

    return-void
.end method

.method static synthetic access$600(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->startDownload()V

    return-void
.end method

.method static synthetic access$700(Lcom/novagrab/ui/DetailActivity;Z)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/novagrab/ui/DetailActivity;->exportDanmaku(Z)V

    return-void
.end method

.method static synthetic access$800(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->togglePause()V

    return-void
.end method

.method static synthetic access$900(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->cancelDownload()V

    return-void
.end method

.method private audioItemView(Lcom/novagrab/core/Quality;)Landroid/view/View;
    .locals 11

    .line 439
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 440
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 441
    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, 0x7f010008

    const v5, 0x7f010003

    const/high16 v6, 0x3f800000    # 1.0f

    .line 442
    invoke-static {p0, v3, v5, v4, v6}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 443
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v7, -0x2

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 445
    invoke-static {p0, v5}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 446
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 447
    invoke-virtual {p1}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 449
    invoke-static {p0}, Lcom/novagrab/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 450
    iget-object v5, p0, Lcom/novagrab/ui/DetailActivity;->audioProbes:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/novagrab/core/AudioProbe;

    invoke-virtual {p1, v5}, Lcom/novagrab/core/Quality;->audioTitle(Lcom/novagrab/core/AudioProbe;)Ljava/lang/String;

    move-result-object v5

    const v8, 0x7f01000a

    invoke-static {p0, v5, v2, v8}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 451
    invoke-virtual {v2}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v5

    const/4 v8, 0x1

    invoke-virtual {v2, v5, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 452
    iget-object v5, p0, Lcom/novagrab/ui/DetailActivity;->audioProbes:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/novagrab/core/AudioProbe;

    invoke-virtual {p1, v5}, Lcom/novagrab/core/Quality;->audioSubtitle(Lcom/novagrab/core/AudioProbe;)Ljava/lang/String;

    move-result-object v5

    const v9, 0x7f01000b

    invoke-static {p0, v5, v4, v9}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v9, 0x40800000    # 4.0f

    .line 453
    invoke-static {p0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v5, v1, v9, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 454
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 455
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 456
    iget-object v9, p0, Lcom/novagrab/ui/DetailActivity;->audioNameViews:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->audioDetailViews:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v2, v9, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Lcom/novagrab/dl/AudioFmt;->downloadLabel()Ljava/lang/String;

    move-result-object v2

    const v5, 0x7f010004

    .line 459
    invoke-static {p0, v2, v4, v5}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 460
    invoke-virtual {v2}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, v4, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 461
    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v5, v8, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 462
    new-instance v4, Lcom/novagrab/ui/DetailActivity$17;

    invoke-direct {v4, p0, p1}, Lcom/novagrab/ui/DetailActivity$17;-><init>(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/Quality;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 466
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v1, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 468
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 469
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 470
    new-instance v1, Lcom/novagrab/ui/DetailActivity$18;

    invoke-direct {v1, p0, p1}, Lcom/novagrab/ui/DetailActivity$18;-><init>(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/Quality;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private audioLineText(Lcom/novagrab/core/Quality;)Ljava/lang/String;
    .locals 0

    .line 417
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/novagrab/core/Tracks;->audioLineFor(Lcom/novagrab/core/Quality;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

# 切换分集：拼一个 ?p=N 的链接，写回 input 再重新解析
.method public kachaPage(I)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    if-nez v0, :kacha_skip

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    if-nez v0, :kacha_skip

    iget-object v1, v0, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    if-eqz v1, :kacha_skip

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :kacha_skip

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://www.bilibili.com/video/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "?p="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->input:Ljava/lang/String;

    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->reparse()V
    :kacha_skip
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    return-void
.end method

.method private bind()V
    .locals 4

    const v0, 0x7f030024

    .line 99
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->cover:Landroid/widget/ImageView;

    const v0, 0x7f03004d

    .line 100
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->title:Landroid/widget/TextView;

    const v0, 0x7f030002

    .line 101
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->author:Landroid/widget/TextView;

    const v0, 0x7f030003

    .line 102
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->authorSub:Landroid/widget/TextView;

    const v0, 0x7f030042

    .line 103
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->stat:Landroid/widget/TextView;

    const v0, 0x7f030027

    .line 104
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->desc:Landroid/widget/TextView;

    const v0, 0x7f030028

    .line 105
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->descToggle:Landroid/widget/TextView;

    const v0, 0x7f030041

    .line 106
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->sessionNote:Landroid/widget/TextView;

    const v0, 0x7f030026

    .line 107
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->dmSummary:Landroid/widget/TextView;

    const v0, 0x7f03003d

    .line 108
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->qualityNote:Landroid/widget/TextView;

    const v0, 0x7f030040

    .line 109
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->savePath:Landroid/widget/TextView;

    const v0, 0x7f03002b

    .line 110
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->footer:Landroid/widget/TextView;

    const v0, 0x7f03003a

    .line 111
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->pgPhase:Landroid/widget/TextView;

    const v0, 0x7f030039

    .line 112
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->pgDetail:Landroid/widget/TextView;

    const v0, 0x7f030038

    .line 113
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->pgBar:Landroid/widget/ProgressBar;

    const v0, 0x7f030001

    .line 114
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->audioRow:Landroid/widget/TextView;

    const v0, 0x7f030007

    .line 115
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnAuthor:Landroid/widget/Button;

    const v0, 0x7f030013

    .line 116
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDmXml:Landroid/widget/Button;

    const v0, 0x7f030012

    .line 117
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDmAss:Landroid/widget/Button;

    const v0, 0x7f03001c

    .line 118
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnPlay:Landroid/widget/Button;

    const v0, 0x7f030015

    .line 119
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDownload:Landroid/widget/Button;

    const v0, 0x7f030011

    .line 120
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/novagrab/ui/DetailActivity;->btnCover:Landroid/widget/Button;

    const v1, 0x7f03001b

    .line 121
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/novagrab/ui/DetailActivity;->btnPause:Landroid/widget/Button;

    const v1, 0x7f03000a

    .line 122
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    iput-object v1, p0, Lcom/novagrab/ui/DetailActivity;->btnCancel:Landroid/widget/Button;

    const v1, 0x7f03003c

    .line 123
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/novagrab/ui/DetailActivity;->qualityBox:Landroid/widget/LinearLayout;

    const/high16 v1, 0x7f030000

    .line 124
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/novagrab/ui/DetailActivity;->audioBox:Landroid/widget/LinearLayout;

    const v1, 0x7f03002c

    .line 125
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/novagrab/ui/DetailActivity;->hotBox:Landroid/widget/LinearLayout;

    const v1, 0x7f03003b

    .line 126
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/novagrab/ui/DetailActivity;->progressBox:Landroid/widget/LinearLayout;

    const v1, 0x7f03002a

    .line 127
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/novagrab/ui/DetailActivity;->filename:Landroid/widget/EditText;

    const v1, 0x7f030035

    .line 128
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    iput-object v1, p0, Lcom/novagrab/ui/DetailActivity;->onlyAudio:Landroid/widget/CheckBox;

    .line 130
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->descToggle:Landroid/widget/TextView;

    new-instance v2, Lcom/novagrab/ui/DetailActivity$1;

    invoke-direct {v2, p0}, Lcom/novagrab/ui/DetailActivity$1;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->filename:Landroid/widget/EditText;

    new-instance v2, Lcom/novagrab/ui/DetailActivity$SimpleWatcher;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/novagrab/ui/DetailActivity$SimpleWatcher;-><init>(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/ui/DetailActivity$1;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 138
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/DetailActivity$2;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$2;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnPlay:Landroid/widget/Button;

    new-instance v1, Lcom/novagrab/ui/DetailActivity$3;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$3;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDownload:Landroid/widget/Button;

    new-instance v1, Lcom/novagrab/ui/DetailActivity$4;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$4;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDmXml:Landroid/widget/Button;

    new-instance v1, Lcom/novagrab/ui/DetailActivity$5;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$5;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDmAss:Landroid/widget/Button;

    new-instance v1, Lcom/novagrab/ui/DetailActivity$6;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$6;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnPause:Landroid/widget/Button;

    new-instance v1, Lcom/novagrab/ui/DetailActivity$7;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$7;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnCancel:Landroid/widget/Button;

    new-instance v1, Lcom/novagrab/ui/DetailActivity$8;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$8;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->cover:Landroid/widget/ImageView;

    new-instance v1, Lcom/novagrab/ui/DetailActivity$9;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$9;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private cancelDownload()V
    .locals 2

    .line 714
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 715
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->cancel()V

    .line 716
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDownload:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 718
    :cond_0
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->progressBox:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private currentBase()Ljava/lang/String;
    .locals 2

    .line 588
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->filename:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/Naming;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 589
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v0, v0, Lcom/novagrab/core/VideoInfo;->title:Ljava/lang/String;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object p0, p0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object p0, p0, Lcom/novagrab/core/VideoInfo;->authorName:Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, p0, v1}, Lcom/novagrab/core/Naming;->defaultBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method private cycleAudio()V
    .locals 3

    .line 570
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 574
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-object v0, v0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->selectedAudio:Lcom/novagrab/core/Quality;

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 575
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-object v1, v1, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    add-int/lit8 v0, v0, 0x1

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-object v2, v2, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v0, v2

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/novagrab/core/Quality;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->selectedAudio:Lcom/novagrab/core/Quality;

    .line 576
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->updateAudioRow()V

    return-void

    :cond_1
    :goto_0
    const-string v0, "\u53ea\u6709\u4e00\u6761\u97f3\u8f68"

    .line 571
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private dmRow(Lcom/novagrab/core/Danmaku;I)Landroid/view/View;
    .locals 5

    .line 329
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 330
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v0, 0x41400000    # 12.0f

    .line 331
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p2, v1, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, 0x7f010008

    const v2, 0x7f010003

    const/high16 v3, 0x3f800000    # 1.0f

    .line 332
    invoke-static {p0, v1, v2, v0, v3}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 333
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 335
    invoke-static {p0, v1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 336
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 338
    iget-object v0, p1, Lcom/novagrab/core/Danmaku;->text:Ljava/lang/String;

    const/high16 v1, 0x41500000    # 13.0f

    const v2, 0x7f01000a

    invoke-static {p0, v0, v1, v2}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    .line 339
    invoke-static {p0, v1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 340
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 342
    iget-wide v0, p1, Lcom/novagrab/core/Danmaku;->time:D

    invoke-static {v0, v1}, Lcom/novagrab/core/DmTime;->line(D)Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x41300000    # 11.0f

    const v1, 0x7f010004

    invoke-static {p0, p1, v0, v1}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40400000    # 3.0f

    .line 343
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 344
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p2
.end method

.method private downloadAudioOnly(Lcom/novagrab/core/Quality;)V
    .locals 1

    .line 539
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "\u5148\u7b49\u5f53\u524d\u4e0b\u8f7d\u7ed3\u675f\u6216\u53d6\u6d88"

    .line 540
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 543
    :cond_0
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity;->selectedAudio:Lcom/novagrab/core/Quality;

    .line 544
    iget-object p1, p0, Lcom/novagrab/ui/DetailActivity;->onlyAudio:Landroid/widget/CheckBox;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 545
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->refreshAudioStyles()V

    .line 546
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->updateSavePath()V

    .line 547
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->startDownload()V

    return-void
.end method

.method private downloadCover()V
    .locals 3

    .line 724
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v0, v0, Lcom/novagrab/core/VideoInfo;->coverUrl:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 725
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 729
    :cond_0
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->btnCover:Landroid/widget/Button;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    const-string v1, "\u6b63\u5728\u4e0b\u8f7d\u5c01\u9762\u2026"

    .line 730
    invoke-static {p0, v1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 731
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/DetailActivity$21;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/DetailActivity$21;-><init>(Lcom/novagrab/ui/DetailActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    :goto_0
    const-string v0, "\u6ca1\u6709\u5c01\u9762\u5730\u5740"

    .line 726
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private exportDanmaku(Z)V
    .locals 3

    .line 801
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->danmaku:Lcom/novagrab/core/DanmakuSet;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->danmaku:Lcom/novagrab/core/DanmakuSet;

    invoke-virtual {v0}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "\u6b63\u5728\u5bfc\u51fa\u2026"

    .line 805
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 806
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v1, v1, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v1, v1, Lcom/novagrab/core/VideoInfo;->title:Ljava/lang/String;

    const-string v2, "danmaku"

    invoke-static {v1, v2}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/Naming;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u5f39\u5e55"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 807
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/DetailActivity$24;

    invoke-direct {v2, p0, p1, v0}, Lcom/novagrab/ui/DetailActivity$24;-><init>(Lcom/novagrab/ui/DetailActivity;ZLjava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    :goto_0
    const-string p1, "\u6ca1\u6709\u5f39\u5e55\u53ef\u5bfc\u51fa"

    .line 802
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private fixDesc()V
    .locals 3

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->desc:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v2, 0x8

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->descToggle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private openAuthor(Lcom/novagrab/core/VideoInfo;)V
    .locals 3

    .line 551
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/novagrab/ui/AuthorActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "mid"

    .line 552
    iget-object v2, p1, Lcom/novagrab/core/VideoInfo;->authorId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "name"

    .line 553
    iget-object v2, p1, Lcom/novagrab/core/VideoInfo;->authorName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "bvid"

    .line 554
    iget-object v2, p1, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "aid"

    .line 555
    iget-object v2, p1, Lcom/novagrab/core/VideoInfo;->aid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 556
    iget-object v1, p1, Lcom/novagrab/core/VideoInfo;->authorAvatar:Ljava/lang/String;

    const-string v2, "face"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 557
    iget-object p1, p1, Lcom/novagrab/core/VideoInfo;->authorAvatar:Ljava/lang/String;

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 558
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private openUrl(Ljava/lang/String;)V
    .locals 2

    .line 836
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/novagrab/ui/DetailActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "\u6ca1\u6709\u80fd\u6253\u5f00\u94fe\u63a5\u7684\u5e94\u7528"

    .line 838
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private play()V
    .locals 4

    .line 596
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->selected:Lcom/novagrab/core/Quality;

    if-nez v0, :cond_0

    return-void

    .line 597
    :cond_0
    iget-object v0, v0, Lcom/novagrab/core/Quality;->url:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 598
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 603
    :cond_1
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->selected:Lcom/novagrab/core/Quality;

    iget-boolean v1, v1, Lcom/novagrab/core/Quality;->dash:Z

    if-eqz v1, :cond_2

    const-string v1, "\u5f53\u524d\u64ad\u653e\u7684\u662f DASH \u89c6\u9891\u8f68\uff08\u65e0\u58f0\uff09\u3002\u8981\u5e26\u58f0\u97f3\u8bf7\u770b\u300c\u4e0b\u8f7d\u300d\u540e\u64ad\u653e\u5408\u5e76\u6587\u4ef6\uff0c\u6216\u6539\u9009\u5355\u6587\u4ef6\u6863\u4f4d\u3002"

    goto :goto_0

    :cond_2
    const-string v1, ""

    .line 606
    :goto_0
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "url"

    .line 607
    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 608
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v0, v0, Lcom/novagrab/core/VideoInfo;->title:Ljava/lang/String;

    const-string v3, "title"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "banner"

    .line 609
    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 610
    invoke-virtual {p0, v2}, Lcom/novagrab/ui/DetailActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_3
    :goto_1
    const-string v0, "\u8fd9\u4e00\u6863\u6ca1\u6709\u76f4\u63a5\u5730\u5740"

    .line 599
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private probeAudioRates()V
    .locals 4

    .line 506
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    if-nez v0, :cond_0

    return-void

    .line 507
    :cond_0
    iget-object v0, v0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/novagrab/core/Quality;

    .line 508
    iget-object v2, v1, Lcom/novagrab/core/Quality;->url:Ljava/lang/String;

    if-eqz v2, :cond_1

    iget-object v2, v1, Lcom/novagrab/core/Quality;->url:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    .line 509
    :cond_2
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v2

    new-instance v3, Lcom/novagrab/ui/DetailActivity$19;

    invoke-direct {v3, p0, v1}, Lcom/novagrab/ui/DetailActivity$19;-><init>(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/Quality;)V

    invoke-virtual {v2, v3}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private qualityRow(Lcom/novagrab/core/Quality;)Landroid/view/View;
    .locals 7

    .line 375
    invoke-static {p0}, Lcom/novagrab/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41600000    # 14.0f

    .line 376
    invoke-static {p0, v1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v2, 0x7f010003

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x7f010008

    .line 377
    invoke-static {p0, v5, v2, v3, v4}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 378
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 380
    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 381
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    iget-object v2, p1, Lcom/novagrab/core/Quality;->label:Ljava/lang/String;

    const v4, 0x7f01000a

    invoke-static {p0, v2, v1, v4}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 384
    invoke-virtual {v1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 385
    invoke-virtual {p1}, Lcom/novagrab/core/Quality;->subtitle()Ljava/lang/String;

    move-result-object v2

    const v4, 0x7f01000b

    invoke-static {p0, v2, v3, v4}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x40800000    # 4.0f

    .line 386
    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v5, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 387
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 388
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 389
    invoke-direct {p0, p1}, Lcom/novagrab/ui/DetailActivity;->audioLineText(Lcom/novagrab/core/Quality;)Ljava/lang/String;

    move-result-object v1

    .line 390
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    if-eqz v2, :cond_0

    iget-object v2, v2, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, 0x7f01000d

    goto :goto_0

    :cond_0
    const v2, 0x7f010004

    .line 389
    :goto_0
    invoke-static {p0, v1, v3, v2}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 391
    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v6, v2, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 392
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 393
    invoke-virtual {p1}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 394
    new-instance v1, Lcom/novagrab/ui/DetailActivity$16;

    invoke-direct {v1, p0, p1}, Lcom/novagrab/ui/DetailActivity$16;-><init>(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/Quality;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private refreshAudioStyles()V
    .locals 7

    .line 495
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    .line 496
    :goto_0
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->audioBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 497
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->audioBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 498
    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity;->selectedAudio:Lcom/novagrab/core/Quality;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    move v3, v0

    :goto_1
    if-eqz v3, :cond_2

    const v4, 0x7f010007

    goto :goto_2

    :cond_2
    const v4, 0x7f010008

    :goto_2
    if-eqz v3, :cond_3

    const v5, 0x7f010004

    goto :goto_3

    :cond_3
    const v5, 0x7f010003

    :goto_3
    if-eqz v3, :cond_4

    const/high16 v3, 0x40000000    # 2.0f

    goto :goto_4

    :cond_4
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_4
    const/high16 v6, 0x41400000    # 12.0f

    .line 499
    invoke-static {p0, v4, v5, v6, v3}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method private render()V
    .locals 11

    invoke-static {p0}, Lcom/novagrab/ui/PartRow;->attach(Landroid/app/Activity;)V

    invoke-static {p0}, Lcom/kacha/dest/Hook;->attach(Landroid/app/Activity;)V

    .line 215
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    .line 216
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->title:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/novagrab/core/VideoInfo;->title:Ljava/lang/String;

    const-string v3, "(\u65e0\u6807\u9898)"

    invoke-static {v2, v3}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 217
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->author:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/novagrab/core/VideoInfo;->authorName:Ljava/lang/String;

    const-string v3, "\u672a\u77e5\u4f5c\u8005"

    invoke-static {v2, v3}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 218
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/novagrab/core/VideoInfo;->platform:Lcom/novagrab/core/Platform;

    iget-object v2, v2, Lcom/novagrab/core/Platform;->cn:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 219
    iget-object v2, v0, Lcom/novagrab/core/VideoInfo;->authorId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, " \u00b7 UID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/novagrab/core/VideoInfo;->authorId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    :cond_0
    iget-object v2, v0, Lcom/novagrab/core/VideoInfo;->pages:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, " \u00b7 "

    const/4 v4, 0x1

    if-le v2, v4, :cond_1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/novagrab/core/VideoInfo;->pageIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x2f

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/novagrab/core/VideoInfo;->pageCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " P"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    :cond_1
    iget-object v2, v0, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/novagrab/core/VideoInfo;->bvid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    :cond_2
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->authorSub:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    iget-object v1, v0, Lcom/novagrab/core/VideoInfo;->authorName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/novagrab/core/VideoInfo;->authorId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 225
    :cond_3
    iget-object v1, v0, Lcom/novagrab/core/VideoInfo;->authorId:Ljava/lang/String;

    invoke-static {v1}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v1

    .line 226
    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity;->btnAuthor:Landroid/widget/Button;

    const-string v5, "\u4f5c\u8005\u4e3b\u9875"

    if-eqz v1, :cond_4

    move-object v1, v5

    goto :goto_0

    :cond_4
    const-string v1, "\u4f5c\u8005 UID \u7f3a\u5931\uff08\u770b\u8bca\u65ad\uff09"

    :goto_0
    invoke-virtual {v3, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 227
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->btnAuthor:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 228
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->btnAuthor:Landroid/widget/Button;

    invoke-virtual {v1, v5}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 229
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->btnAuthor:Landroid/widget/Button;

    new-instance v3, Lcom/novagrab/ui/DetailActivity$13;

    invoke-direct {v3, p0, v0}, Lcom/novagrab/ui/DetailActivity$13;-><init>(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/VideoInfo;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 234
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 235
    iget-wide v5, v0, Lcom/novagrab/core/VideoInfo;->playCount:J

    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    const-string v5, "   "

    if-ltz v3, :cond_6

    const-string v3, "\u64ad\u653e "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v9, v0, Lcom/novagrab/core/VideoInfo;->playCount:J

    invoke-static {v9, v10}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    :cond_6
    iget-wide v9, v0, Lcom/novagrab/core/VideoInfo;->danmakuCount:J

    cmp-long v3, v9, v7

    if-ltz v3, :cond_7

    const-string v3, "\u5f39\u5e55 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v9, v0, Lcom/novagrab/core/VideoInfo;->danmakuCount:J

    invoke-static {v9, v10}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    :cond_7
    iget-wide v9, v0, Lcom/novagrab/core/VideoInfo;->likeCount:J

    cmp-long v3, v9, v7

    if-ltz v3, :cond_8

    const-string v3, "\u70b9\u8d5e "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v9, v0, Lcom/novagrab/core/VideoInfo;->likeCount:J

    invoke-static {v9, v10}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    :cond_8
    iget-wide v9, v0, Lcom/novagrab/core/VideoInfo;->replyCount:J

    cmp-long v3, v9, v7

    if-ltz v3, :cond_9

    const-string v3, "\u8bc4\u8bba "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v9, v0, Lcom/novagrab/core/VideoInfo;->replyCount:J

    invoke-static {v9, v10}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 239
    :cond_9
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const-string v6, "\n"

    if-lez v3, :cond_a

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    :cond_a
    iget v3, v0, Lcom/novagrab/core/VideoInfo;->durationSec:I

    if-lez v3, :cond_b

    const-string v3, "\u65f6\u957f "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/novagrab/core/VideoInfo;->durationText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    :cond_b
    iget-wide v9, v0, Lcom/novagrab/core/VideoInfo;->pubdate:J

    cmp-long v3, v9, v7

    if-lez v3, :cond_c

    const-string v3, "\u53d1\u5e03 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v0, Lcom/novagrab/core/VideoInfo;->pubdate:J

    invoke-static {v7, v8}, Lcom/novagrab/core/Formats;->date(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    :cond_c
    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity;->stat:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->desc:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/novagrab/core/VideoInfo;->desc:Ljava/lang/String;

    invoke-static {v3}, Lcom/novagrab/ui/Ui;->realText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->fixDesc()V

    .line 245
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->desc:Landroid/widget/TextView;

    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 246
    iget-object v1, v0, Lcom/novagrab/core/VideoInfo;->desc:Ljava/lang/String;

    if-eqz v1, :cond_d

    iget-object v1, v0, Lcom/novagrab/core/VideoInfo;->desc:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x5a

    if-le v1, v3, :cond_d

    goto :goto_1

    :cond_d
    move v4, v2

    .line 247
    :goto_1
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->descToggle:Landroid/widget/TextView;

    if-eqz v4, :cond_e

    goto :goto_2

    :cond_e
    const/16 v2, 0x8

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 249
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->cover:Landroid/widget/ImageView;

    iget-object v2, v0, Lcom/novagrab/core/VideoInfo;->coverUrl:Ljava/lang/String;

    const/high16 v3, 0x44200000    # 640.0f

    invoke-static {p0, v3}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/novagrab/ui/ImageLoader;->load(Landroid/widget/ImageView;Ljava/lang/String;I)V

    const v1, 0x7f030004

    .line 250
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/DetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iget-object v2, v0, Lcom/novagrab/core/VideoInfo;->authorAvatar:Ljava/lang/String;

    const/high16 v3, 0x42c00000    # 96.0f

    invoke-static {p0, v3}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/novagrab/ui/ImageLoader;->load(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 252
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->sessionNote:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v2, v2, Lcom/novagrab/core/GrabResult;->tracks:Lcom/novagrab/core/Tracks;

    if-nez v2, :cond_f

    iget-object v0, v0, Lcom/novagrab/core/VideoInfo;->sessionNote:Ljava/lang/String;

    goto :goto_3

    .line 253
    :cond_f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v3, v3, Lcom/novagrab/core/GrabResult;->tracks:Lcom/novagrab/core/Tracks;

    iget-object v3, v3, Lcom/novagrab/core/Tracks;->sessionNote:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/novagrab/core/VideoInfo;->sessionNote:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 252
    :goto_3
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->renderDanmaku()V

    .line 256
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->renderTracks()V

    .line 258
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->footer:Landroid/widget/TextView;

    const-string v0, "\u8bf4\u660e\n\u00b7 \u8fd9\u91cc\u7684\u6bcf\u4e00\u6863\u90fd\u6765\u81ea\u63a5\u53e3\u771f\u5b9e\u8fd4\u56de\u7684\u8f68\u9053\uff0c\u5206\u8fa8\u7387/\u5e27\u7387/\u7801\u7387\u7531\u6863\u4f4d\u51b3\u5b9a\uff0c\u6ca1\u6709\u81ea\u7531\u6ed1\u6746\u3002\n\u00b7 DASH \u6863\u4f4d\u662f\u97f3\u89c6\u9891\u5206\u79bb\u7684\uff0c\u4e0b\u8f7d\u540e\u4f1a\u5c1d\u8bd5\u5408\u5e76\u6210\u4e00\u4e2a mp4\uff1b\u82e5\u7ed3\u6784\u4e0d\u652f\u6301\u4f1a\u5206\u522b\u4fdd\u5b58\u4e24\u6761\u6d41\u5e76\u5728\u63d0\u793a\u91cc\u8bf4\u660e\u3002\n\u00b7 \u64ad\u653e\u4f18\u5148\u7528\u5355\u6587\u4ef6\u6863\u4f4d\uff1b\u9009 DASH \u6863\u4f4d\u65f6\u53ea\u80fd\u64ad\u89c6\u9891\u8f68\uff08\u65e0\u58f0\uff09\uff0c\u9875\u9762\u4e0a\u4f1a\u6807\u51fa\u6765\u3002\n\u00b7 \u672a\u767b\u5f55\u65f6 B\u7ad9 \u53ea\u7ed9\u8bbf\u5ba2\u6863\u4f4d\uff1b1080P \u4ee5\u4e0a\u4e0e\u4f1a\u5458\u5185\u5bb9\u4e0d\u505a\u7ed5\u8fc7\u3002\n\u00b7 \u4ec5\u7528\u4e8e\u4e2a\u4eba\u4fdd\u5b58\u4f60\u672c\u6765\u5c31\u6709\u6743\u89c2\u770b\u7684\u5185\u5bb9\u3002"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private renderAudio()V
    .locals 3

    .line 422
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->audioBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-static {}, Lcom/novagrab/ui/AudioFmtPanel;->clear()V

    .line 423
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->audioNameViews:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 424
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->audioDetailViews:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 425
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 429
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-object v0, v0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/novagrab/core/Quality;

    .line 430
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->audioBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/novagrab/ui/DetailActivity;->audioItemView(Lcom/novagrab/core/Quality;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 432
    :cond_1
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->audioRow:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5171 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-object v2, v2, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u6761\u97f3\u8f68\uff1a64K \u7701\u6d41\u91cf / 132K \u6807\u51c6 / 192K \u9ad8\u54c1\u8d28\u3002\u70b9\u4e00\u884c\u8bbe\u4e3a\u5408\u5e76\u97f3\u8f68\uff1b\u70b9\u53f3\u4fa7\u6309\u94ae\u53ea\u5b58\u97f3\u9891\uff0c\u5b58\u6210\u4ec0\u4e48\u683c\u5f0f\u5728\u4e0b\u9762\u300c\u5b58\u50a8\u683c\u5f0f\u300d\u91cc\u9009\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->audioBox:Landroid/widget/LinearLayout;

    invoke-static {p0, v0}, Lcom/novagrab/ui/AudioFmtPanel;->install(Lcom/novagrab/ui/DetailActivity;Landroid/widget/LinearLayout;)V

    .line 434
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->refreshAudioStyles()V

    .line 435
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->probeAudioRates()V

    return-void

    .line 426
    :cond_2
    :goto_1
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->audioRow:Landroid/widget/TextView;

    const-string v0, "\u8be5\u89c6\u9891\u6ca1\u6709\u8fd4\u56de\u97f3\u8f68\uff0c\u4e0b\u8f7d\u540e\u53ea\u6709\u753b\u9762\u3002"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private renderDanmaku()V
    .locals 5

    .line 268
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->danmaku:Lcom/novagrab/core/DanmakuSet;

    .line 269
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 270
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v2, v2, Lcom/novagrab/core/GrabResult;->danmakuLog:Ljava/util/List;

    if-eqz v2, :cond_0

    .line 271
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v2, v2, Lcom/novagrab/core/GrabResult;->danmakuLog:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "\n\u00b7 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 273
    invoke-virtual {v0}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    .line 281
    :cond_1
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->hotBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 282
    iget-object v1, v0, Lcom/novagrab/core/DanmakuSet;->items:Ljava/util/List;

    iput-object v1, p0, Lcom/novagrab/ui/DetailActivity;->dmItems:Ljava/util/List;

    .line 283
    iput-boolean v2, p0, Lcom/novagrab/ui/DetailActivity;->dmExpanded:Z

    .line 284
    iput v2, p0, Lcom/novagrab/ui/DetailActivity;->dmBatches:I

    .line 285
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5171 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 286
    invoke-virtual {v0}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u6761\uff0c\u6309\u51fa\u73b0\u65f6\u95f4\u6392\u5e8f\uff0c\u9ed8\u8ba4\u53ea\u663e\u793a\u524d 5 \u6761\u3002"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->danmakuNote:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->danmakuNote:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->danmakuNote:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    :cond_2
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->dmSummary:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 289
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->renderDmList()V

    .line 290
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDmXml:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 291
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->btnDmAss:Landroid/widget/Button;

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void

    .line 274
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->dmSummary:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v4, v4, Lcom/novagrab/core/GrabResult;->danmakuNote:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "\u6ca1\u6709\u62ff\u5230\u5f39\u5e55"

    goto :goto_2

    :cond_4
    iget-object v4, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v4, v4, Lcom/novagrab/core/GrabResult;->danmakuNote:Ljava/lang/String;

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u5f39\u5e55\u6765\u81ea B\u7ad9 \u7684\u5f39\u5e55\u63a5\u53e3\uff0c\u63a5\u53e3\u53d8\u52a8\u6216\u98ce\u63a7\u65f6\u4f1a\u663e\u793a\u6ca1\u6709\u62ff\u5230\u3002"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->hotBox:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 277
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDmXml:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 278
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->btnDmAss:Landroid/widget/Button;

    invoke-virtual {p0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method private renderDmList()V
    .locals 5

    .line 296
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->hotBox:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->dmItems:Ljava/util/List;

    if-nez v1, :cond_0

    goto :goto_1

    .line 297
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 298
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->dmItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 299
    iget-boolean v1, p0, Lcom/novagrab/ui/DetailActivity;->dmExpanded:Z

    iget v2, p0, Lcom/novagrab/ui/DetailActivity;->dmBatches:I

    invoke-static {v0, v1, v2}, Lcom/novagrab/core/DmPaging;->shown(IZI)I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    .line 300
    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity;->hotBox:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/novagrab/ui/DetailActivity;->dmItems:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/novagrab/core/Danmaku;

    invoke-direct {p0, v4, v2}, Lcom/novagrab/ui/DetailActivity;->dmRow(Lcom/novagrab/core/Danmaku;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 301
    :cond_1
    iget-boolean v1, p0, Lcom/novagrab/ui/DetailActivity;->dmExpanded:Z

    iget v2, p0, Lcom/novagrab/ui/DetailActivity;->dmBatches:I

    invoke-static {v0, v1, v2}, Lcom/novagrab/core/DmPaging;->remain(IZI)I

    move-result v1

    if-lez v1, :cond_2

    .line 302
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 303
    iget-boolean v2, p0, Lcom/novagrab/ui/DetailActivity;->dmExpanded:Z

    iget v3, p0, Lcom/novagrab/ui/DetailActivity;->dmBatches:I

    invoke-static {v0, v2, v3}, Lcom/novagrab/core/DmPaging;->moreText(IZI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 304
    new-instance v0, Lcom/novagrab/ui/DetailActivity$14;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/DetailActivity$14;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 311
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->hotBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 313
    :cond_2
    iget-boolean v0, p0, Lcom/novagrab/ui/DetailActivity;->dmExpanded:Z

    if-eqz v0, :cond_3

    .line 314
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 315
    invoke-static {v1}, Lcom/novagrab/core/DmPaging;->collapseText(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 316
    new-instance v1, Lcom/novagrab/ui/DetailActivity$15;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$15;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 323
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->hotBox:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private renderProgress(Lcom/novagrab/dl/Downloader;)V
    .locals 20

    move-object/from16 v0, p0

    .line 683
    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->phaseTitle()Ljava/lang/String;

    move-result-object v1

    .line 684
    iget-object v2, v0, Lcom/novagrab/ui/DetailActivity;->pgPhase:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 685
    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->videoTotal()J

    move-result-wide v1

    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->videoDone()J

    move-result-wide v3

    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->audioTotal()J

    move-result-wide v5

    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->audioDone()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    .line 686
    invoke-static {v9, v10, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    invoke-static {v9, v10, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v13

    add-long/2addr v11, v13

    add-long v13, v3, v7

    cmp-long v15, v11, v9

    const-wide/16 v9, 0x64

    if-lez v15, :cond_0

    mul-long v16, v13, v9

    move-wide/from16 v18, v7

    .line 688
    div-long v7, v16, v11

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    goto :goto_0

    :cond_0
    move-wide/from16 v18, v7

    const/4 v7, 0x0

    .line 689
    :goto_0
    # 转换/写入阶段有自己的百分比，进度条和大号数字都跟着走，不然会一直停在 100%
    # 负数是「没有阶段进度」的哨兵值，绝不能落到显示上（之前出现 -1%）
    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->stagePct()I

    move-result v8

    if-ltz v8, :stage_off      # if-ltz = 小于 0 才跳：-1 表示没有阶段进度，跳过

    move v7, v8

    const/4 v15, 0x0

    :stage_off
    if-gez v7, :pct_ok         # if-gez = 大于等于 0 才跳：负数兜底归零

    const/4 v7, 0x0

    :pct_ok
    iget-object v8, v0, Lcom/novagrab/ui/DetailActivity;->pgBar:Landroid/widget/ProgressBar;

    invoke-virtual {v8, v7}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 690
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 691
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "%  "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13, v14}, Lcom/novagrab/core/Formats;->bytes(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v15, :cond_1

    const-string v7, " / "

    .line 692
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v11, v12}, Lcom/novagrab/core/Formats;->bytes(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string v7, "\n\u901f\u5ea6 "

    .line 693
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->overall()Lcom/novagrab/core/Progress;

    move-result-object v7

    invoke-virtual {v7}, Lcom/novagrab/core/Progress;->speedText()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "   \u5269\u4f59 "

    .line 694
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->overall()Lcom/novagrab/core/Progress;

    move-result-object v7

    invoke-virtual {v7}, Lcom/novagrab/core/Progress;->etaText()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v11, 0x0

    cmp-long v7, v1, v11

    const-string v11, "%"

    const-wide/16 v12, 0x1

    const-string v14, "\u2014"

    if-lez v7, :cond_3

    const-string v15, "\n\u89c6\u9891\u8f68 "

    .line 695
    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v7, :cond_2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    mul-long/2addr v3, v9

    invoke-static {v12, v13, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    div-long/2addr v3, v1

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    move-object v1, v14

    :goto_1
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    const-wide/16 v1, 0x0

    cmp-long v1, v5, v1

    if-lez v1, :cond_5

    const-string v2, "   \u97f3\u9891\u8f68 "

    .line 696
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    mul-long v2, v18, v9

    invoke-static {v12, v13, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    :cond_4
    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 697
    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "\n\u5df2\u6682\u505c\uff08\u6587\u4ef6\u4fdd\u7559\uff0c\u70b9\u7ee7\u7eed\u4ece\u65ad\u70b9\u7eed\u4f20\uff09"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 698
    :cond_6
    # 诊断：把速度/剩余/阶段写进 diag，用来查「速度 —」到底是 0 还是没算
    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->overall()Lcom/novagrab/core/Progress;

    move-result-object v1

    invoke-virtual {v1}, Lcom/novagrab/core/Progress;->speedBps()J

    move-result-wide v2

    const-string v1, "spd"

    invoke-static {v1, v2, v3}, Lcom/novagrab/Diag;->dl(Ljava/lang/String;J)V

    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->overall()Lcom/novagrab/core/Progress;

    move-result-object v1

    invoke-virtual {v1}, Lcom/novagrab/core/Progress;->etaMs()J

    move-result-wide v2

    const-string v1, "eta"

    invoke-static {v1, v2, v3}, Lcom/novagrab/Diag;->dl(Ljava/lang/String;J)V

    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->stagePct()I

    move-result v2

    int-to-long v2, v2

    const-string v1, "stg"

    invoke-static {v1, v2, v3}, Lcom/novagrab/Diag;->dl(Ljava/lang/String;J)V

    # 卡片最后一行带上版本号，装没装上新包一眼能看出来
    const-string v1, "\n\u7248\u672c v5.7.8"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/novagrab/ui/DetailActivity;->pgDetail:Landroid/widget/TextView;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 699
    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity;->btnPause:Landroid/widget/Button;

    invoke-virtual/range {p1 .. p1}, Lcom/novagrab/dl/Downloader;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "\u7ee7\u7eed"

    goto :goto_2

    :cond_7
    const-string v1, "\u6682\u505c"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private renderTracks()V
    .locals 4

    .line 349
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->qualityBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/novagrab/core/VideoInfo;->loggedIn:Z

    xor-int/lit8 v1, v0, 0x1

    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->qualityBox:Landroid/widget/LinearLayout;

    invoke-static {p0, v0, v1}, Lcom/novagrab/update/LoginHint;->sync(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V

    .line 350
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->tracks:Lcom/novagrab/core/Tracks;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 351
    iget-object v0, v0, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 357
    :cond_1
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDownload:Landroid/widget/Button;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 358
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnPlay:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 359
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-object v0, v0, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/novagrab/core/Quality;

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->selected:Lcom/novagrab/core/Quality;

    .line 360
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-object v0, v0, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/novagrab/core/Quality;

    .line 361
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->qualityBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/novagrab/ui/DetailActivity;->qualityRow(Lcom/novagrab/core/Quality;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 363
    :cond_2
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    invoke-virtual {v0}, Lcom/novagrab/core/Tracks;->bestAudio()Lcom/novagrab/core/Quality;

    move-result-object v0

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->selectedAudio:Lcom/novagrab/core/Quality;

    .line 364
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->qualityBox:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/novagrab/update/TrackFold;->fold(Landroid/widget/LinearLayout;)V

    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->renderAudio()V

    .line 365
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->updateAudioRow()V

    .line 366
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5171 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 367
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-object v1, v1, Lcom/novagrab/core/Tracks;->video:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u6863\u53ef\u9009\u3002\u70b9\u4e00\u884c\u9009\u4e2d\uff0c\u4e0b\u9762\u7684\u6309\u94ae\u6309\u9009\u4e2d\u7684\u6863\u4e0b\u8f7d\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-boolean v1, v1, Lcom/novagrab/core/Tracks;->hasDash:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-boolean v1, v1, Lcom/novagrab/core/Tracks;->hasProgressive:Z

    if-nez v1, :cond_3

    const-string v1, " \u8be5\u89c6\u9891\u6ca1\u6709\u5355\u6587\u4ef6\u6863\uff0c\u64ad\u653e\u53ea\u80fd\u64ad\u89c6\u9891\u8f68\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 369
    :cond_3
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-boolean v1, v1, Lcom/novagrab/core/Tracks;->hasProgressive:Z

    if-eqz v1, :cond_4

    const-string v1, " \u5e26\u300c\u5355\u6587\u4ef6\u300d\u7684\u90a3\u6863\u53ef\u4ee5\u76f4\u63a5\u64ad\u3001\u53ef\u4ee5\u76f4\u63a5\u4e0b\uff0c\u4e0d\u9700\u8981\u5408\u5e76\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 370
    :cond_4
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->qualityNote:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 371
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->selected:Lcom/novagrab/core/Quality;

    invoke-direct {p0, v0}, Lcom/novagrab/ui/DetailActivity;->select(Lcom/novagrab/core/Quality;)V

    return-void

    .line 352
    :cond_5
    :goto_1
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->qualityNote:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u8fd9\u4e2a\u5e73\u53f0\u6ca1\u6709\u8fd4\u56de\u53ef\u4e0b\u8f7d\u7684\u8f68\u9053\uff08"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v3, v3, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v3, v3, Lcom/novagrab/core/VideoInfo;->platform:Lcom/novagrab/core/Platform;

    iget-object v3, v3, Lcom/novagrab/core/Platform;->cn:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 353
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDownload:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 354
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->btnPlay:Landroid/widget/Button;

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method private reparse()V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->input:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->title:Landroid/widget/TextView;

    const-string v1, "\u6b63\u5728\u91cd\u65b0\u89e3\u6790\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/DetailActivity$10;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/DetailActivity$10;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    invoke-virtual {v0, v1}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    :goto_0
    const-string v0, "\u6ca1\u6709\u53ef\u89e3\u6790\u7684\u94fe\u63a5"

    .line 175
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 176
    invoke-virtual {p0}, Lcom/novagrab/ui/DetailActivity;->finish()V

    return-void
.end method

.method private select(Lcom/novagrab/core/Quality;)V
    .locals 6

    .line 401
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity;->selected:Lcom/novagrab/core/Quality;

    const/4 v0, 0x0

    .line 402
    :goto_0
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->qualityBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 403
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->qualityBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 404
    invoke-virtual {p1}, Lcom/novagrab/core/Quality;->key()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const v3, 0x7f010007

    goto :goto_1

    :cond_0
    const v3, 0x7f010008

    :goto_1
    if-eqz v2, :cond_1

    const v4, 0x7f010004

    goto :goto_2

    :cond_1
    const v4, 0x7f010003

    :goto_2
    if-eqz v2, :cond_2

    const/high16 v2, 0x40000000    # 2.0f

    goto :goto_3

    :cond_2
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_3
    const/high16 v5, 0x41400000    # 12.0f

    .line 405
    invoke-static {p0, v3, v4, v5, v2}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 408
    :cond_3
    iget-boolean v0, p0, Lcom/novagrab/ui/DetailActivity;->nameDirty:Z

    if-nez v0, :cond_4

    .line 409
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->filename:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v1, v1, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v1, v1, Lcom/novagrab/core/VideoInfo;->title:Ljava/lang/String;

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v2, v2, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v2, v2, Lcom/novagrab/core/VideoInfo;->authorName:Ljava/lang/String;

    iget-object v3, p1, Lcom/novagrab/core/Quality;->label:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/novagrab/core/Naming;->defaultBase(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 411
    :cond_4
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->updateSavePath()V

    .line 412
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->btnPlay:Landroid/widget/Button;

    invoke-virtual {p1}, Lcom/novagrab/core/Quality;->playLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private selectAudio(Lcom/novagrab/core/Quality;)V
    .locals 6

    .line 477
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity;->selectedAudio:Lcom/novagrab/core/Quality;

    .line 478
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->refreshAudioStyles()V

    .line 479
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->updateAudioRow()V

    const/4 p1, 0x0

    move v0, p1

    .line 481
    :goto_0
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->qualityBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 482
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->qualityBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 483
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/novagrab/core/Tracks;->find(Ljava/lang/String;)Lcom/novagrab/core/Quality;

    move-result-object v2

    :goto_1
    if-nez v2, :cond_1

    goto :goto_3

    :cond_1
    move v3, p1

    .line 485
    :goto_2
    move-object v4, v1

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v3, v5, :cond_3

    .line 486
    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 487
    instance-of v5, v4, Landroid/widget/TextView;

    if-eqz v5, :cond_2

    const/4 v5, 0x2

    if-lt v3, v5, :cond_2

    iget-boolean v5, v2, Lcom/novagrab/core/Quality;->dash:Z

    if-eqz v5, :cond_2

    .line 488
    check-cast v4, Landroid/widget/TextView;

    invoke-direct {p0, v2}, Lcom/novagrab/ui/DetailActivity;->audioLineText(Lcom/novagrab/core/Quality;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private showCoverDialog()V
    .locals 11

    .line 766
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    iget-object v0, v0, Lcom/novagrab/core/GrabResult;->info:Lcom/novagrab/core/VideoInfo;

    iget-object v0, v0, Lcom/novagrab/core/VideoInfo;->coverUrl:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 767
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 768
    :cond_0
    new-instance v1, Landroid/app/Dialog;

    const v2, 0x103022e

    invoke-direct {v1, p0, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 769
    invoke-static {p0}, Lcom/novagrab/ui/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/high16 v3, -0x1000000

    .line 770
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 771
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 772
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 773
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 774
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 776
    invoke-static {p0}, Lcom/novagrab/ui/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    const/high16 v5, 0x41400000    # 12.0f

    .line 777
    invoke-static {p0, v5}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {p0, v8}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v5}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v8}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v7, v9, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 778
    new-instance v5, Landroid/widget/Button;

    invoke-direct {v5, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v7, "\u4e0b\u8f7d\u539f\u56fe"

    .line 779
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, 0x0

    .line 780
    invoke-virtual {v5, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 781
    new-instance v8, Landroid/widget/Button;

    invoke-direct {v8, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v9, "\u5173\u95ed"

    .line 782
    invoke-virtual {v8, v9}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 783
    invoke-virtual {v8, v7}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 784
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v7, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 785
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v7, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 786
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 787
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    const/high16 v2, 0x44960000    # 1200.0f

    .line 788
    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v3, v0, v2}, Lcom/novagrab/ui/ImageLoader;->load(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 789
    new-instance v0, Lcom/novagrab/ui/DetailActivity$22;

    invoke-direct {v0, p0, v1}, Lcom/novagrab/ui/DetailActivity$22;-><init>(Lcom/novagrab/ui/DetailActivity;Landroid/app/Dialog;)V

    invoke-virtual {v5, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 792
    new-instance v0, Lcom/novagrab/ui/DetailActivity$23;

    invoke-direct {v0, p0, v1}, Lcom/novagrab/ui/DetailActivity$23;-><init>(Lcom/novagrab/ui/DetailActivity;Landroid/app/Dialog;)V

    invoke-virtual {v8, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 795
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    :cond_1
    :goto_0
    return-void
.end method

.method private showError(Lcom/novagrab/core/GrabException;)V
    .locals 4

    .line 202
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p1, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    iget-object v1, v1, Lcom/novagrab/core/ErrorKind;->title:Ljava/lang/String;

    .line 203
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 204
    iget-object v2, p1, Lcom/novagrab/core/GrabException;->detail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lcom/novagrab/core/GrabException;->detail:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    iget-object p1, p1, Lcom/novagrab/core/ErrorKind;->hint:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/DetailActivity$12;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/DetailActivity$12;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    const-string v1, "\u91cd\u8bd5"

    .line 205
    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/DetailActivity$11;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/DetailActivity$11;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    const-string p0, "\u8fd4\u56de"

    .line 208
    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 211
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private startDownload()V
    .locals 11

    .line 616
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\u5df2\u7ecf\u6709\u4e00\u4e2a\u4e0b\u8f7d\u5728\u8dd1"

    .line 617
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 620
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->selected:Lcom/novagrab/core/Quality;

    if-nez v0, :cond_1

    return-void

    .line 621
    :cond_1
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->currentBase()Ljava/lang/String;

    move-result-object v5

    .line 622
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->onlyAudio:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 623
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    const-string v0, "\u8fd9\u4e2a\u89c6\u9891\u6ca1\u6709\u97f3\u8f68\uff0c\u6ca1\u6cd5\u53ea\u4e0b\u97f3\u9891"

    .line 624
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 627
    :cond_3
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->progressBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 628
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnDownload:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 629
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->btnPause:Landroid/widget/Button;

    const-string v2, "\u6682\u505c"

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 630
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->pgPhase:Landroid/widget/TextView;

    const-string v2, "\u51c6\u5907\u4e2d\u2026"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 631
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->pgDetail:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 632
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->pgBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 634
    new-instance v0, Lcom/novagrab/dl/Downloader;

    iget-object v3, p0, Lcom/novagrab/ui/DetailActivity;->selected:Lcom/novagrab/core/Quality;

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    if-nez v1, :cond_4

    const/4 v1, 0x0

    goto :goto_0

    :cond_4
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->selectedAudio:Lcom/novagrab/core/Quality;

    :goto_0
    move-object v4, v1

    const-string v7, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    const-string v8, "https://www.bilibili.com/"

    .line 636
    invoke-static {p0}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v1

    invoke-virtual {v1}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object v1

    invoke-static {p0}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object v2

    invoke-virtual {v2}, Lcom/novagrab/net/Prefs;->buvid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/novagrab/core/Creds;->cookieHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcom/novagrab/ui/DetailActivity$20;

    invoke-direct {v10, p0}, Lcom/novagrab/ui/DetailActivity$20;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v10}, Lcom/novagrab/dl/Downloader;-><init>(Landroid/content/Context;Lcom/novagrab/core/Quality;Lcom/novagrab/core/Quality;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/novagrab/dl/Downloader$Callback;)V

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    .line 679
    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->start()V

    return-void
.end method

.method private togglePause()V
    .locals 1

    .line 703
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    if-nez v0, :cond_0

    return-void

    .line 704
    :cond_0
    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 705
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->resume()V

    .line 706
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->btnPause:Landroid/widget/Button;

    const-string v0, "\u6682\u505c"

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 708
    :cond_1
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->pause()V

    .line 709
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->btnPause:Landroid/widget/Button;

    const-string v0, "\u7ee7\u7eed"

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private updateAudioRow()V
    .locals 3

    .line 562
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/novagrab/core/Tracks;->audio:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 566
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->audioRow:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u97f3\u8f68\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->tracks:Lcom/novagrab/core/Tracks;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->selectedAudio:Lcom/novagrab/core/Quality;

    invoke-virtual {v2, p0}, Lcom/novagrab/core/Tracks;->audioLabel(Lcom/novagrab/core/Quality;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff08\u70b9\u8fd9\u91cc\u5207\u6362\uff09"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 563
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->audioRow:Landroid/widget/TextView;

    const-string v0, "\u97f3\u8f68\uff1a\u65e0\uff08\u8be5\u89c6\u9891\u6ca1\u6709\u97f3\u8f68\uff09"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateSavePath()V
    .locals 5

    .line 580
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->filename:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/Naming;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 581
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "\u672a\u547d\u540d"

    .line 582
    :cond_0
    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->onlyAudio:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_1

    # 只要音频：预览里要带点号和扩展名（.wav），不然会显示 Apexwav
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/novagrab/dl/AudioFmt;->ext()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, ".mp4"

    .line 583
    :goto_0
    iget-object v2, p0, Lcom/novagrab/ui/DetailActivity;->savePath:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    # 存到哪：前缀跟着用户选的目录走（没选就是 Download/Kacha/）
    invoke-static {p0}, Lcom/kacha/dest/Saver;->prefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 584
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->onlyAudio:Landroid/widget/CheckBox;

    invoke-virtual {p0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "\uff08\u53ea\u8981\u97f3\u9891\uff09"

    goto :goto_1

    :cond_2
    const-string p0, ""

    :goto_1
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 583
    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method onAudioFmt()V
    .locals 3

    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->updateSavePath()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u53ea\u8981\u97f3\u9891\uff08\u5b58 ."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/novagrab/dl/AudioFmt;->ext()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/DetailActivity;->onlyAudio:Landroid/widget/CheckBox;

    invoke-virtual {v1, v0}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 85
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f040001

    .line 86
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/DetailActivity;->setContentView(I)V

    .line 87
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->bind()V

    .line 88
    invoke-virtual {p0}, Lcom/novagrab/ui/DetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "token"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 89
    invoke-virtual {p0}, Lcom/novagrab/ui/DetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "input"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/novagrab/ui/DetailActivity;->input:Ljava/lang/String;

    .line 90
    invoke-static {p1}, Lcom/novagrab/ui/ResultCache;->get(Ljava/lang/String;)Lcom/novagrab/core/GrabResult;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity;->result:Lcom/novagrab/core/GrabResult;

    if-nez p1, :cond_0

    .line 92
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->reparse()V

    goto :goto_0

    .line 94
    :cond_0
    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->render()V

    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 843
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 844
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/novagrab/dl/Downloader;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 845
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity;->active:Lcom/novagrab/dl/Downloader;

    invoke-virtual {p0}, Lcom/novagrab/dl/Downloader;->cancel()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {}, Lcom/novagrab/update/LoginHint;->takeReparse()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/novagrab/ui/DetailActivity;->reparse()V

    :cond_0
    return-void
.end method

# 存到哪：系统文件管理器选目录的结果从这里回来
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    invoke-static {p0, p1, p2, p3}, Lcom/kacha/pick/Picker;->onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    invoke-static {p0, p1, p3}, Lcom/kacha/pick/Picker;->onPermissionResult(Landroid/app/Activity;I[I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void
.end method
