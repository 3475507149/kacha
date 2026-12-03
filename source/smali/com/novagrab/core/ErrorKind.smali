.class public final enum Lcom/novagrab/core/ErrorKind;
.super Ljava/lang/Enum;
.source "ErrorKind.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/novagrab/core/ErrorKind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/novagrab/core/ErrorKind;

.field public static final enum API_CHANGED:Lcom/novagrab/core/ErrorKind;

.field public static final enum BAD_LINK:Lcom/novagrab/core/ErrorKind;

.field public static final enum BLOCKED_403:Lcom/novagrab/core/ErrorKind;

.field public static final enum CANCELLED:Lcom/novagrab/core/ErrorKind;

.field public static final enum EMPTY_INPUT:Lcom/novagrab/core/ErrorKind;

.field public static final enum LOGIN_REQUIRED:Lcom/novagrab/core/ErrorKind;

.field public static final enum MUX_FAILED:Lcom/novagrab/core/ErrorKind;

.field public static final enum NETWORK:Lcom/novagrab/core/ErrorKind;

.field public static final enum NOT_FOUND:Lcom/novagrab/core/ErrorKind;

.field public static final enum NO_PLAYABLE:Lcom/novagrab/core/ErrorKind;

.field public static final enum PARSE_FAILED:Lcom/novagrab/core/ErrorKind;

.field public static final enum PLATFORM_UNSUPPORTED:Lcom/novagrab/core/ErrorKind;

.field public static final enum RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

.field public static final enum STORAGE:Lcom/novagrab/core/ErrorKind;

.field public static final enum TIMEOUT:Lcom/novagrab/core/ErrorKind;

.field public static final enum UNKNOWN:Lcom/novagrab/core/ErrorKind;


# instance fields
.field public final hint:Ljava/lang/String;

