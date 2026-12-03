.class public final enum Lcom/novagrab/core/TabState;
.super Ljava/lang/Enum;
.source "TabState.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/novagrab/core/TabState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/novagrab/core/TabState;

.field public static final enum API_CHANGED:Lcom/novagrab/core/TabState;

.field public static final enum EMPTY:Lcom/novagrab/core/TabState;

.field public static final enum HTTP_ERROR:Lcom/novagrab/core/TabState;

.field public static final enum LOADING:Lcom/novagrab/core/TabState;

.field public static final enum NEED_LOGIN:Lcom/novagrab/core/TabState;

.field public static final enum NET_ERROR:Lcom/novagrab/core/TabState;

.field public static final enum NOT_FOUND:Lcom/novagrab/core/TabState;

.field public static final enum OK:Lcom/novagrab/core/TabState;

.field public static final enum PRIVATE:Lcom/novagrab/core/TabState;

.field public static final enum RISK_352:Lcom/novagrab/core/TabState;

.field public static final enum RISK_412:Lcom/novagrab/core/TabState;


# direct methods
.method private static synthetic $values()[Lcom/novagrab/core/TabState;
    .locals 11

    .line 7
    sget-object v0, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    sget-object v1, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    sget-object v2, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    sget-object v3, Lcom/novagrab/core/TabState;->PRIVATE:Lcom/novagrab/core/TabState;

    sget-object v4, Lcom/novagrab/core/TabState;->NEED_LOGIN:Lcom/novagrab/core/TabState;

    sget-object v5, Lcom/novagrab/core/TabState;->RISK_412:Lcom/novagrab/core/TabState;

    sget-object v6, Lcom/novagrab/core/TabState;->RISK_352:Lcom/novagrab/core/TabState;

    sget-object v7, Lcom/novagrab/core/TabState;->HTTP_ERROR:Lcom/novagrab/core/TabState;

    sget-object v8, Lcom/novagrab/core/TabState;->NET_ERROR:Lcom/novagrab/core/TabState;

    sget-object v9, Lcom/novagrab/core/TabState;->NOT_FOUND:Lcom/novagrab/core/TabState;

    sget-object v10, Lcom/novagrab/core/TabState;->API_CHANGED:Lcom/novagrab/core/TabState;

    filled-new-array/range {v0 .. v10}, [Lcom/novagrab/core/TabState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 8
    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "LOADING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->LOADING:Lcom/novagrab/core/TabState;

    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "OK"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "EMPTY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "PRIVATE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->PRIVATE:Lcom/novagrab/core/TabState;

    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "NEED_LOGIN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->NEED_LOGIN:Lcom/novagrab/core/TabState;

    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "RISK_412"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->RISK_412:Lcom/novagrab/core/TabState;

    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "RISK_352"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->RISK_352:Lcom/novagrab/core/TabState;

    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "HTTP_ERROR"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->HTTP_ERROR:Lcom/novagrab/core/TabState;

    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "NET_ERROR"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->NET_ERROR:Lcom/novagrab/core/TabState;

    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "NOT_FOUND"

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->NOT_FOUND:Lcom/novagrab/core/TabState;

    new-instance v0, Lcom/novagrab/core/TabState;

    const-string v1, "API_CHANGED"

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/TabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/TabState;->API_CHANGED:Lcom/novagrab/core/TabState;

    .line 7
    invoke-static {}, Lcom/novagrab/core/TabState;->$values()[Lcom/novagrab/core/TabState;

    move-result-object v0

    sput-object v0, Lcom/novagrab/core/TabState;->$VALUES:[Lcom/novagrab/core/TabState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 7
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static classify(IJZ)Lcom/novagrab/core/TabState;
    .locals 2

    const/16 v0, 0x19c

    if-ne p0, v0, :cond_0

    .line 11
    sget-object p0, Lcom/novagrab/core/TabState;->RISK_412:Lcom/novagrab/core/TabState;

    return-object p0

    :cond_0
    if-nez p0, :cond_1

    .line 12
    sget-object p0, Lcom/novagrab/core/TabState;->NET_ERROR:Lcom/novagrab/core/TabState;

    return-object p0

    :cond_1
    const-wide/16 v0, -0x160

    cmp-long v0, p1, v0

    if-eqz v0, :cond_c

    const-wide/16 v0, -0x19c

    cmp-long v0, p1, v0

    if-nez v0, :cond_2

    goto :goto_4

    :cond_2
    const-wide/16 v0, -0x65

    cmp-long v0, p1, v0

    if-eqz v0, :cond_b

    const-wide/16 v0, -0x191

    cmp-long v0, p1, v0

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    const-wide/32 v0, 0xcf15

    cmp-long v0, p1, v0

    if-eqz v0, :cond_a

    const-wide/32 v0, 0xcf16

    cmp-long v0, p1, v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    const-wide/16 v0, -0x194

    cmp-long v0, p1, v0

    if-eqz v0, :cond_9

    const-wide/32 v0, 0xf232

    cmp-long v0, p1, v0

    if-eqz v0, :cond_9

    const-wide/32 v0, 0xf234

    cmp-long v0, p1, v0

    if-nez v0, :cond_5

    goto :goto_1

    :cond_5
    const/16 v0, 0x190

    if-lt p0, v0, :cond_6

    .line 17
    sget-object p0, Lcom/novagrab/core/TabState;->HTTP_ERROR:Lcom/novagrab/core/TabState;

    return-object p0

    :cond_6
    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-eqz p0, :cond_7

    .line 18
    sget-object p0, Lcom/novagrab/core/TabState;->API_CHANGED:Lcom/novagrab/core/TabState;

    return-object p0

    :cond_7
    if-eqz p3, :cond_8

    .line 19
    sget-object p0, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    goto :goto_0

    :cond_8
    sget-object p0, Lcom/novagrab/core/TabState;->EMPTY:Lcom/novagrab/core/TabState;

    :goto_0
    return-object p0

    .line 16
    :cond_9
    :goto_1
    sget-object p0, Lcom/novagrab/core/TabState;->NOT_FOUND:Lcom/novagrab/core/TabState;

    return-object p0

    .line 15
    :cond_a
    :goto_2
    sget-object p0, Lcom/novagrab/core/TabState;->PRIVATE:Lcom/novagrab/core/TabState;

    return-object p0

    .line 14
    :cond_b
    :goto_3
    sget-object p0, Lcom/novagrab/core/TabState;->NEED_LOGIN:Lcom/novagrab/core/TabState;

    return-object p0

    .line 13
    :cond_c
    :goto_4
    sget-object p0, Lcom/novagrab/core/TabState;->RISK_352:Lcom/novagrab/core/TabState;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/novagrab/core/TabState;
    .locals 1

    .line 7
    const-class v0, Lcom/novagrab/core/TabState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/novagrab/core/TabState;

    return-object p0
.end method

.method public static values()[Lcom/novagrab/core/TabState;
    .locals 1

    .line 7
    sget-object v0, Lcom/novagrab/core/TabState;->$VALUES:[Lcom/novagrab/core/TabState;

    invoke-virtual {v0}, [Lcom/novagrab/core/TabState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/novagrab/core/TabState;

    return-object v0
.end method


# virtual methods
.method public blocked()Z
    .locals 1

    .line 23
    sget-object v0, Lcom/novagrab/core/TabState;->PRIVATE:Lcom/novagrab/core/TabState;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/novagrab/core/TabState;->NEED_LOGIN:Lcom/novagrab/core/TabState;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/novagrab/core/TabState;->RISK_412:Lcom/novagrab/core/TabState;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/novagrab/core/TabState;->RISK_352:Lcom/novagrab/core/TabState;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/novagrab/core/TabState;->HTTP_ERROR:Lcom/novagrab/core/TabState;

    if-eq p0, v0, :cond_1

    sget-object v0, Lcom/novagrab/core/TabState;->NET_ERROR:Lcom/novagrab/core/TabState;

    if-ne p0, v0, :cond_0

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

.method public text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-eqz p2, :cond_1

    .line 32
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u3000"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_1
    :goto_0
    move-object p2, v0

    :goto_1
    if-eqz p3, :cond_3

    .line 33
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\uff08"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\uff09"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 34
    :cond_3
    :goto_2
    sget-object p3, Lcom/novagrab/core/TabState$1;->$SwitchMap$com$novagrab$core$TabState:[I

    invoke-virtual {p0}, Lcom/novagrab/core/TabState;->ordinal()I

    move-result p0

    aget p0, p3, p0

    const-string p3, "like"

    const-string v1, "fav"

    packed-switch p0, :pswitch_data_0

    .line 64
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u63a5\u53e3\u7ed3\u6784\u53d8\u4e86"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u8fd4\u56de\u7684\u5b57\u6bb5\u548c\u89e3\u6790\u5668\u9884\u671f\u4e0d\u7b26\uff0c\u9700\u8981\u66f4\u65b0\u89e3\u6790\u903b\u8f91\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 62
    :pswitch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u63a5\u53e3\u8bf4\u6ca1\u6709\u8fd9\u4e2a\u7528\u6237/\u5185\u5bb9"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\nUID \u53ef\u80fd\u88ab\u6ce8\u9500\u6216\u586b\u9519\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 60
    :pswitch_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u7f51\u7edc\u5931\u8d25"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u8fde\u4e0d\u4e0a B\u7ad9\uff0c\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 58
    :pswitch_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "HTTP \u51fa\u9519"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u4e0d\u662f\u300c\u6ca1\u6709\u5185\u5bb9\u300d\uff0c\u662f\u670d\u52a1\u5668\u8fd4\u56de\u4e86\u9519\u8bef\u72b6\u6001\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 55
    :pswitch_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u98ce\u63a7\u6821\u9a8c\u5931\u8d25\uff1acode -352"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u63a5\u53e3\u8981\u6c42\u66f4\u5b8c\u6574\u7684\u6d4f\u89c8\u5668\u6307\u7eb9\uff08wbi + dm \u53c2\u6570\uff09\uff0c\u6c99\u7bb1\u91cc\u4e5f\u88ab\u6321\u8fc7\u3002\u767b\u5f55\u540e\u91cd\u8bd5\u901a\u5e38\u80fd\u8fc7\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 52
    :pswitch_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u88ab\u98ce\u63a7\u62e6\u622a\uff1aHTTP 412"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\nB\u7ad9 \u5bf9\u7a7a\u95f4\u63a5\u53e3\u7684\u62e6\u622a\uff0c\u4e0d\u662f\u8fd9\u4f4d\u4f5c\u8005\u6ca1\u6709\u5185\u5bb9\u3002\u767b\u5f55\u540e\u91cd\u8bd5\u901a\u5e38\u80fd\u8fc7\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 50
    :pswitch_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u9700\u8981\u767b\u5f55"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u5230\u8bbe\u7f6e\u91cc\u767b\u5f55 B\u7ad9 \u540e\u91cd\u8bd5\uff1b\u672a\u767b\u5f55\u65f6\u8fd9\u7c7b\u63a5\u53e3\u53ea\u7ed9 -101 / -401\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 44
    :pswitch_6
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u8be5\u7528\u6237\u7684\u6536\u85cf\u4e0d\u516c\u5f00"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u8fd9\u662f\u5bf9\u65b9\u5728 B\u7ad9 \u8bbe\u7684\u9690\u79c1\uff0c\u4e0d\u662f\u6211\u4eec\u89e3\u6790\u5931\u8d25\uff0c\u4e5f\u6ca1\u6709\u522b\u7684\u63a5\u53e3\u80fd\u7ed5\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 46
    :cond_4
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u8be5\u7528\u6237\u7684\u70b9\u8d5e\u4e0d\u516c\u5f00"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u5bf9\u65b9\u628a\u300c\u70b9\u8d5e\u300d\u8bbe\u6210\u4e86\u4ec5\u81ea\u5df1\u53ef\u89c1\uff0c\u63a5\u53e3\u660e\u786e\u8fd4\u56de 53013\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 48
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u5bf9\u65b9\u8bbe\u7f6e\u4e86\u9690\u79c1\uff0c\u770b\u4e0d\u5230\u5185\u5bb9\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_7
    const-string p0, "dynamic"

    .line 38
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    const-string p0, "\u8fd9\u4f4d\u4f5c\u8005\u6ca1\u6709\u516c\u5f00\u52a8\u6001\u3002"

    return-object p0

    :cond_6
    const-string p0, "archive"

    .line 39
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, "\u8fd9\u4f4d\u4f5c\u8005\u6ca1\u6709\u516c\u5f00\u6295\u7a3f\u3002"

    return-object p0

    .line 40
    :cond_7
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    const-string p0, "\u8be5\u7528\u6237\u7684\u6536\u85cf\u4e0d\u516c\u5f00\uff0c\u6216\u6ca1\u6709\u6536\u85cf\u5939\u3002"

    return-object p0

    .line 41
    :cond_8
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "\u8be5\u7528\u6237\u7684\u70b9\u8d5e\u4e0d\u516c\u5f00\uff0c\u6216\u6ca1\u6709\u70b9\u8d5e\u8bb0\u5f55\u3002"

    return-object p0

    :cond_9
    const-string p0, "\u6ca1\u6709\u5185\u5bb9\u3002"

    return-object p0

    :pswitch_8
    const-string p0, "\u5df2\u52a0\u8f7d"

    return-object p0

    :pswitch_9
    const-string p0, "\u6b63\u5728\u52a0\u8f7d\u2026"

    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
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
