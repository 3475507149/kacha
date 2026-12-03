.class public final Lcom/novagrab/core/DmFetch$Result;
.super Ljava/lang/Object;
.source "DmFetch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/DmFetch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public bytes:I

.field public channel:Ljava/lang/String;

.field public http:I

.field public final log:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public segCount:I

.field public segments:I

.field public set:Lcom/novagrab/core/DanmakuSet;

.field public statCount:J

.field public state:Lcom/novagrab/core/DmFetch$State;

.field public url:Ljava/lang/String;

.field public xmlCount:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Lcom/novagrab/core/DanmakuSet;

    invoke-direct {v0}, Lcom/novagrab/core/DanmakuSet;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    .line 19
    sget-object v0, Lcom/novagrab/core/DmFetch$State;->NET_ERROR:Lcom/novagrab/core/DmFetch$State;

    iput-object v0, p0, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    const-string v0, ""

    .line 20
    iput-object v0, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Lcom/novagrab/core/DmFetch$Result;->url:Ljava/lang/String;

    const/4 v0, -0x1

    .line 26
    iput v0, p0, Lcom/novagrab/core/DmFetch$Result;->xmlCount:I

    .line 27
    iput v0, p0, Lcom/novagrab/core/DmFetch$Result;->segCount:I

    const-wide/16 v0, -0x1

    .line 28
    iput-wide v0, p0, Lcom/novagrab/core/DmFetch$Result;->statCount:J

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public text()Ljava/lang/String;
    .locals 7

    .line 32
    sget-object v0, Lcom/novagrab/core/DmFetch$2;->$SwitchMap$com$novagrab$core$DmFetch$State:[I

    iget-object v1, p0, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    invoke-virtual {v1}, Lcom/novagrab/core/DmFetch$State;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const-string v1, "\uff09\u3002"

    const-string v2, "\uff09\uff0c\u4e0d\u662f\u6ca1\u6709\u5f39\u5e55\u3002"

    const-wide/16 v3, 0x0

    const-string v5, ""

    const-string v6, "\uff0cHTTP "

    packed-switch v0, :pswitch_data_0

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u5f39\u5e55\u8bf7\u6c42\u6ca1\u901a\uff08\u901a\u9053 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 59
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u5f39\u5e55\u63a5\u53e3\u8fd4\u56de HTTP "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/novagrab/core/DmFetch$Result;->http:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\uff08\u901a\u9053 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 57
    :pswitch_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5f39\u5e55\u63a5\u53e3\u8fd4\u56de\u7684\u7ed3\u6784\u4e0d\u8ba4\u8bc6\uff08\u901a\u9053 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/novagrab/core/DmFetch$Result;->http:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\uff09\uff1a\u89e3\u538b\u540e\u4e0d\u662f\u5f39\u5e55 XML\uff0c\u53ef\u80fd\u63a5\u53e3\u53d8\u4e86\u3002"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 55
    :pswitch_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5f39\u5e55\u63a5\u53e3\u8981\u6c42\u767b\u5f55\u6001\uff08\u901a\u9053 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff09\uff0c\u767b\u5f55\u540e\u91cd\u8bd5\u3002"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 53
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5f39\u5e55\u63a5\u53e3\u88ab\u98ce\u63a7\uff1acode -352\uff08\u901a\u9053 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 51
    :pswitch_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5f39\u5e55\u63a5\u53e3\u88ab\u98ce\u63a7\uff1aHTTP 412\uff08\u901a\u9053 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_5
    const-string p0, "\u6ca1\u53d6\u5230 cid\uff1a\u89c6\u9891\u4fe1\u606f\u91cc\u6ca1\u6709 cid\uff0c\u5206P \u5217\u8868\u4e5f\u6ca1\u7ed9\uff0c\u5f39\u5e55\u63a5\u53e3\u6ca1\u6cd5\u67e5\u2014\u2014\u8fd9\u4e0d\u662f\u300c\u6ca1\u6709\u5f39\u5e55\u300d\u3002"

    return-object p0

    .line 45
    :pswitch_6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u63a5\u53e3\u660e\u786e\u8fd4\u56de 0 \u6761\u5f39\u5e55\uff08\u901a\u9053 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/novagrab/core/DmFetch$Result;->http:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\uff0c\u89e3\u51fa\u6765\u7684 XML \u91cc\u6ca1\u6709 <d> \u8282\u70b9\uff09\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    iget-wide v1, p0, Lcom/novagrab/core/DmFetch$Result;->statCount:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6ce8\u610f\uff1a\u89c6\u9891\u4fe1\u606f\u91cc\u5199\u7740 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/novagrab/core/DmFetch$Result;->statCount:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u6761\uff0c\u4e24\u8fb9\u5bf9\u4e0d\u4e0a\uff0c\u53ef\u80fd\u662f\u5f39\u5e55\u88ab\u6e05\u8fc7\u3002"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_0
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 34
    :pswitch_7
    iget-object v0, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    const-string v1, "seg"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5206\u6bb5\u5168\u91cf "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/novagrab/core/DmFetch$Result;->segments:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u6bb5 protobuf"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 36
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u901a\u9053 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/novagrab/core/DmFetch$Result;->http:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\uff0c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/novagrab/core/DmFetch$Result;->bytes:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u5b57\u8282\u538b\u7f29\u4f53"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 38
    :goto_0
    iget-wide v1, p0, Lcom/novagrab/core/DmFetch$Result;->statCount:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_3

    iget-object v1, p0, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    invoke-virtual {v1}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result v1

    int-to-long v1, v1

    iget-wide v3, p0, Lcom/novagrab/core/DmFetch$Result;->statCount:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_3

    .line 39
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\uff1b\u89c6\u9891\u4fe1\u606f\u91cc\u5199 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/novagrab/core/DmFetch$Result;->statCount:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u6761\uff0cB\u7ad9 \u5b9e\u9645\u53ea\u4e0b\u53d1\u8fd9\u4e48\u591a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    iget v2, p0, Lcom/novagrab/core/DmFetch$Result;->xmlCount:I

    if-ltz v2, :cond_2

    iget v2, p0, Lcom/novagrab/core/DmFetch$Result;->segCount:I

    if-ltz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\uff08xml "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/novagrab/core/DmFetch$Result;->xmlCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " + \u5206\u6bb5 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/novagrab/core/DmFetch$Result;->segCount:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u5408\u5e76\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_2
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\uff0c\u5269\u4e0b\u7684\u63a5\u53e3\u4e0d\u7ed9\uff0c\u4e0d\u662f\u5e94\u7528\u6ca1\u8bfb"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 43
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u53d6\u5230 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    invoke-virtual {p0}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u6761\u5f39\u5e55\uff08"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\uff09"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
