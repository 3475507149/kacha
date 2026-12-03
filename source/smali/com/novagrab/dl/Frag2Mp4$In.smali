.class final Lcom/novagrab/dl/Frag2Mp4$In;
.super Ljava/lang/Object;
.source "Frag2Mp4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/dl/Frag2Mp4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "In"
.end annotation


# instance fields
.field dinf:[B

.field duration:J

.field hdlr:[B

.field len:J

.field mdhd:[B

.field mhd:[B

.field path:Ljava/lang/String;

.field final samples:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/dl/Frag2Mp4$S;",
            ">;"
        }
    .end annotation
.end field

.field stsd:[B

.field timescale:I

.field tkhd:[B

.field trackId:J


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/novagrab/dl/Frag2Mp4$In;->trackId:J

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/novagrab/dl/Frag2Mp4$1;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/novagrab/dl/Frag2Mp4$In;-><init>()V

    return-void
.end method
