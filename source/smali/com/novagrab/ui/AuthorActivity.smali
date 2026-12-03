.class public Lcom/novagrab/ui/AuthorActivity;
.super Landroid/app/Activity;
.source "AuthorActivity.java"


# static fields
.field private static final PAGE_SIZE:I = 0x1e


# instance fields
.field private aid:Ljava/lang/String;

.field private api:Lcom/novagrab/core/SpaceApi;

.field private avatar:Landroid/widget/ImageView;

.field private btnBrowser:Landroid/widget/Button;

.field private btnClearCache:Landroid/widget/Button;

.field private btnCopyLink:Landroid/widget/Button;

.field private btnManualSave:Landroid/widget/Button;

.field private bvid:Ljava/lang/String;

.field private cache:Lcom/novagrab/core/MidCache;

.field private contentBox:Landroid/widget/LinearLayout;

.field private current:Ljava/lang/String;

.field private final diag:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private dynNext:Ljava/lang/String;

.field private fallbackFace:Ljava/lang/String;

.field private fallbackName:Ljava/lang/String;

.field private favMediaId:J

.field private favTitle:Ljava/lang/String;

.field private folders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/SpaceApi$Folder;",
            ">;"
        }
    .end annotation
.end field

.field private final hasMore:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final httpLines:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final items:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/novagrab/core/AuthorPage$Item;",
            ">;>;"
        }
    .end annotation
.end field

.field private final loaded:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final loading:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private locating:Z

.field private manualBox:Landroid/widget/LinearLayout;

.field private manualHint:Landroid/widget/TextView;

.field private manualInput:Landroid/widget/EditText;

.field private name:Landroid/widget/TextView;

.field private final notes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ownerMid:Ljava/lang/String;

.field private final pages:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private resolvedMid:Ljava/lang/String;

.field private resolvedSource:Ljava/lang/String;

.field private scroll:Landroid/widget/ScrollView;

.field private final scrollY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private signText:Landroid/widget/TextView;

.field private statArchive:Landroid/widget/TextView;

.field private statFans:Landroid/widget/TextView;

.field private statFollow:Landroid/widget/TextView;

.field private final states:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/novagrab/core/TabState;",
            ">;"
        }
    .end annotation
.end field

.field private tabCounts:Landroid/widget/TextView;

.field private final tabs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final totals:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private uidSource:Landroid/widget/TextView;

.field private urlText:Landroid/widget/TextView;

.field private final urls:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 65
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->tabs:Ljava/util/Map;

    const-string v0, "dynamic"

    .line 71
    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    .line 74
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    .line 75
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->httpLines:Ljava/util/Map;

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->urls:Ljava/util/Map;

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->notes:Ljava/util/Map;

    .line 78
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->hasMore:Ljava/util/Map;

    .line 79
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->pages:Ljava/util/Map;

    const-string v0, ""

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->dynNext:Ljava/lang/String;

    .line 80
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->totals:Ljava/util/Map;

    .line 81
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->scrollY:Ljava/util/Map;

    .line 82
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->diag:Ljava/util/Map;

    .line 83
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->loading:Ljava/util/Map;

    .line 84
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->loaded:Ljava/util/Map;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->folders:Ljava/util/List;

    const-string v0, ""

    .line 88
    iput-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->favTitle:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->switchTab(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/novagrab/ui/AuthorActivity;)Landroid/widget/TextView;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->urlText:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/novagrab/ui/AuthorActivity;)Landroid/widget/ScrollView;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->scroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/novagrab/ui/AuthorActivity;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->maybeLoadMore()V

    return-void
.end method

.method static synthetic access$1200(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->aid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->ownerMid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/novagrab/ui/AuthorActivity;Z)Z
    .locals 0

    .line 55
    iput-boolean p1, p0, Lcom/novagrab/ui/AuthorActivity;->locating:Z

    return p1
.end method

