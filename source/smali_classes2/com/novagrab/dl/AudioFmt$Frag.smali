.class final Lcom/novagrab/dl/AudioFmt$Frag;
.super Ljava/lang/Object;
.source "AudioFmt.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/dl/AudioFmt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Frag"
.end annotation


# instance fields
.field asc:[B

.field boxSr:I

.field ch:I

.field fourcc:Ljava/lang/String;

.field n:I

.field off:[J

.field size:[I

.field sr:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 164
    const-string v0, ""

    iput-object v0, p0, Lcom/novagrab/dl/AudioFmt$Frag;->fourcc:Ljava/lang/String;

    .line 165
    const v0, 0xac44

    iput v0, p0, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I

    .line 166
    const v0, 0xbb80

    iput v0, p0, Lcom/novagrab/dl/AudioFmt$Frag;->boxSr:I

    .line 167
    const/4 v0, 0x2

    iput v0, p0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/novagrab/dl/AudioFmt$1;)V
    .registers 2

    .line 163
    invoke-direct {p0}, Lcom/novagrab/dl/AudioFmt$Frag;-><init>()V

    return-void
.end method
