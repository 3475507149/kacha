.class public final Lcom/novagrab/core/SpaceApi$R;
.super Ljava/lang/Object;
.source "SpaceApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/SpaceApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "R"
.end annotation


# instance fields
.field public code:J

.field public cursor:Ljava/lang/String;

.field public final folders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/SpaceApi$Folder;",
            ">;"
        }
    .end annotation
.end field

.field public hasMore:Z

.field public http:I

.field public final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/AuthorPage$Item;",
            ">;"
        }
    .end annotation
.end field

.field public json:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final key:Ljava/lang/String;

.field public note:Ljava/lang/String;

.field public page:I

.field public state:Lcom/novagrab/core/TabState;

.field public total:I

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 23
    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$R;->url:Ljava/lang/String;

    const-wide/high16 v1, -0x8000000000000000L

    .line 25
    iput-wide v1, p0, Lcom/novagrab/core/SpaceApi$R;->code:J

    .line 26
    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$R;->cursor:Ljava/lang/String;

    .line 27
    sget-object v0, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$R;->items:Ljava/util/List;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$R;->folders:Ljava/util/List;

    .line 32
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$R;->json:Ljava/util/Map;

    const/4 v0, -0x1

    .line 33
    iput v0, p0, Lcom/novagrab/core/SpaceApi$R;->total:I

    .line 35
    iput-object p1, p0, Lcom/novagrab/core/SpaceApi$R;->key:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public httpLine()Ljava/lang/String;
    .locals 5

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 39
    iget v1, p0, Lcom/novagrab/core/SpaceApi$R;->http:I

    if-lez v1, :cond_0

    const-string v1, "HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/novagrab/core/SpaceApi$R;->http:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string v1, "\u7f51\u7edc\u5931\u8d25"

    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    :goto_0
    iget-wide v1, p0, Lcom/novagrab/core/SpaceApi$R;->code:J

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v1, v1, v3

    if-eqz v1, :cond_1

    const-string v1, " \u00b7 code "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/novagrab/core/SpaceApi$R;->code:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 42
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public statusText()Ljava/lang/String;
    .locals 3

    .line 45
    iget-object v0, p0, Lcom/novagrab/core/SpaceApi$R;->state:Lcom/novagrab/core/TabState;

    iget-object v1, p0, Lcom/novagrab/core/SpaceApi$R;->key:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/novagrab/core/SpaceApi$R;->httpLine()Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Lcom/novagrab/core/SpaceApi$R;->note:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p0}, Lcom/novagrab/core/TabState;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
