.class public final Lcom/novagrab/core/SearchApi$R;
.super Ljava/lang/Object;
.source "SearchApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/SearchApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "R"
.end annotation


# instance fields
.field public http:I

.field public final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/SearchApi$Item;",
            ">;"
        }
    .end annotation
.end field

.field public note:Ljava/lang/String;

.field public state:Lcom/novagrab/core/SearchApi$State;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    sget-object v0, Lcom/novagrab/core/SearchApi$State;->NET_ERROR:Lcom/novagrab/core/SearchApi$State;

    iput-object v0, p0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/SearchApi$R;->items:Ljava/util/List;

    const-string v0, ""

    .line 46
    iput-object v0, p0, Lcom/novagrab/core/SearchApi$R;->note:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public text()Ljava/lang/String;
    .locals 2

    .line 50
    sget-object v0, Lcom/novagrab/core/SearchApi$1;->$SwitchMap$com$novagrab$core$SearchApi$State:[I

    iget-object v1, p0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    invoke-virtual {v1}, Lcom/novagrab/core/SearchApi$State;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    const-string p0, "\u7f51\u7edc\u5931\u8d25\uff1a\u641c\u7d22\u8bf7\u6c42\u6ca1\u53d1\u51fa\u53bb\uff0c\u68c0\u67e5\u4e00\u4e0b\u7f51\u7edc\u518d\u8bd5\u3002"

    return-object p0

    .line 64
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u641c\u7d22\u63a5\u53e3\u8fd4\u56de HTTP "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/SearchApi$R;->http:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\u3002"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 62
    :pswitch_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u641c\u7d22\u63a5\u53e3\u8fd4\u56de\u7684\u7ed3\u6784\u4e0d\u8ba4\u8bc6\uff08HTTP "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/SearchApi$R;->http:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\uff09\uff0c\u53ef\u80fd\u63a5\u53e3\u53d8\u4e86\u3002"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    const-string p0, "\u641c\u7d22\u8981\u6c42\u767b\u5f55\u6001\uff1a\u5148\u5230\u8bbe\u7f6e\u91cc\u586b SESSDATA \u518d\u8bd5\u3002"

    return-object p0

    :pswitch_3
    const-string p0, "\u641c\u7d22\u88ab\u98ce\u63a7\uff1acode -352\uff08\u98ce\u63a7\u6821\u9a8c\u5931\u8d25\uff09\u3002"

    return-object p0

    :pswitch_4
    const-string p0, "\u641c\u7d22\u88ab\u98ce\u63a7\uff1aHTTP 412\uff08request was banned\uff09\u3002B\u7ad9 \u641c\u7d22\u8981\u6c42\u5e26\u8bbf\u5ba2 cookie\uff08buvid3\uff09\uff0c\u8fd9\u6b21\u7684\u8bf7\u6c42\u88ab\u62e6\u4e86\uff0c\u8fc7\u4e00\u4f1a\u513f\u6216\u6362\u4e2a\u7f51\u7edc\u518d\u8bd5\u3002"

    return-object p0

    :pswitch_5
    const-string p0, "\u6ca1\u6709\u5339\u914d\uff1aB\u7ad9 \u641c\u7d22\u8fd4\u56de 0 \u6761\u7ed3\u679c\uff0c\u8fd9\u4e2a\u6807\u9898\u53ef\u80fd\u5df2\u7ecf\u88ab\u5220\u9664\u6216\u6539\u8fc7\u540d\u3002"

    return-object p0

    .line 52
    :pswitch_6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u641c\u7d22\u5230 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/core/SearchApi$R;->items:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u6761\u7ed3\u679c"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
