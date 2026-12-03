.class public final Lcom/novagrab/core/OpusDetail;
.super Ljava/lang/Object;
.source "OpusDetail.java"


# instance fields
.field public author:Ljava/lang/String;

.field public authorFace:Ljava/lang/String;

.field public comment:J

.field public forward:J

.field public http:I

.field public like:J

.field public note:Ljava/lang/String;

.field public oid:Ljava/lang/String;

.field public final pics:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public pubdate:J

.field public state:Lcom/novagrab/core/TabState;

.field public text:Ljava/lang/String;

.field public url:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 19
    iput-object v0, p0, Lcom/novagrab/core/OpusDetail;->oid:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Lcom/novagrab/core/OpusDetail;->author:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Lcom/novagrab/core/OpusDetail;->authorFace:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/novagrab/core/OpusDetail;->text:Ljava/lang/String;

    .line 23
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/novagrab/core/OpusDetail;->pics:Ljava/util/List;

    const-wide/16 v1, -0x1

    .line 24
    iput-wide v1, p0, Lcom/novagrab/core/OpusDetail;->pubdate:J

    .line 25
    iput-wide v1, p0, Lcom/novagrab/core/OpusDetail;->like:J

    .line 26
    iput-wide v1, p0, Lcom/novagrab/core/OpusDetail;->comment:J

    .line 27
    iput-wide v1, p0, Lcom/novagrab/core/OpusDetail;->forward:J

    .line 29
    iput-object v0, p0, Lcom/novagrab/core/OpusDetail;->url:Ljava/lang/String;

    .line 30
    sget-object v1, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    iput-object v1, p0, Lcom/novagrab/core/OpusDetail;->state:Lcom/novagrab/core/TabState;

    .line 31
    iput-object v0, p0, Lcom/novagrab/core/OpusDetail;->note:Ljava/lang/String;

    return-void
.end method

.method public static fromItem(Lcom/novagrab/core/AuthorPage$Item;)Lcom/novagrab/core/OpusDetail;
    .locals 3

    .line 102
    new-instance v0, Lcom/novagrab/core/OpusDetail;

    invoke-direct {v0}, Lcom/novagrab/core/OpusDetail;-><init>()V

    const-string v1, ""

    if-nez p0, :cond_0

    move-object v2, v1

    goto :goto_0

    .line 103
    :cond_0
    iget-object v2, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    :goto_0
    invoke-static {v2}, Lcom/novagrab/core/ItemId;->opusId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/novagrab/core/OpusDetail;->oid:Ljava/lang/String;

    if-eqz p0, :cond_3

    .line 105
    iget-object v2, p0, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    :goto_1
    iput-object v1, v0, Lcom/novagrab/core/OpusDetail;->text:Ljava/lang/String;

    .line 106
    iget-object v1, p0, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v0, Lcom/novagrab/core/OpusDetail;->pics:Ljava/util/List;

    iget-object v2, p0, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    :cond_2
    iget-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    iput-wide v1, v0, Lcom/novagrab/core/OpusDetail;->pubdate:J

    .line 108
    iget-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->like:J

    iput-wide v1, v0, Lcom/novagrab/core/OpusDetail;->like:J

    .line 109
    sget-object p0, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    iput-object p0, v0, Lcom/novagrab/core/OpusDetail;->state:Lcom/novagrab/core/TabState;

    :cond_3
    return-object v0
.end method

