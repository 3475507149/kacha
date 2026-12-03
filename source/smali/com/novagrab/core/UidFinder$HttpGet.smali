.class final Lcom/novagrab/core/UidFinder$HttpGet;
.super Ljava/lang/Object;
.source "UidFinder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/UidFinder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HttpGet"
.end annotation


# instance fields
.field body:Ljava/lang/String;

.field code:I

.field error:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 156
    iput-object v0, p0, Lcom/novagrab/core/UidFinder$HttpGet;->body:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/novagrab/core/UidFinder$1;)V
    .locals 0

    .line 154
    invoke-direct {p0}, Lcom/novagrab/core/UidFinder$HttpGet;-><init>()V

    return-void
.end method
