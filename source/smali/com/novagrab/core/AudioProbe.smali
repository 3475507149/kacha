.class public final Lcom/novagrab/core/AudioProbe;
.super Ljava/lang/Object;
.source "AudioProbe.java"


# static fields
.field private static final CONTAINERS:[Ljava/lang/String;

.field public static final UNKNOWN:Lcom/novagrab/core/AudioProbe;


# instance fields
.field public final channels:I

.field public final sampleRate:I

.field public final sampleSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 22
    new-instance v0, Lcom/novagrab/core/AudioProbe;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Lcom/novagrab/core/AudioProbe;-><init>(III)V

    sput-object v0, Lcom/novagrab/core/AudioProbe;->UNKNOWN:Lcom/novagrab/core/AudioProbe;

    const-string v0, "minf"

    const-string v1, "stbl"

    const-string v2, "moov"

    const-string v3, "trak"

    const-string v4, "mdia"

    .line 24
    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/novagrab/core/AudioProbe;->CONTAINERS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput p1, p0, Lcom/novagrab/core/AudioProbe;->sampleRate:I

    .line 18
    iput p2, p0, Lcom/novagrab/core/AudioProbe;->channels:I

    .line 19
    iput p3, p0, Lcom/novagrab/core/AudioProbe;->sampleSize:I

    return-void
.end method

.method public static codecName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_9

    .line 103
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "mp4a.40.2"

    .line 105
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p0, "AAC-LC"

    return-object p0

    :cond_1
    const-string v1, "mp4a.40.5"

    .line 106
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p0, "HE-AAC"

    return-object p0

    :cond_2
    const-string v1, "mp4a.40.29"

    .line 107
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string p0, "HE-AAC v2"

    return-object p0

    :cond_3
    const-string v1, "mp4a"

    .line 108
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p0, "AAC"

    return-object p0

    :cond_4
    const-string v1, "ec-3"

    .line 109
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string p0, "E-AC-3"

    return-object p0

    :cond_5
    const-string v1, "ac-3"

    .line 110
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string p0, "AC-3"

    return-object p0

    :cond_6
    const-string v1, "opus"

    .line 111
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string p0, "Opus"

    return-object p0

    :cond_7
    const-string v1, "flac"

    .line 112
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string p0, "FLAC"

    return-object p0

    .line 113
    :cond_8
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    :goto_0
    const-string p0, "\u97f3\u9891"

    return-object p0
.end method

.method private static fromStsd([BII)Lcom/novagrab/core/AudioProbe;
    .locals 5

    add-int/lit8 v0, p1, 0x10

    add-int/lit8 v1, v0, 0x24

    add-int/2addr p1, p2

    const/4 p2, 0x0

    if-le v1, p1, :cond_0

    return-object p2

    .line 61
    :cond_0
    invoke-static {p0, v0}, Lcom/novagrab/core/AudioProbe;->u32([BI)J

    move-result-wide v1

    add-int/lit8 v3, v0, 0x4

    .line 62
    invoke-static {p0, v3}, Lcom/novagrab/core/AudioProbe;->type([BI)Ljava/lang/String;

    move-result-object v3

    const-string v4, "mp4a"

    .line 63
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "enca"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "Opus"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "alac"

    .line 65
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "fLaC"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "ac-3"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    return-object p2

    :cond_1
    const-wide/16 v3, 0x24

    cmp-long v3, v1, v3

    if-ltz v3, :cond_3

    int-to-long v3, v0

    add-long/2addr v3, v1

    int-to-long v1, p1

    cmp-long p1, v3, v1

    if-lez p1, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 p1, v0, 0x18

    .line 68
    invoke-static {p0, p1}, Lcom/novagrab/core/AudioProbe;->u16([BI)I

    move-result p1

    add-int/lit8 p2, v0, 0x1a

    .line 69
    invoke-static {p0, p2}, Lcom/novagrab/core/AudioProbe;->u16([BI)I

    move-result p2

    add-int/lit8 v0, v0, 0x20

    .line 70
    invoke-static {p0, v0}, Lcom/novagrab/core/AudioProbe;->u32([BI)J

    move-result-wide v0

    const/16 p0, 0x10

    ushr-long/2addr v0, p0

    long-to-int p0, v0

    .line 71
    new-instance v0, Lcom/novagrab/core/AudioProbe;

    invoke-direct {v0, p0, p1, p2}, Lcom/novagrab/core/AudioProbe;-><init>(III)V

    return-object v0

    :cond_3
    :goto_0
    return-object p2
.end method

.method private static isContainer(Ljava/lang/String;)Z
    .locals 5

    .line 53
    sget-object v0, Lcom/novagrab/core/AudioProbe;->CONTAINERS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public static parse([B)Lcom/novagrab/core/AudioProbe;
    .locals 2

    if-eqz p0, :cond_1

    .line 28
    array-length v0, p0

    const/16 v1, 0x28

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 29
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1}, Lcom/novagrab/core/AudioProbe;->walk([BIII)Lcom/novagrab/core/AudioProbe;

    move-result-object p0

    return-object p0

    .line 28
    :cond_1
    :goto_0
    sget-object p0, Lcom/novagrab/core/AudioProbe;->UNKNOWN:Lcom/novagrab/core/AudioProbe;

    return-object p0
.end method

.method private static type([BI)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x4

    new-array v1, v0, [C

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    add-int v3, p1, v2

    .line 85
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 86
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method private static u16([BI)I
    .locals 1

    .line 75
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)J
    .locals 4

    .line 79
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    int-to-long v0, v0

    const/16 v2, 0x18

    shl-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    int-to-long v2, v2

    or-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    int-to-long v2, v2

    or-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    int-to-long p0, p0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static walk([BIII)Lcom/novagrab/core/AudioProbe;
    .locals 8

    const/16 v0, 0x8

    if-le p3, v0, :cond_0

    .line 33
    sget-object p0, Lcom/novagrab/core/AudioProbe;->UNKNOWN:Lcom/novagrab/core/AudioProbe;

    return-object p0

    :cond_0
    :goto_0
    add-int/lit8 v0, p1, 0x8

    if-gt v0, p2, :cond_6

    .line 36
    invoke-static {p0, p1}, Lcom/novagrab/core/AudioProbe;->u32([BI)J

    move-result-wide v1

    add-int/lit8 v3, p1, 0x4

    .line 37
    invoke-static {p0, v3}, Lcom/novagrab/core/AudioProbe;->type([BI)Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    cmp-long v4, v1, v4

    if-nez v4, :cond_1

    sub-int v1, p2, p1

    int-to-long v1, v1

    :cond_1
    const-wide/16 v4, 0x8

    cmp-long v4, v1, v4

    if-ltz v4, :cond_5

    int-to-long v4, p1

    add-long/2addr v4, v1

    int-to-long v6, p2

    cmp-long v6, v4, v6

    if-lez v6, :cond_2

    goto :goto_1

    :cond_2
    const-string v6, "stsd"

    .line 40
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    long-to-int v0, v1

    .line 41
    invoke-static {p0, p1, v0}, Lcom/novagrab/core/AudioProbe;->fromStsd([BII)Lcom/novagrab/core/AudioProbe;

    move-result-object v0

    if-eqz v0, :cond_4

    return-object v0

    .line 43
    :cond_3
    invoke-static {v3}, Lcom/novagrab/core/AudioProbe;->isContainer(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    long-to-int v3, v4

    add-int/lit8 v4, p3, 0x1

    .line 44
    invoke-static {p0, v0, v3, v4}, Lcom/novagrab/core/AudioProbe;->walk([BIII)Lcom/novagrab/core/AudioProbe;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 45
    iget v3, v0, Lcom/novagrab/core/AudioProbe;->sampleRate:I

    if-lez v3, :cond_4

    return-object v0

    :cond_4
    long-to-int v0, v1

    add-int/2addr p1, v0

    goto :goto_0

    .line 39
    :cond_5
    :goto_1
    sget-object p0, Lcom/novagrab/core/AudioProbe;->UNKNOWN:Lcom/novagrab/core/AudioProbe;

    return-object p0

    .line 49
    :cond_6
    sget-object p0, Lcom/novagrab/core/AudioProbe;->UNKNOWN:Lcom/novagrab/core/AudioProbe;

    return-object p0
.end method


# virtual methods
.method public channelsText()Ljava/lang/String;
    .locals 2

    .line 97
    iget v0, p0, Lcom/novagrab/core/AudioProbe;->channels:I

    if-gtz v0, :cond_0

    const-string p0, "\u58f0\u9053\u672a\u77e5"

    return-object p0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const-string p0, "\u5355\u58f0\u9053"

    goto :goto_0

    .line 98
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lcom/novagrab/core/AudioProbe;->channels:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u58f0\u9053"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public sampleRateText()Ljava/lang/String;
    .locals 5

    .line 91
    iget v0, p0, Lcom/novagrab/core/AudioProbe;->sampleRate:I

    if-gtz v0, :cond_0

    const-string p0, "\u91c7\u6837\u7387\u672a\u77e5"

    return-object p0

    .line 92
    :cond_0
    rem-int/lit16 v0, v0, 0x3e8

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lcom/novagrab/core/AudioProbe;->sampleRate:I

    div-int/lit16 p0, p0, 0x3e8

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " kHz"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 93
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget p0, p0, Lcom/novagrab/core/AudioProbe;->sampleRate:I

    int-to-double v1, p0

    const-wide v3, 0x408f400000000000L    # 1000.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.1f kHz"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
