.class public final Lcom/novagrab/core/AuthorPage$Item;
.super Ljava/lang/Object;
.source "AuthorPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/AuthorPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Item"
.end annotation


# instance fields
.field public aid:Ljava/lang/String;

.field public bvid:Ljava/lang/String;

.field public created:Ljava/lang/String;

.field public durationSec:J

.field public jumpUrl:Ljava/lang/String;

.field public like:J

.field public opusId:Ljava/lang/String;

.field public pic:Ljava/lang/String;

.field public play:J

.field public pubdate:J

.field public title:Ljava/lang/String;

.field public upper:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 26
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->aid:Ljava/lang/String;

    .line 30
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->opusId:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 34
    iput-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    .line 36
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->upper:Ljava/lang/String;

    const-wide/16 v1, -0x1

    .line 38
    iput-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->like:J

    .line 39
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    .line 41
    iput-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->play:J

    .line 42
    iput-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->durationSec:J

    .line 43
    iput-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->created:Ljava/lang/String;

    return-void
.end method

.method private static two(J)Ljava/lang/String;
    .locals 2

    const-wide/16 v0, 0xa

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public durationText()Ljava/lang/String;
    .locals 9

    .line 79
    iget-wide v0, p0, Lcom/novagrab/core/AuthorPage$Item;->durationSec:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gtz p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-wide/16 v2, 0x3c

    .line 80
    div-long v4, v0, v2

    rem-long/2addr v0, v2

    cmp-long p0, v4, v2

    const-string v6, ":"

    if-ltz p0, :cond_1

    .line 81
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    div-long v7, v4, v2

    invoke-virtual {p0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    rem-long/2addr v4, v2

    invoke-static {v4, v5}, Lcom/novagrab/core/AuthorPage$Item;->two(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Lcom/novagrab/core/AuthorPage$Item;->two(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 82
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Lcom/novagrab/core/AuthorPage$Item;->two(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public lineText()Ljava/lang/String;
    .locals 7

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 60
    iget-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->play:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-ltz v5, :cond_0

    invoke-static {v1, v2}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u64ad\u653e"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    :cond_0
    iget-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->like:J

    cmp-long v1, v1, v3

    const-string v2, " \u00b7 "

    if-ltz v1, :cond_2

    .line 62
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    :cond_1
    iget-wide v5, p0, Lcom/novagrab/core/AuthorPage$Item;->like:J

    invoke-static {v5, v6}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u8d5e"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    :cond_2
    iget-wide v5, p0, Lcom/novagrab/core/AuthorPage$Item;->durationSec:J

    cmp-long v1, v5, v3

    if-lez v1, :cond_4

    .line 66
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    :cond_3
    invoke-virtual {p0}, Lcom/novagrab/core/AuthorPage$Item;->durationText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    :cond_4
    invoke-virtual {p0}, Lcom/novagrab/core/AuthorPage$Item;->pubdateText()Ljava/lang/String;

    move-result-object v1

    .line 70
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    .line 71
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_5

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    :cond_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, p0, Lcom/novagrab/core/AuthorPage$Item;->upper:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    iget-object p0, p0, Lcom/novagrab/core/AuthorPage$Item;->upper:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public metaText()Ljava/lang/String;
    .locals 5

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 89
    iget-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->play:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    const-string v1, "\u64ad\u653e "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->play:J

    invoke-static {v1, v2}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    :cond_0
    iget-wide v1, p0, Lcom/novagrab/core/AuthorPage$Item;->durationSec:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_1

    const-string v1, "  \u00b7  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p0}, Lcom/novagrab/core/AuthorPage$Item;->durationText()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 91
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public pubdateText()Ljava/lang/String;
    .locals 6

    .line 52
    iget-wide v0, p0, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const-string p0, ""

    return-object p0

    .line 53
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    sget-object v2, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 54
    new-instance v1, Ljava/util/Date;

    iget-wide v2, p0, Lcom/novagrab/core/AuthorPage$Item;->pubdate:J

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public url()Ljava/lang/String;
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lcom/novagrab/core/AuthorPage$Item;->jumpUrl:Ljava/lang/String;

    return-object p0

    .line 47
    :cond_0
    iget-object v0, p0, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://www.bilibili.com/video/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, ""

    return-object p0
.end method