.method static synthetic access$1500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/AuthorActivity;->openSpace(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->showManual(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->resolvedMid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/novagrab/ui/AuthorActivity;)Lcom/novagrab/core/SpaceApi;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->api:Lcom/novagrab/core/SpaceApi;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Lcom/novagrab/core/SpaceApi$R;Z)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2, p3}, Lcom/novagrab/ui/AuthorActivity;->apply(Ljava/lang/String;Lcom/novagrab/core/SpaceApi$R;Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->copy(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/novagrab/ui/AuthorActivity;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->render()V

    return-void
.end method

.method static synthetic access$2100(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->loading:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->httpLines:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->urls:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/AuthorActivity;->addDiag(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->pages:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->totals:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->hasMore:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300(Lcom/novagrab/ui/AuthorActivity;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->openBrowser()V

    return-void
.end method

.method static synthetic access$3000(Lcom/novagrab/ui/AuthorActivity;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->updateCounts()V

    return-void
.end method

.method static synthetic access$3102(Lcom/novagrab/ui/AuthorActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->folders:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$3200(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->notes:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$3302(Lcom/novagrab/ui/AuthorActivity;J)J
    .locals 0

    .line 55
    iput-wide p1, p0, Lcom/novagrab/ui/AuthorActivity;->favMediaId:J

    return-wide p1
.end method

.method static synthetic access$3400(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->favTitle:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3402(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->favTitle:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->retry(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3600(Lcom/novagrab/ui/AuthorActivity;JIZ)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/novagrab/ui/AuthorActivity;->loadFavPage(JIZ)V

    return-void
.end method

.method static synthetic access$3700(Lcom/novagrab/ui/AuthorActivity;Lcom/novagrab/core/AuthorPage$Item;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->openItem(Lcom/novagrab/core/AuthorPage$Item;)V

    return-void
.end method

.method static synthetic access$400(Lcom/novagrab/ui/AuthorActivity;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->saveManual()V

    return-void
.end method

.method static synthetic access$500(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->bvid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$600(Lcom/novagrab/ui/AuthorActivity;)Lcom/novagrab/core/MidCache;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->cache:Lcom/novagrab/core/MidCache;

    return-object p0
.end method

.method static synthetic access$700(Lcom/novagrab/ui/AuthorActivity;)Landroid/widget/TextView;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->manualHint:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->scrollY:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$9000(Lcom/novagrab/ui/AuthorActivity;Ljava/util/Map;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->applyCard(Ljava/util/Map;)V

    return-void
.end method

.method static synthetic access$9100(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->dynNext:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$9200(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->dynNext:Ljava/lang/String;

    return-object v0
.end method

.method private addDiag(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 450
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->diag:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    .line 451
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->diag:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    :cond_0
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private apply(Ljava/lang/String;Lcom/novagrab/core/SpaceApi$R;Z)V
    .locals 4

    .line 413
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->loading:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->notes:Ljava/util/Map;

    iget-object v2, p2, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    iget-object v2, p2, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    :goto_0
    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    iget-object v2, p2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->httpLines:Ljava/util/Map;

    invoke-virtual {p2}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->urls:Ljava/util/Map;

    iget-object v2, p2, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/novagrab/ui/AuthorActivity;->tabLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2192 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p2, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/novagrab/ui/AuthorActivity;->addDiag(Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    iget-object v0, p2, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    sget-object v2, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-ne v0, v2, :cond_3

    if-eqz p3, :cond_1

    .line 420
    iget-object p3, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    :cond_1
    iget-object p3, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_2

    .line 422
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    invoke-interface {v0, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    :cond_2
    iget-object v0, p2, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    invoke-static {p3, v0}, Lcom/novagrab/core/PageMerge;->append(Ljava/util/List;Ljava/util/List;)I

    .line 424
    iget-object p3, p0, Lcom/novagrab/ui/AuthorActivity;->hasMore:Ljava/util/Map;

    iget-boolean p2, p2, Lcom/novagrab/core/SpaceApi$R;->hasMore:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 426
    :cond_3
    iget-object p2, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_4

    iget-object p2, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    :cond_4
    iget-object p2, p0, Lcom/novagrab/ui/AuthorActivity;->hasMore:Ljava/util/Map;

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    :goto_1
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->updateCounts()V

    return-void
.end method

.method private applyCard(Ljava/util/Map;)V
    .locals 5

    if-eqz p1, :cond_4

    const-string v0, "name"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->name:Landroid/widget/TextView;

    invoke-static {v1, v0}, Lcom/novagrab/ui/AuthorActivity;->put(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_0
    const-string v0, "fans"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "\u2014"

    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->statFans:Landroid/widget/TextView;

    invoke-static {v1, v0}, Lcom/novagrab/ui/AuthorActivity;->put(Landroid/widget/TextView;Ljava/lang/String;)V

    const-string v0, "following"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "\u2014"

    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->statFollow:Landroid/widget/TextView;

    invoke-static {v1, v0}, Lcom/novagrab/ui/AuthorActivity;->put(Landroid/widget/TextView;Ljava/lang/String;)V

    const-string v0, "archives"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "\u2014"

    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->statArchive:Landroid/widget/TextView;

    invoke-static {v1, v0}, Lcom/novagrab/ui/AuthorActivity;->put(Landroid/widget/TextView;Ljava/lang/String;)V

    const-string v0, "level"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "UID "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity;->resolvedMid:Ljava/lang/String;

    const-string v4, ""

    invoke-static {v3, v4}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity;->uidSource:Landroid/widget/TextView;

    invoke-static {v3, v2}, Lcom/novagrab/ui/AuthorActivity;->put(Landroid/widget/TextView;Ljava/lang/String;)V

    :cond_1
    const-string v0, "sign"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->signText:Landroid/widget/TextView;

    invoke-static {v1, v0}, Lcom/novagrab/ui/AuthorActivity;->put(Landroid/widget/TextView;Ljava/lang/String;)V

    if-eqz v1, :cond_3

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    goto :goto_0

    :cond_2
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    const-string v0, "face"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->avatar:Landroid/widget/ImageView;

    if-nez v2, :cond_4

    invoke-static {v0}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x43700000    # 240.0f

    invoke-static {p0, v3}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v2, v0, v3}, Lcom/novagrab/ui/ImageLoader;->load(Landroid/widget/ImageView;Ljava/lang/String;I)V

    :cond_4
    return-void
.end method

.method private copy(Ljava/lang/String;)V
    .locals 2

    const-string v0, "clipboard"

    .line 710
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-nez v0, :cond_0

    const-string p1, "\u8fd9\u53f0\u8bbe\u5907\u6ca1\u6709\u53ef\u7528\u7684\u526a\u8d34\u677f"

    .line 711
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    const-string v1, "\u5494\u5693"

    .line 712
    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string p1, "\u5df2\u590d\u5236"

    .line 713
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private diagView(Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 573
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->diag:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 574
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u8bca\u65ad\nUID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 575
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->resolvedMid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->resolvedSource:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    .line 576
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "\u00b7 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 577
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x41200000    # 10.0f

    .line 578
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v0, 0x41400000    # 12.0f

    .line 579
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private emptyText(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    const-string p0, "archive"

    .line 536
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "\u8fd9\u4f4d\u4f5c\u8005\u6ca1\u6709\u516c\u5f00\u6295\u7a3f\u3002"

    return-object p0

    :cond_0
    const-string p0, "dynamic"

    .line 537
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "\u8fd9\u4f4d\u4f5c\u8005\u6ca1\u6709\u516c\u5f00\u52a8\u6001\u3002"

    return-object p0

    :cond_1
    const-string p0, "fav"

    .line 538
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "\u8fd9\u4e2a\u6536\u85cf\u5939\u662f\u7a7a\u7684\u3002"

    return-object p0

    :cond_2
    const-string p0, "like"

    .line 539
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "\u6ca1\u6709\u70b9\u8d5e\u8bb0\u5f55\u3002"

    return-object p0

    :cond_3
    const-string p0, "\u6ca1\u6709\u5185\u5bb9\u3002"

    return-object p0
.end method

.method private footer(Ljava/lang/String;)Landroid/view/View;
    .locals 7

    .line 545
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/novagrab/core/TabState;

    .line 546
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->loading:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const-string p1, "\u52a0\u8f7d\u4e2d\u2026"

    goto/16 :goto_4

    :cond_0
    const-string v1, "archive"

    .line 548
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, " \u6761"

    if-nez v3, :cond_3

    const-string v3, "fav"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 555
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5171 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    move p1, v2

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_4

    .line 549
    :cond_3
    :goto_1
    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_4

    move v3, v2

    goto :goto_2

    :cond_4
    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 550
    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u5df2\u52a0\u8f7d "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 551
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    iget-object v5, p0, Lcom/novagrab/ui/AuthorActivity;->totals:Ljava/util/Map;

    invoke-interface {v5, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u5171 "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity;->totals:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 552
    :cond_5
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity;->hasMore:Ljava/util/Map;

    invoke-interface {v4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff0c\u7ee7\u7eed\u4e0b\u6ed1\u52a0\u8f7d\u66f4\u591a"

    goto :goto_3

    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u6ca1\u6709\u66f4\u591a\u4e86"

    :goto_3
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_7

    .line 553
    invoke-virtual {v0}, Lcom/novagrab/core/TabState;->blocked()Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u70b9\u8fd9\u91cc\u91cd\u8bd5"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 557
    :cond_7
    :goto_4
    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/AuthorActivity$91;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/AuthorActivity$91;-><init>(Lcom/novagrab/ui/AuthorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v0, 0x11

    .line 558
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 559
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, v2, v0, v2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private itemView(Lcom/novagrab/core/AuthorPage$Item;)Landroid/view/View;
    .locals 9

    .line 593
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 594
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 595
    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, 0x7f010008

    const v4, 0x7f010003

    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x3f800000    # 1.0f

    .line 596
    invoke-static {p0, v3, v4, v5, v6}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 597
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v7, -0x2

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 599
    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 600
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 602
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 603
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v5, 0x7f010007

    .line 604
    invoke-static {p0, v5, v4, v2, v6}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 605
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42ec0000    # 118.0f

    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x428c0000    # 70.0f

    invoke-static {p0, v5}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 606
    iget-object v2, p1, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 607
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "card pic empty"

    invoke-static {v4}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/high16 v4, 0x43700000    # 240.0f

    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v3, v2, v4}, Lcom/novagrab/ui/ImageLoader;->load(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 609
    :goto_0
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 610
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 611
    invoke-static {p0, v3}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 612
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 613
    iget-object v4, p1, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    const-string v5, "\uff08\u65e0\u6807\u9898\uff09"

    invoke-static {v4, v5}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41500000    # 13.0f

    .line 614
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 615
    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f01000a

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x2

    .line 616
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 617
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 618
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 619
    invoke-virtual {p1}, Lcom/novagrab/core/AuthorPage$Item;->lineText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41300000    # 11.0f

    .line 620
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 621
    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v8, 0x7f01000b

    invoke-virtual {v5, v8}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x40800000    # 4.0f

    .line 622
    invoke-static {p0, v5}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 623
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 624
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 625
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    new-instance v1, Lcom/novagrab/ui/AuthorActivity$16;

    invoke-direct {v1, p0, p1}, Lcom/novagrab/ui/AuthorActivity$16;-><init>(Lcom/novagrab/ui/AuthorActivity;Lcom/novagrab/core/AuthorPage$Item;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private loadArchive(I)V
    .locals 2

    const-string v0, "archive"

    .line 309
    invoke-direct {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->markLoading(Ljava/lang/String;)V

    .line 310
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/AuthorActivity$11;

    invoke-direct {v1, p0, p1}, Lcom/novagrab/ui/AuthorActivity$11;-><init>(Lcom/novagrab/ui/AuthorActivity;I)V

    invoke-virtual {v0, v1}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadCard()V
    .locals 4

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->resolvedMid:Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/AuthorActivity$90;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/AuthorActivity$90;-><init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadDynamic()V
    .locals 4

    const-string v0, "dynamic"

    .line 279
    invoke-direct {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->markLoading(Ljava/lang/String;)V

    .line 280
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/AuthorActivity$9;

    const-string v2, ""

    const/4 v3, 0x1

    invoke-direct {v1, p0, v2, v3}, Lcom/novagrab/ui/AuthorActivity$9;-><init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadDynamicMore()V
    .locals 4

    const-string v0, "dynamic"

    invoke-direct {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->markLoading(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/AuthorActivity$9;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->dynNext:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/novagrab/ui/AuthorActivity$9;-><init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadFav()V
    .locals 2

    const-string v0, "fav"

    .line 341
    invoke-direct {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->markLoading(Ljava/lang/String;)V

    .line 342
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/AuthorActivity$12;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/AuthorActivity$12;-><init>(Lcom/novagrab/ui/AuthorActivity;)V

    invoke-virtual {v0, v1}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadFavPage(JIZ)V
    .locals 8

    const-string v0, "fav"

    .line 383
    invoke-direct {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->markLoading(Ljava/lang/String;)V

    .line 384
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v0

    new-instance v7, Lcom/novagrab/ui/AuthorActivity$13;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/novagrab/ui/AuthorActivity$13;-><init>(Lcom/novagrab/ui/AuthorActivity;JIZ)V

    invoke-virtual {v0, v7}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadLikes()V
    .locals 2

    const-string v0, "like"

    .line 294
    invoke-direct {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->markLoading(Ljava/lang/String;)V

    .line 295
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/AuthorActivity$10;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/AuthorActivity$10;-><init>(Lcom/novagrab/ui/AuthorActivity;)V

    invoke-virtual {v0, v1}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadTab(Ljava/lang/String;)V
    .locals 3

    .line 258
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->resolvedMid:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->loaded:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "dynamic"

    .line 260
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->loadDynamic()V

    :cond_1
    const-string v0, "archive"

    .line 261
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, v1}, Lcom/novagrab/ui/AuthorActivity;->loadArchive(I)V

    :cond_2
    const-string v0, "fav"

    .line 262
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->loadFav()V

    :cond_3
    const-string v0, "like"

    .line 263
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->loadLikes()V

    :cond_4
    return-void
.end method

.method private markLoading(Ljava/lang/String;)V
    .locals 2

    .line 433
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->loading:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    sget-object v1, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->render()V

    :cond_0
    return-void
.end method

.method private maybeLoadMore()V
    .locals 7

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    const-string v4, "more enter"

    invoke-static {v4}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    const-string v1, "dynamic"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "archive"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "fav"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return-void

    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->loading:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v4, "more: busy"

    invoke-static {v4}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    return-void

    :cond_1
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->hasMore:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v4, "more: hasMore false"

    invoke-static {v4}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    return-void

    :cond_2
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->dynNext:Ljava/lang/String;

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v4, "more: dyn skip"

    invoke-static {v4}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    return-void

    :cond_3
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->loadDynamicMore()V

    return-void

    :cond_4
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->loading:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v4, "more: busy"

    invoke-static {v4}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    return-void

    :cond_5
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->hasMore:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/novagrab/core/TabState;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lcom/novagrab/core/TabState;->blocked()Z

    move-result v1

    if-nez v1, :cond_7

    :cond_6
    const-string v4, "more: hasMore false"

    invoke-static {v4}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    return-void

    :cond_7
    const/4 v3, 0x2

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->pages:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->pages:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    :cond_8
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "more: pn="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    const-string v4, "archive"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-direct {p0, v3}, Lcom/novagrab/ui/AuthorActivity;->loadArchive(I)V

    return-void

    :cond_9
    iget-wide v0, p0, Lcom/novagrab/ui/AuthorActivity;->favMediaId:J

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/novagrab/ui/AuthorActivity;->loadFavPage(JIZ)V

    return-void
.end method

.method private newBili()Lcom/novagrab/core/BiliApi;
    .locals 3

    .line 165
    new-instance v0, Lcom/novagrab/core/BiliApi;

    new-instance v1, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v1}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    invoke-static {p0}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v2

    invoke-virtual {v2}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object v2

    invoke-static {p0}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object p0

    invoke-virtual {p0}, Lcom/novagrab/net/Prefs;->buvid()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/novagrab/core/BiliApi;-><init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/Creds;Ljava/lang/String;)V

    return-object v0
.end method

.method private note(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 584
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 585
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 586
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 587
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 588
    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f01000b

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-object v0
.end method

.method private openBrowser()V
    .locals 3

    .line 701
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->resolvedMid:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/AuthorLink;->spaceUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/AuthorLink;->checkUrl(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object v0

    .line 702
    iget-boolean v1, v0, Lcom/novagrab/core/AuthorLink$Check;->ok:Z

    if-nez v1, :cond_0

    .line 703
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u94fe\u63a5\u4e0d\u5408\u6cd5\uff0c\u6ca1\u6709\u8df3\u8f6c\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/novagrab/core/AuthorLink$Check;->reason:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 706
    :cond_0
    iget-object v0, v0, Lcom/novagrab/core/AuthorLink$Check;->mid:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/AuthorLink;->spaceUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method private openItem(Lcom/novagrab/core/AuthorPage$Item;)V
    .locals 3

    .line 636
    invoke-static {p1}, Lcom/novagrab/core/ItemTarget;->of(Lcom/novagrab/core/AuthorPage$Item;)Lcom/novagrab/core/ItemTarget;

    move-result-object v0

    .line 637
    invoke-virtual {v0}, Lcom/novagrab/core/ItemTarget;->ready()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 638
    iget-object p1, v0, Lcom/novagrab/core/ItemTarget;->url:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/novagrab/core/ItemTarget;->describe()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/novagrab/ui/AuthorActivity;->parseInApp(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v1, "opus"

    .line 643
    iget-object v2, v0, Lcom/novagrab/core/ItemTarget;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, v0, Lcom/novagrab/core/ItemTarget;->value:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v0, ""

    :goto_0
    invoke-direct {p0, v0, p1}, Lcom/novagrab/ui/AuthorActivity;->openOpus(Ljava/lang/String;Lcom/novagrab/core/AuthorPage$Item;)V

    return-void
.end method

.method private openOpus(Ljava/lang/String;Lcom/novagrab/core/AuthorPage$Item;)V
    .locals 4

    .line 647
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/novagrab/ui/OpusActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "oid"

    .line 648
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, ""

    if-nez p2, :cond_0

    move-object v1, p1

    goto :goto_0

    .line 649
    :cond_0
    iget-object v1, p2, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    :goto_0
    const-string v2, "seedTitle"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-nez p2, :cond_1

    move-object v1, p1

    goto :goto_1

    .line 650
    :cond_1
    iget-object v1, p2, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    invoke-static {v1}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    const-string v2, "seedCover"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-nez p2, :cond_2

    const-wide/16 v1, 0x0

    goto :goto_2

    .line 651
    :cond_2
    iget-wide v1, p2, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    :goto_2
    const-string v3, "seedPubdate"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    if-nez p2, :cond_3

    const-wide/16 v1, -0x1

    goto :goto_3

    .line 652
    :cond_3
    iget-wide v1, p2, Lcom/novagrab/core/AuthorPage$Item;->like:J

    :goto_3
    const-string v3, "seedLike"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    if-nez p2, :cond_4

    goto :goto_4

    .line 653
    :cond_4
    iget-object p1, p2, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    :goto_4
    const-string p2, "seedJump"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 654
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private openSpace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 211
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->resolvedMid:Ljava/lang/String;

    .line 212
    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity;->resolvedSource:Ljava/lang/String;

    .line 213
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->manualBox:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 214
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->btnBrowser:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 215
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->uidSource:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UID "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    iget-object p2, p0, Lcom/novagrab/ui/AuthorActivity;->urlText:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u4e3b\u9875\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/novagrab/core/AuthorLink;->spaceUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "dynamic"

    .line 217
    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->loadTab(Ljava/lang/String;)V

    .line 218
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->loadCard()V

    return-void
.end method

.method private openUrl(Ljava/lang/String;)V
    .locals 2

    .line 692
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "\u6ca1\u6709\u53ef\u7528\u7684\u6d4f\u89c8\u5668"

    .line 694
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private parseInApp(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 658
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6b63\u5728\u89e3\u6790\uff08"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\uff09\u2026"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 659
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object p2

    new-instance v0, Lcom/novagrab/ui/AuthorActivity$17;

    invoke-direct {v0, p0, p1}, Lcom/novagrab/ui/AuthorActivity$17;-><init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static put(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private render()V
    .locals 4

    .line 458
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 459
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/novagrab/core/TabState;

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    .line 460
    :goto_0
    sget-object v1, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    if-ne v0, v1, :cond_1

    .line 461
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u52a0\u8f7d\u4e2d\u2026\uff08"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/ui/AuthorActivity;->tabLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/novagrab/ui/AuthorActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 463
    :cond_1
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->httpLines:Ljava/util/Map;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 464
    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    if-nez v1, :cond_2

    const-string v1, ""

    :cond_2
    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3}, Lcom/novagrab/core/TabState;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 465
    invoke-direct {p0, v1}, Lcom/novagrab/ui/AuthorActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 466
    sget-object v2, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq v0, v2, :cond_3

    sget-object v2, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    if-eq v0, v2, :cond_3

    .line 467
    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f01000d

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 468
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 469
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const-string v1, "\u91cd\u8bd5\u8fd9\u4e2a tab"

    .line 470
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 471
    new-instance v1, Lcom/novagrab/ui/AuthorActivity$14;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/AuthorActivity$14;-><init>(Lcom/novagrab/ui/AuthorActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 474
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 479
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->notes:Ljava/util/Map;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 480
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_4
    const-string v0, "fav"

    .line 481
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->renderFavChips()V

    .line 482
    :cond_5
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->renderList(Ljava/lang/String;)V

    .line 483
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/novagrab/core/TabState;

    if-eqz v0, :cond_6

    sget-object v1, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq v0, v1, :cond_6

    sget-object v1, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    if-eq v0, v1, :cond_6

    sget-object v1, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    if-eq v0, v1, :cond_6

    goto :goto_2

    :cond_6
    return-void

    :goto_2
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/novagrab/ui/AuthorActivity;->diagView(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private renderFavChips()V
    .locals 11

    .line 487
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->folders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 488
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 489
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 490
    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {p0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v1, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 491
    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity;->folders:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/novagrab/core/SpaceApi$Folder;

    .line 492
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 493
    invoke-virtual {v4}, Lcom/novagrab/core/SpaceApi$Folder;->lineText()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v6, 0x41400000    # 12.0f

    .line 494
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 495
    invoke-static {p0, v7}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {p0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v7}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v5, v8, v10, v7, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 496
    iget-wide v7, v4, Lcom/novagrab/core/SpaceApi$Folder;->id:J

    iget-wide v9, p0, Lcom/novagrab/ui/AuthorActivity;->favMediaId:J

    cmp-long v7, v7, v9

    if-nez v7, :cond_1

    const/4 v7, 0x1

    goto :goto_1

    :cond_1
    move v7, v1

    .line 497
    :goto_1
    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    if-eqz v7, :cond_2

    const v9, 0x7f010002

    goto :goto_2

    :cond_2
    const v9, 0x7f01000a

    :goto_2
    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getColor(I)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v7, :cond_3

    const/4 v7, 0x0

    const v8, 0x7f010004

    .line 498
    invoke-static {p0, v8, v8, v6, v7}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    goto :goto_3

    :cond_3
    const v7, 0x7f010003

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x7f010008

    .line 499
    invoke-static {p0, v9, v7, v6, v8}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    .line 498
    :goto_3
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 500
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 502
    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 503
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    new-instance v6, Lcom/novagrab/ui/AuthorActivity$15;

    invoke-direct {v6, p0, v4}, Lcom/novagrab/ui/AuthorActivity$15;-><init>(Lcom/novagrab/ui/AuthorActivity;Lcom/novagrab/core/SpaceApi$Folder;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 515
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    .line 517
    :cond_4
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 518
    invoke-virtual {v2, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 519
    invoke-virtual {v2, v0}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 520
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 521
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5f53\u524d\u6536\u85cf\u5939\uff1a\u300c"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->favTitle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u300d\uff0c\u5171 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->folders:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u4e2a\uff0c\u70b9\u6807\u7b7e\u5207\u6362\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/novagrab/ui/AuthorActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private renderList(Ljava/lang/String;)V
    .locals 3

    .line 525
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_2

    .line 526
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 531
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/novagrab/core/AuthorPage$Item;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/novagrab/ui/AuthorActivity;->itemView(Lcom/novagrab/core/AuthorPage$Item;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 532
    :cond_1
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->footer(Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 527
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/novagrab/core/TabState;

    .line 528
    sget-object v1, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq v0, v1, :cond_3

    sget-object v1, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    if-ne v0, v1, :cond_4

    :cond_3
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->emptyText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_4
    return-void
.end method

.method private retry(Ljava/lang/String;)V
    .locals 2

    .line 564
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 565
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->loaded:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 566
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 567
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->hasMore:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 568
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->pages:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 569
    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->loadTab(Ljava/lang/String;)V

    return-void
.end method

.method private runChain()V
    .locals 3

    .line 178
    iget-boolean v0, p0, Lcom/novagrab/ui/AuthorActivity;->locating:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 179
    iput-boolean v0, p0, Lcom/novagrab/ui/AuthorActivity;->locating:Z

    .line 180
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->uidSource:Landroid/widget/TextView;

    const-string v1, "\u89e3\u6790\u63a5\u53e3\u6ca1\u7ed9 UID\uff0c\u6b63\u5728\u9010\u7ea7\u515c\u5e95\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 181
    invoke-static {p0}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object v0

    invoke-static {p0}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object v1

    invoke-virtual {v1}, Lcom/novagrab/net/Prefs;->buvid()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/novagrab/core/Creds;->cookieHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 182
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/AuthorActivity$7;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/AuthorActivity$7;-><init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private saveManual()V
    .locals 5

    .line 231
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->manualInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/AuthorLink;->fromUserInput(Ljava/lang/String;)Lcom/novagrab/core/AuthorLink$Check;

    move-result-object v0

    .line 232
    iget-boolean v1, v0, Lcom/novagrab/core/AuthorLink$Check;->ok:Z

    if-nez v1, :cond_0

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->manualHint:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u4e0d\u80fd\u7528\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/novagrab/core/AuthorLink$Check;->reason:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 233
    :cond_0
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->cache:Lcom/novagrab/core/MidCache;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->bvid:Ljava/lang/String;

    iget-object v3, v0, Lcom/novagrab/core/AuthorLink$Check;->mid:Ljava/lang/String;

    const-string v4, "\u624b\u52a8\u586b\u5199"

    invoke-virtual {v1, v2, v3, v4}, Lcom/novagrab/core/MidCache;->put(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 234
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->manualInput:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 235
    iget-object v1, v0, Lcom/novagrab/core/AuthorLink$Check;->mid:Ljava/lang/String;

    const-string v2, "\u624b\u52a8\u586b\u5199\uff08\u6309\u89c6\u9891\u7f13\u5b58\uff09"

    invoke-direct {p0, v1, v2}, Lcom/novagrab/ui/AuthorActivity;->openSpace(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u5df2\u7528 UID "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/novagrab/core/AuthorLink$Check;->mid:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private showManual(Ljava/lang/String;)V
    .locals 3

    .line 221
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->name:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->fallbackName:Ljava/lang/String;

    const-string v2, "\u4f5c\u8005"

    invoke-static {v1, v2}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->uidSource:Landroid/widget/TextView;

    const-string v1, "\u6ca1\u80fd\u4ece\u89e3\u6790\u7ed3\u679c\u91cc\u53d6\u5230\u4f5c\u8005 UID"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 223
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->manualBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 224
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->manualHint:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    const-string p1, "\u81ea\u52a8\u53d6 UID \u5931\u8d25\uff0c\u53ef\u4ee5\u624b\u52a8\u586b\u4e00\u4e2a\u3002"

    :cond_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->btnBrowser:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 226
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 227
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    const-string v0, "\u6ca1\u6709\u5408\u6cd5 UID \u5c31\u4e0d\u62fc\u94fe\u63a5\u3001\u4e5f\u4e0d\u8bf7\u6c42\u7a7a\u95f4\u63a5\u53e3\u3002\u628a\u4e0a\u9762\u7684\u8bca\u65ad\u884c\u53d1\u7ed9\u6211\uff0c\u6216\u624b\u52a8\u586b UID / \u4e3b\u9875\u94fe\u63a5\u3002"

    invoke-direct {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private switchTab(Ljava/lang/String;)V
    .locals 6

    .line 242
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->scrollY:Ljava/util/Map;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    :cond_0
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->current:Ljava/lang/String;

    .line 244
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->tabs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 245
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 246
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-eqz v2, :cond_1

    const v5, 0x7f01000a

    goto :goto_1

    :cond_1
    const v5, 0x7f01000b

    :goto_1
    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 247
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_0

    .line 249
    :cond_2
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->loaded:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->states:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_2

    .line 250
    :cond_3
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->render()V

    goto :goto_3

    .line 249
    :cond_4
    :goto_2
    invoke-direct {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->loadTab(Ljava/lang/String;)V

    .line 251
    :goto_3
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->scrollY:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->scrollY:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_4

    :cond_5
    const/4 p1, 0x0

    .line 252
    :goto_4
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/novagrab/ui/AuthorActivity$8;

    invoke-direct {v1, p0, p1}, Lcom/novagrab/ui/AuthorActivity$8;-><init>(Lcom/novagrab/ui/AuthorActivity;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static tabLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "dynamic"

    .line 717
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u52a8\u6001"

    return-object p0

    :cond_0
    const-string v0, "archive"

    .line 718
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "\u6295\u7a3f"

    return-object p0

    :cond_1
    const-string v0, "fav"

    .line 719
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "\u6536\u85cf"

    return-object p0

    :cond_2
    const-string v0, "like"

    .line 720
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "\u70b9\u8d5e"

    :cond_3
    return-object p0
.end method

.method private tryResolve()V
    .locals 4

    .line 171
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->cache:Lcom/novagrab/core/MidCache;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->bvid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/novagrab/core/MidCache;->get(Ljava/lang/String;)Lcom/novagrab/core/MidCache$Entry;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 172
    iget-object v1, v0, Lcom/novagrab/core/MidCache$Entry;->mid:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u7f13\u5b58\uff08"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/novagrab/core/MidCache$Entry;->source:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/novagrab/ui/AuthorActivity;->openSpace(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->ownerMid:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/AuthorLink;->validMid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->ownerMid:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u7b2c 1 \u7ea7 \u00b7 \u89e3\u6790\u63a5\u53e3 owner.mid"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/ui/AuthorActivity;->openSpace(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 174
    :cond_1
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->runChain()V

    return-void
.end method

.method private updateCounts()V
    .locals 5

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6295\u7a3f "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 440
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    const-string v2, "archive"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, -0x1

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->items:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 441
    :goto_0
    iget-object v4, p0, Lcom/novagrab/ui/AuthorActivity;->totals:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity;->totals:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_1
    const-string v2, "\u2014"

    if-gez v1, :cond_2

    move-object v1, v2

    goto :goto_1

    :cond_2
    if-ltz v3, :cond_3

    .line 443
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u6536\u85cf\u5939 "

    .line 444
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 445
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->folders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->folders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 446
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity;->tabCounts:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 92
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/high16 p1, 0x7f040000

    .line 93
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->setContentView(I)V

    const p1, 0x7f030004

    .line 95
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->avatar:Landroid/widget/ImageView;

    const p1, 0x7f030034

    .line 96
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->name:Landroid/widget/TextView;

    const p1, 0x7f03004e

    .line 97
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->uidSource:Landroid/widget/TextView;

    const p1, 0x7f030048

    .line 98
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->tabCounts:Landroid/widget/TextView;

    const p1, 0x7f030056

    .line 98
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->statFans:Landroid/widget/TextView;

    const p1, 0x7f030058

    .line 98
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->statFollow:Landroid/widget/TextView;

    const p1, 0x7f030054

    .line 98
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->statArchive:Landroid/widget/TextView;

    const p1, 0x7f030052

    .line 98
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->signText:Landroid/widget/TextView;

    const p1, 0x7f030031

    .line 99
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->manualHint:Landroid/widget/TextView;

    const p1, 0x7f030032

    .line 100
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->manualInput:Landroid/widget/EditText;

    const p1, 0x7f030030

    .line 101
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->manualBox:Landroid/widget/LinearLayout;

    const p1, 0x7f030022

    .line 102
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->contentBox:Landroid/widget/LinearLayout;

    const p1, 0x7f030023

    .line 103
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->scroll:Landroid/widget/ScrollView;

    const p1, 0x7f03004f

    .line 104
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->urlText:Landroid/widget/TextView;

    const p1, 0x7f030018

    .line 105
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->btnManualSave:Landroid/widget/Button;

    const p1, 0x7f03000b

    .line 106
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->btnClearCache:Landroid/widget/Button;

    const p1, 0x7f030010

    .line 107
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->btnCopyLink:Landroid/widget/Button;

    const p1, 0x7f030009

    .line 108
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->btnBrowser:Landroid/widget/Button;

    .line 110
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->tabs:Ljava/util/Map;

    const v0, 0x7f030049

    invoke-virtual {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "dynamic"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->tabs:Ljava/util/Map;

    const v0, 0x7f030047

    invoke-virtual {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "archive"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->tabs:Ljava/util/Map;

    const v0, 0x7f03004a

    invoke-virtual {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "fav"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->tabs:Ljava/util/Map;

    const v0, 0x7f03004b

    invoke-virtual {p0, v0}, Lcom/novagrab/ui/AuthorActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v1, "like"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->tabs:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 115
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity;->tabs:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    new-instance v2, Lcom/novagrab/ui/AuthorActivity$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/AuthorActivity$1;-><init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 120
    :cond_0
    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "mid"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->ownerMid:Ljava/lang/String;

    .line 121
    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "bvid"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->bvid:Ljava/lang/String;

    .line 122
    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "aid"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->aid:Ljava/lang/String;

    .line 123
    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "name"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->fallbackName:Ljava/lang/String;

    .line 124
    invoke-virtual {p0}, Lcom/novagrab/ui/AuthorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "face"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->fallbackFace:Ljava/lang/String;

    .line 125
    new-instance p1, Lcom/novagrab/core/MidCache;

    new-instance v0, Lcom/novagrab/net/MidPrefs;

    invoke-direct {v0, p0}, Lcom/novagrab/net/MidPrefs;-><init>(Landroid/content/Context;)V

    invoke-direct {p1, v0}, Lcom/novagrab/core/MidCache;-><init>(Lcom/novagrab/core/MidStore;)V

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->cache:Lcom/novagrab/core/MidCache;

    .line 126
    new-instance p1, Lcom/novagrab/core/SpaceApi;

    new-instance v0, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v0}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->newBili()Lcom/novagrab/core/BiliApi;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/novagrab/core/SpaceApi;-><init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/BiliApi;)V

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->api:Lcom/novagrab/core/SpaceApi;

    .line 128
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->name:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->fallbackName:Ljava/lang/String;

    const-string v1, "\u4f5c\u8005"

    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->fallbackFace:Ljava/lang/String;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 130
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->avatar:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity;->fallbackFace:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x43700000    # 240.0f

    invoke-static {p0, v1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/novagrab/ui/ImageLoader;->load(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 132
    :cond_1
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->uidSource:Landroid/widget/TextView;

    const-string v0, "\u6b63\u5728\u5b9a\u4f4d\u4f5c\u8005 UID\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->tabCounts:Landroid/widget/TextView;

    const-string v0, "\u6295\u7a3f \u2014 \u00b7 \u6536\u85cf\u5939 \u2014"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->btnCopyLink:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/AuthorActivity$2;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/AuthorActivity$2;-><init>(Lcom/novagrab/ui/AuthorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->btnBrowser:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/AuthorActivity$3;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/AuthorActivity$3;-><init>(Lcom/novagrab/ui/AuthorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->btnManualSave:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/AuthorActivity$4;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/AuthorActivity$4;-><init>(Lcom/novagrab/ui/AuthorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->btnClearCache:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/AuthorActivity$5;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/AuthorActivity$5;-><init>(Lcom/novagrab/ui/AuthorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/novagrab/ui/AuthorActivity$6;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/AuthorActivity$6;-><init>(Lcom/novagrab/ui/AuthorActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 161
    invoke-direct {p0}, Lcom/novagrab/ui/AuthorActivity;->tryResolve()V

    return-void
.end method
