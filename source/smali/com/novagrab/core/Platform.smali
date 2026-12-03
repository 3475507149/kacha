.class public final enum Lcom/novagrab/core/Platform;
.super Ljava/lang/Enum;
.source "Platform.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/novagrab/core/Platform;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/novagrab/core/Platform;

.field public static final enum BILIBILI:Lcom/novagrab/core/Platform;

.field public static final enum UNKNOWN:Lcom/novagrab/core/Platform;


# instance fields
.field public final cn:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lcom/novagrab/core/Platform;
    .locals 2

    .line 3
    sget-object v0, Lcom/novagrab/core/Platform;->BILIBILI:Lcom/novagrab/core/Platform;

    sget-object v1, Lcom/novagrab/core/Platform;->UNKNOWN:Lcom/novagrab/core/Platform;

    filled-new-array {v0, v1}, [Lcom/novagrab/core/Platform;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 4
    new-instance v0, Lcom/novagrab/core/Platform;

    const/4 v1, 0x0

    const-string v2, "B\u7ad9"

    const-string v3, "BILIBILI"

    invoke-direct {v0, v3, v1, v2}, Lcom/novagrab/core/Platform;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/Platform;->BILIBILI:Lcom/novagrab/core/Platform;

    .line 5
    new-instance v0, Lcom/novagrab/core/Platform;

    const/4 v1, 0x1

    const-string v2, "\u672a\u77e5"

    const-string v3, "UNKNOWN"

    invoke-direct {v0, v3, v1, v2}, Lcom/novagrab/core/Platform;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/novagrab/core/Platform;->UNKNOWN:Lcom/novagrab/core/Platform;

    .line 3
    invoke-static {}, Lcom/novagrab/core/Platform;->$values()[Lcom/novagrab/core/Platform;

    move-result-object v0

    sput-object v0, Lcom/novagrab/core/Platform;->$VALUES:[Lcom/novagrab/core/Platform;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/novagrab/core/Platform;->cn:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/novagrab/core/Platform;
    .locals 1

    .line 3
    const-class v0, Lcom/novagrab/core/Platform;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/novagrab/core/Platform;

    return-object p0
.end method

.method public static values()[Lcom/novagrab/core/Platform;
    .locals 1

    .line 3
    sget-object v0, Lcom/novagrab/core/Platform;->$VALUES:[Lcom/novagrab/core/Platform;

    invoke-virtual {v0}, [Lcom/novagrab/core/Platform;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/novagrab/core/Platform;

    return-object v0
.end method