.method public static parse(Ljava/util/Map;ILjava/lang/String;)Lcom/novagrab/core/OpusDetail;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;I",
            "Ljava/lang/String;",
            ")",
            "Lcom/novagrab/core/OpusDetail;"
        }
    .end annotation

    .line 53
    new-instance v0, Lcom/novagrab/core/OpusDetail;

    invoke-direct {v0}, Lcom/novagrab/core/OpusDetail;-><init>()V

    .line 54
    iput p1, v0, Lcom/novagrab/core/OpusDetail;->http:I

    .line 55
    iput-object p2, v0, Lcom/novagrab/core/OpusDetail;->url:Ljava/lang/String;

    const-string p1, "data"

    .line 56
    invoke-static {p0, p1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "item"

    invoke-static {p0, p1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "id_str"

    const-string p2, ""

    .line 57
    invoke-static {p0, p1, p2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/novagrab/core/OpusDetail;->oid:Ljava/lang/String;

    .line 58
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "modules"

    .line 59
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 60
    invoke-static {v1}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "module_type"

    .line 61
    invoke-static {v1, v2, p2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "MODULE_TYPE_AUTHOR"

    .line 62
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-wide/16 v4, -0x1

    if-eqz v3, :cond_1

    const-string v2, "module_author"

    .line 63
    invoke-static {v1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "name"

    .line 64
    invoke-static {v1, v2, p2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/novagrab/core/OpusDetail;->author:Ljava/lang/String;

    const-string v2, "face"

    .line 65
    invoke-static {v1, v2, p2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/novagrab/core/OpusDetail;->authorFace:Ljava/lang/String;

    const-string v2, "pub_ts"

    .line 66
    invoke-static {v1, v2, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    .line 67
    iput-wide v1, v0, Lcom/novagrab/core/OpusDetail;->pubdate:J

    goto :goto_0

    :cond_1
    const-string v3, "MODULE_TYPE_CONTENT"

    .line 68
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    const-string v2, "module_content"

    .line 69
    invoke-static {v1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "paragraphs"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 70
    invoke-static {v2}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    .line 71
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "text"

    .line 72
    invoke-static {v2, v4}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    const-string v5, "nodes"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 73
    invoke-static {v5}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    const-string v6, "word"

    .line 74
    invoke-static {v5, v6}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    const-string v6, "words"

    invoke-static {v5, v6, p2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 75
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 77
    :cond_4
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_6

    .line 78
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_5

    const/16 v4, 0xa

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 79
    :cond_5
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_6
    const-string v3, "pic"

    .line 81
    invoke-static {v2, v3}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    const-string v3, "pics"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 82
    invoke-static {v3}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    const-string v5, "url"

    invoke-static {v4, v5, p2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 83
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-static {v3}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "src"

    invoke-static {v3, v4, p2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 84
    :cond_8
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, v0, Lcom/novagrab/core/OpusDetail;->pics:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    const-string v3, "MODULE_TYPE_STAT"

    .line 87
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "module_stat"

    .line 88
    invoke-static {v1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "like"

    .line 89
    invoke-static {v1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    const-string v3, "count"

    invoke-static {v2, v3, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, v0, Lcom/novagrab/core/OpusDetail;->like:J

    const-string v2, "comment"

    .line 90
    invoke-static {v1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v2, v3, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, v0, Lcom/novagrab/core/OpusDetail;->comment:J

    const-string v2, "forward"

    .line 91
    invoke-static {v1, v2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v1, v3, v4, v5}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/novagrab/core/OpusDetail;->forward:J

    goto/16 :goto_0

    .line 94
    :cond_a
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/novagrab/core/OpusDetail;->text:Ljava/lang/String;

    .line 95
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_b

    iget-object p0, v0, Lcom/novagrab/core/OpusDetail;->pics:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_b

    const-string p0, "\u8fd9\u6761\u52a8\u6001\u63a5\u53e3\u91cc\u6ca1\u6709\u6b63\u6587\u4e5f\u6ca1\u6709\u56fe\u7247"

    iput-object p0, v0, Lcom/novagrab/core/OpusDetail;->note:Ljava/lang/String;

    .line 96
    :cond_b
    sget-object p0, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    iput-object p0, v0, Lcom/novagrab/core/OpusDetail;->state:Lcom/novagrab/core/TabState;

    return-object v0
.end method


# virtual methods
.method public dateText()Ljava/lang/String;
    .locals 2

    .line 42
    iget-wide v0, p0, Lcom/novagrab/core/OpusDetail;->pubdate:J

    invoke-static {v0, v1}, Lcom/novagrab/core/Formats;->date(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public statText()Ljava/lang/String;
    .locals 7

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 46
    iget-wide v1, p0, Lcom/novagrab/core/OpusDetail;->like:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-ltz v5, :cond_0

    invoke-static {v1, v2}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u8d5e"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    :cond_0
    iget-wide v1, p0, Lcom/novagrab/core/OpusDetail;->comment:J

    cmp-long v1, v1, v3

    const-string v2, " \u00b7 "

    if-ltz v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    iget-wide v5, p0, Lcom/novagrab/core/OpusDetail;->comment:J

    invoke-static {v5, v6}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u8bc4\u8bba"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    :cond_2
    iget-wide v5, p0, Lcom/novagrab/core/OpusDetail;->forward:J

    cmp-long v1, v5, v3

    if-ltz v1, :cond_4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    iget-wide v1, p0, Lcom/novagrab/core/OpusDetail;->forward:J

    invoke-static {v1, v2}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u8f6c\u53d1"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public title()Ljava/lang/String;
    .locals 3

    .line 34
    iget-object v0, p0, Lcom/novagrab/core/OpusDetail;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "\u52a8\u6001"

    if-nez v0, :cond_3

    .line 35
    iget-object v0, p0, Lcom/novagrab/core/OpusDetail;->text:Ljava/lang/String;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v2, 0x0

    .line 36
    iget-object p0, p0, Lcom/novagrab/core/OpusDetail;->text:Ljava/lang/String;

    if-lez v0, :cond_0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 37
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x28

    if-le v0, v1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2026"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, p0

    :goto_0
    return-object v1

    .line 39
    :cond_3
    iget-object p0, p0, Lcom/novagrab/core/OpusDetail;->pics:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_1

    :cond_4
    const-string v1, "\u56fe\u7247\u52a8\u6001"

    :goto_1
    return-object v1
.end method