.field public final title:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/novagrab/core/ErrorKind;
    .locals 16

    .line 7
    sget-object v0, Lcom/novagrab/core/ErrorKind;->EMPTY_INPUT:Lcom/novagrab/core/ErrorKind;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->BAD_LINK:Lcom/novagrab/core/ErrorKind;

    sget-object v2, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    sget-object v3, Lcom/novagrab/core/ErrorKind;->TIMEOUT:Lcom/novagrab/core/ErrorKind;

    sget-object v4, Lcom/novagrab/core/ErrorKind;->BLOCKED_403:Lcom/novagrab/core/ErrorKind;

    sget-object v5, Lcom/novagrab/core/ErrorKind;->RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

    sget-object v6, Lcom/novagrab/core/ErrorKind;->NOT_FOUND:Lcom/novagrab/core/ErrorKind;

    sget-object v7, Lcom/novagrab/core/ErrorKind;->LOGIN_REQUIRED:Lcom/novagrab/core/ErrorKind;

    sget-object v8, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    sget-object v9, Lcom/novagrab/core/ErrorKind;->PLATFORM_UNSUPPORTED:Lcom/novagrab/core/ErrorKind;

    sget-object v10, Lcom/novagrab/core/ErrorKind;->NO_PLAYABLE:Lcom/novagrab/core/ErrorKind;

    sget-object v11, Lcom/novagrab/core/ErrorKind;->PARSE_FAILED:Lcom/novagrab/core/ErrorKind;

    sget-object v12, Lcom/novagrab/core/ErrorKind;->STORAGE:Lcom/novagrab/core/ErrorKind;

    sget-object v13, Lcom/novagrab/core/ErrorKind;->MUX_FAILED:Lcom/novagrab/core/ErrorKind;

    sget-object v14, Lcom/novagrab/core/ErrorKind;->CANCELLED:Lcom/novagrab/core/ErrorKind;

    sget-object v15, Lcom/novagrab/core/ErrorKind;->UNKNOWN:Lcom/novagrab/core/ErrorKind;

    filled-new-array/range {v0 .. v15}, [Lcom/novagrab/core/ErrorKind;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 8
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u6ca1\u6709\u94fe\u63a5"

    const-string v2, "\u8f93\u5165\u6846\u91cc\u6ca1\u6709\u53ef\u8bc6\u522b\u7684\u94fe\u63a5\uff0c\u7c98\u8d34\u5b8c\u6574\u7684\u89c6\u9891\u5730\u5740\u6216\u5206\u4eab\u6587\u6848\u540e\u518d\u8bd5\u3002"

    const-string v3, "EMPTY_INPUT"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->EMPTY_INPUT:Lcom/novagrab/core/ErrorKind;

    .line 9
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u94fe\u63a5\u65e0\u6cd5\u8bc6\u522b"

    const-string v2, "\u8fd9\u6bb5\u6587\u672c\u91cc\u6ca1\u627e\u5230 B\u7ad9\uff0f\u6296\u97f3\uff0f\u5feb\u624b \u7684\u89c6\u9891\u94fe\u63a5\u3002"

    const-string v3, "BAD_LINK"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->BAD_LINK:Lcom/novagrab/core/ErrorKind;

    .line 10
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u7f51\u7edc\u4e0d\u901a"

    const-string v2, "\u8fde\u4e0d\u4e0a\u670d\u52a1\u5668\uff0c\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5\u3002"

    const-string v3, "NETWORK"

    const/4 v4, 0x2

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    .line 11
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u8bf7\u6c42\u8d85\u65f6"

    const-string v2, "\u670d\u52a1\u5668\u54cd\u5e94\u592a\u6162\uff0c\u7a0d\u540e\u91cd\u8bd5\u3002"

    const-string v3, "TIMEOUT"

    const/4 v4, 0x3

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->TIMEOUT:Lcom/novagrab/core/ErrorKind;

    .line 12
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u88ab\u670d\u52a1\u5668\u62d2\u7edd\uff08403\uff09"

    const-string v2, "\u8bf7\u6c42\u88ab\u6321\u4e0b\uff0c\u901a\u5e38\u7f3a\u5c11\u5fc5\u8981\u8bf7\u6c42\u5934\u6216\u8be5\u5730\u5740\u5df2\u5931\u6548\u3002"

    const-string v3, "BLOCKED_403"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->BLOCKED_403:Lcom/novagrab/core/ErrorKind;

    .line 13
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u89e6\u53d1\u98ce\u63a7\uff08412\uff09"

    const-string v2, "\u63a5\u53e3\u8981\u6c42\u767b\u5f55\u6001\u6216\u6821\u9a8c cookie \u624d\u80fd\u7ee7\u7eed\uff0c\u8fd9\u7c7b\u62e6\u622a\u4e0d\u662f\u300c\u89c6\u9891\u4e0d\u5b58\u5728\u300d\u3002"

    const-string v3, "RISK_CONTROL"

    const/4 v4, 0x5

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

    .line 14
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u5185\u5bb9\u4e0d\u5b58\u5728"

    const-string v2, "\u63a5\u53e3\u660e\u786e\u8fd4\u56de\u4e0d\u5b58\u5728\u6216\u5df2\u5220\u9664\uff08code -404 / 404\uff09\u3002"

    const-string v3, "NOT_FOUND"

    const/4 v4, 0x6

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->NOT_FOUND:Lcom/novagrab/core/ErrorKind;

    .line 15
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u9700\u8981\u767b\u5f55"

    const-string v2, "\u8be5\u6863\u4f4d\u9700\u8981\u767b\u5f55\u6001\uff0c\u5728\u8bbe\u7f6e\u91cc\u70b9\u300c\u767b\u5f55 B\u7ad9\u300d\u540e\u91cd\u8bd5\u3002"

    const-string v3, "LOGIN_REQUIRED"

    const/4 v4, 0x7

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->LOGIN_REQUIRED:Lcom/novagrab/core/ErrorKind;

    .line 16
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u63a5\u53e3\u8fd4\u56de\u4e86\u770b\u4e0d\u61c2\u7684\u7ed3\u6784"

    const-string v2, "\u89e3\u6790\u5668\u62ff\u5230\u7684\u5b57\u6bb5\u548c\u9884\u671f\u4e0d\u7b26\uff0c\u901a\u5e38\u662f\u5e73\u53f0\u63a5\u53e3\u53d8\u52a8\uff0c\u4e0d\u662f\u94fe\u63a5\u7684\u95ee\u9898\u3002"

    const-string v3, "API_CHANGED"

    const/16 v4, 0x8

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    .line 17
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u8be5\u5e73\u53f0\u5f53\u524d\u65e0\u6cd5\u89e3\u6790"

    const-string v2, "\u6296\u97f3\uff0f\u5feb\u624b\u7684\u76f4\u94fe\u9700\u8981\u7b7e\u540d\u53c2\u6570\uff08a_bogus / X-Bogus \u7c7b\uff09\uff0c\u5f53\u524d\u5b9e\u73b0\u62ff\u4e0d\u5230\u76f4\u94fe\u3002"

    const-string v3, "PLATFORM_UNSUPPORTED"

    const/16 v4, 0x9

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->PLATFORM_UNSUPPORTED:Lcom/novagrab/core/ErrorKind;

    .line 18
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u6ca1\u6709\u53ef\u7528\u8f68\u9053"

    const-string v2, "\u63a5\u53e3\u6ca1\u6709\u8fd4\u56de\u53ef\u76f4\u63a5\u64ad\u653e\u6216\u4e0b\u8f7d\u7684\u89c6\u9891\u8f68\u3002"

    const-string v3, "NO_PLAYABLE"

    const/16 v4, 0xa

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->NO_PLAYABLE:Lcom/novagrab/core/ErrorKind;

    .line 19
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u89e3\u6790\u5931\u8d25"

    const-string v2, "\u89e3\u6790\u8fc7\u7a0b\u4e2d\u51fa\u73b0\u672a\u9884\u671f\u7684\u95ee\u9898\u3002"

    const-string v3, "PARSE_FAILED"

    const/16 v4, 0xb

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->PARSE_FAILED:Lcom/novagrab/core/ErrorKind;

    .line 20
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u5199\u6587\u4ef6\u5931\u8d25"

    const-string v2, "\u76ee\u6807\u76ee\u5f55\u65e0\u5199\u5165\u6743\u9650\u6216\u7a7a\u95f4\u4e0d\u8db3\u3002"

    const-string v3, "STORAGE"

    const/16 v4, 0xc

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->STORAGE:Lcom/novagrab/core/ErrorKind;

    .line 21
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u97f3\u89c6\u9891\u5408\u5e76\u5931\u8d25"

    const-string v2, "\u4e24\u6761\u6d41\u7684\u7ed3\u6784\u4e0d\u652f\u6301\u62fc\u63a5\uff0c\u53ef\u6539\u4e3a\u5206\u522b\u4fdd\u5b58\u3002"

    const-string v3, "MUX_FAILED"

    const/16 v4, 0xd

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->MUX_FAILED:Lcom/novagrab/core/ErrorKind;

    .line 22
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u5df2\u53d6\u6d88"

    const-string v2, "\u4efb\u52a1\u5df2\u88ab\u53d6\u6d88\u3002"

    const-string v3, "CANCELLED"

    const/16 v4, 0xe

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->CANCELLED:Lcom/novagrab/core/ErrorKind;

    .line 23
    new-instance v0, Lcom/novagrab/core/ErrorKind;

    const-string v1, "\u672a\u77e5\u9519\u8bef"

    const-string v2, "\u53d1\u751f\u4e86\u6ca1\u6709\u5206\u7c7b\u7684\u9519\u8bef\u3002"

    const-string v3, "UNKNOWN"

    const/16 v4, 0xf

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/novagrab/core/ErrorKind;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/ErrorKind;->UNKNOWN:Lcom/novagrab/core/ErrorKind;

    .line 7
    invoke-static {}, Lcom/novagrab/core/ErrorKind;->$values()[Lcom/novagrab/core/ErrorKind;

    move-result-object v0

    sput-object v0, Lcom/novagrab/core/ErrorKind;->$VALUES:[Lcom/novagrab/core/ErrorKind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 28
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/novagrab/core/ErrorKind;->title:Ljava/lang/String;

    iput-object p4, p0, Lcom/novagrab/core/ErrorKind;->hint:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/novagrab/core/ErrorKind;
    .locals 1

    .line 7
    const-class v0, Lcom/novagrab/core/ErrorKind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/novagrab/core/ErrorKind;

    return-object p0
.end method

.method public static values()[Lcom/novagrab/core/ErrorKind;
    .locals 1

    .line 7
    sget-object v0, Lcom/novagrab/core/ErrorKind;->$VALUES:[Lcom/novagrab/core/ErrorKind;

    invoke-virtual {v0}, [Lcom/novagrab/core/ErrorKind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/novagrab/core/ErrorKind;

    return-object v0
.end method
