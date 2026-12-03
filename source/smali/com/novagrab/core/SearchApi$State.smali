.class public final enum Lcom/novagrab/core/SearchApi$State;
.super Ljava/lang/Enum;
.source "SearchApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/SearchApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "State"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/novagrab/core/SearchApi$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/novagrab/core/SearchApi$State;

.field public static final enum API_CHANGED:Lcom/novagrab/core/SearchApi$State;

.field public static final enum EMPTY:Lcom/novagrab/core/SearchApi$State;

.field public static final enum HTTP_ERROR:Lcom/novagrab/core/SearchApi$State;

.field public static final enum NEED_LOGIN:Lcom/novagrab/core/SearchApi$State;

.field public static final enum NET_ERROR:Lcom/novagrab/core/SearchApi$State;

.field public static final enum OK:Lcom/novagrab/core/SearchApi$State;

.field public static final enum RISK_352:Lcom/novagrab/core/SearchApi$State;

.field public static final enum RISK_412:Lcom/novagrab/core/SearchApi$State;


# direct methods
.method private static synthetic $values()[Lcom/novagrab/core/SearchApi$State;
    .locals 8

    .line 17
    sget-object v0, Lcom/novagrab/core/SearchApi$State;->OK:Lcom/novagrab/core/SearchApi$State;

    sget-object v1, Lcom/novagrab/core/SearchApi$State;->EMPTY:Lcom/novagrab/core/SearchApi$State;

    sget-object v2, Lcom/novagrab/core/SearchApi$State;->RISK_412:Lcom/novagrab/core/SearchApi$State;

    sget-object v3, Lcom/novagrab/core/SearchApi$State;->RISK_352:Lcom/novagrab/core/SearchApi$State;

    sget-object v4, Lcom/novagrab/core/SearchApi$State;->NEED_LOGIN:Lcom/novagrab/core/SearchApi$State;

    sget-object v5, Lcom/novagrab/core/SearchApi$State;->API_CHANGED:Lcom/novagrab/core/SearchApi$State;

    sget-object v6, Lcom/novagrab/core/SearchApi$State;->NET_ERROR:Lcom/novagrab/core/SearchApi$State;

    sget-object v7, Lcom/novagrab/core/SearchApi$State;->HTTP_ERROR:Lcom/novagrab/core/SearchApi$State;

    filled-new-array/range {v0 .. v7}, [Lcom/novagrab/core/SearchApi$State;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 17
    new-instance v0, Lcom/novagrab/core/SearchApi$State;

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/SearchApi$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/SearchApi$State;->OK:Lcom/novagrab/core/SearchApi$State;

    new-instance v0, Lcom/novagrab/core/SearchApi$State;

    const-string v1, "EMPTY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/SearchApi$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/SearchApi$State;->EMPTY:Lcom/novagrab/core/SearchApi$State;

    new-instance v0, Lcom/novagrab/core/SearchApi$State;

    const-string v1, "RISK_412"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/SearchApi$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/SearchApi$State;->RISK_412:Lcom/novagrab/core/SearchApi$State;

    new-instance v0, Lcom/novagrab/core/SearchApi$State;

    const-string v1, "RISK_352"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/SearchApi$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/SearchApi$State;->RISK_352:Lcom/novagrab/core/SearchApi$State;

    new-instance v0, Lcom/novagrab/core/SearchApi$State;

    const-string v1, "NEED_LOGIN"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/SearchApi$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/SearchApi$State;->NEED_LOGIN:Lcom/novagrab/core/SearchApi$State;

    new-instance v0, Lcom/novagrab/core/SearchApi$State;

    const-string v1, "API_CHANGED"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/SearchApi$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/SearchApi$State;->API_CHANGED:Lcom/novagrab/core/SearchApi$State;

    new-instance v0, Lcom/novagrab/core/SearchApi$State;

    const-string v1, "NET_ERROR"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/SearchApi$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/SearchApi$State;->NET_ERROR:Lcom/novagrab/core/SearchApi$State;

    new-instance v0, Lcom/novagrab/core/SearchApi$State;

    const-string v1, "HTTP_ERROR"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/SearchApi$State;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/novagrab/core/SearchApi$State;->HTTP_ERROR:Lcom/novagrab/core/SearchApi$State;

    invoke-static {}, Lcom/novagrab/core/SearchApi$State;->$values()[Lcom/novagrab/core/SearchApi$State;

    move-result-object v0

    sput-object v0, Lcom/novagrab/core/SearchApi$State;->$VALUES:[Lcom/novagrab/core/SearchApi$State;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 17
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/novagrab/core/SearchApi$State;
    .locals 1

    .line 17
    const-class v0, Lcom/novagrab/core/SearchApi$State;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/novagrab/core/SearchApi$State;

    return-object p0
.end method

.method public static values()[Lcom/novagrab/core/SearchApi$State;
    .locals 1

    .line 17
    sget-object v0, Lcom/novagrab/core/SearchApi$State;->$VALUES:[Lcom/novagrab/core/SearchApi$State;

    invoke-virtual {v0}, [Lcom/novagrab/core/SearchApi$State;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/novagrab/core/SearchApi$State;

    return-object v0
.end method
