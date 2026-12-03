.class public final Lcom/novagrab/core/ItemTarget;
.super Ljava/lang/Object;
.source "ItemTarget.java"


# static fields
.field public static final KIND_AID:Ljava/lang/String; = "aid"

.field public static final KIND_BVID:Ljava/lang/String; = "bvid"

.field public static final KIND_NONE:Ljava/lang/String; = "none"

.field public static final KIND_OPUS:Ljava/lang/String; = "opus"


# instance fields
.field public final kind:Ljava/lang/String;

.field public final url:Ljava/lang/String;

.field public final value:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 2

    const-string v0, "none"

    const-string v1, ""

    .line 70
    invoke-direct {p0, v0, v1, v1}, Lcom/novagrab/core/ItemTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/novagrab/core/ItemTarget;->kind:Ljava/lang/String;

    .line 17
    iput-object p2, p0, Lcom/novagrab/core/ItemTarget;->value:Ljava/lang/String;

    .line 18
    iput-object p3, p0, Lcom/novagrab/core/ItemTarget;->url:Ljava/lang/String;

    return-void
.end method

.method public static of(Lcom/novagrab/core/AuthorPage$Item;)Lcom/novagrab/core/ItemTarget;
    .locals 4

    const-string v0, "none"

    const-string v1, ""

    if-nez p0, :cond_0

    .line 27
    new-instance p0, Lcom/novagrab/core/ItemTarget;

    invoke-direct {p0, v0, v1, v1}, Lcom/novagrab/core/ItemTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 28
    :cond_0
    iget-object v2, p0, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/core/ItemId;->bvid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 29
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v2, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/core/ItemId;->bvid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 30
    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    new-instance p0, Lcom/novagrab/core/ItemTarget;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://www.bilibili.com/video/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bvid"

    invoke-direct {p0, v1, v2, v0}, Lcom/novagrab/core/ItemTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 31
    :cond_2
    iget-object v2, p0, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/core/ItemId;->aid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 32
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v2, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/core/ItemId;->aid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 33
    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    new-instance p0, Lcom/novagrab/core/ItemTarget;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://www.bilibili.com/video/av"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "aid"

    invoke-direct {p0, v1, v2, v0}, Lcom/novagrab/core/ItemTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 34
    :cond_4
    iget-object v2, p0, Lcom/novagrab/core/AuthorPage$Item;->opusId:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/core/ItemId;->digits(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 35
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v2, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/core/ItemId;->opusId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 36
    :cond_5
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    new-instance v0, Lcom/novagrab/core/ItemTarget;

    const-string v1, "opus"

    iget-object p0, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    invoke-direct {v0, v1, v2, p0}, Lcom/novagrab/core/ItemTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 37
    :cond_6
    new-instance p0, Lcom/novagrab/core/ItemTarget;

    invoke-direct {p0, v0, v1, v1}, Lcom/novagrab/core/ItemTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public static reasonText(Lcom/novagrab/core/ItemTarget;Lcom/novagrab/core/AuthorPage$Item;)Ljava/lang/String;
    .locals 3

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_0

    const-string v1, "opus"

    .line 50
    iget-object v2, p0, Lcom/novagrab/core/ItemTarget;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "\u8fd9\u6761\u662f\u52a8\u6001\uff08opus "

    .line 51
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/core/ItemTarget;->value:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff09\uff0c\u63a5\u53e3\u6ca1\u7ed9 bvid\uff0c\u4e5f\u6ca1\u7ed9 aid\u3002\n\u5b83\u4e0d\u662f\u89c6\u9891\uff0c\u4f1a\u8fdb\u5e94\u7528\u5185\u7684\u52a8\u6001\u8be6\u60c5\u9875\uff0c\u4e0d\u9700\u8981\u89c6\u9891 id\u3002"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string p0, "\u8fd9\u6761\u6ca1\u6709\u53ef\u89e3\u6790\u7684\u89c6\u9891 id\uff1a\u7f3a bvid\uff0c\u4e5f\u7f3a aid\u3002"

    .line 54
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_1

    .line 55
    iget-object p0, p1, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    if-eqz p0, :cond_1

    iget-object p0, p1, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "\n\u63a5\u53e3\u53ea\u7ed9\u4e86\u8df3\u8f6c\u5730\u5740\uff1a"

    .line 56
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p1, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    :goto_0
    const-string p0, "\n\u53ef\u4ee5\u628a\u94fe\u63a5\u7c98\u5230\u9996\u9875\u81ea\u5df1\u89e3\u6790\uff0c\u6216\u5728\u6d4f\u89c8\u5668\u91cc\u6253\u5f00\u3002"

    .line 59
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static withBvid(Ljava/lang/String;)Lcom/novagrab/core/ItemTarget;
    .locals 3

    .line 42
    invoke-static {p0}, Lcom/novagrab/core/ItemId;->bvid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 43
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p0, Lcom/novagrab/core/ItemTarget;

    const-string v0, "none"

    const-string v1, ""

    invoke-direct {p0, v0, v1, v1}, Lcom/novagrab/core/ItemTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 44
    :cond_0
    new-instance v0, Lcom/novagrab/core/ItemTarget;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://www.bilibili.com/video/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "bvid"

    invoke-direct {v0, v2, p0, v1}, Lcom/novagrab/core/ItemTarget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public describe()Ljava/lang/String;
    .locals 2

    const-string v0, "bvid"

    .line 64
    iget-object v1, p0, Lcom/novagrab/core/ItemTarget;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bvid "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/ItemTarget;->value:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string v0, "aid"

    .line 65
    iget-object v1, p0, Lcom/novagrab/core/ItemTarget;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "aid "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/ItemTarget;->value:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v0, "opus"

    .line 66
    iget-object v1, p0, Lcom/novagrab/core/ItemTarget;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "opus "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/ItemTarget;->value:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const-string p0, "\u65e0 id"

    return-object p0
.end method

.method public ok()Z
    .locals 1

    const-string v0, "none"

    .line 21
    iget-object p0, p0, Lcom/novagrab/core/ItemTarget;->kind:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public ready()Z
    .locals 2

    const-string v0, "bvid"

    .line 24
    iget-object v1, p0, Lcom/novagrab/core/ItemTarget;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "aid"

    iget-object p0, p0, Lcom/novagrab/core/ItemTarget;->kind:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
