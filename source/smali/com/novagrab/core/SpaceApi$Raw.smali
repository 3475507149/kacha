.class public final Lcom/novagrab/core/SpaceApi$Raw;
.super Ljava/lang/Object;
.source "SpaceApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/SpaceApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Raw"
.end annotation


# instance fields
.field public code:J

.field public http:I

.field public httpLine:Ljava/lang/String;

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

.field public note:Ljava/lang/String;

.field public state:Lcom/novagrab/core/TabState;

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 341
    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$Raw;->url:Ljava/lang/String;

    const-wide/high16 v1, -0x8000000000000000L

    .line 343
    iput-wide v1, p0, Lcom/novagrab/core/SpaceApi$Raw;->code:J

    .line 344
    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$Raw;->note:Ljava/lang/String;

    .line 345
    sget-object v1, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    iput-object v1, p0, Lcom/novagrab/core/SpaceApi$Raw;->state:Lcom/novagrab/core/TabState;

    .line 346
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lcom/novagrab/core/SpaceApi$Raw;->json:Ljava/util/Map;

    .line 347
    iput-object v0, p0, Lcom/novagrab/core/SpaceApi$Raw;->httpLine:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public httpLine()Ljava/lang/String;
    .locals 0

    .line 349
    iget-object p0, p0, Lcom/novagrab/core/SpaceApi$Raw;->httpLine:Ljava/lang/String;

    return-object p0
.end method
