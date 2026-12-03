.class public final Lcom/novagrab/core/Quality;
.super Ljava/lang/Object;
.source "Quality.java"


# instance fields
.field public final backupUrl:Ljava/lang/String;

.field public final bandwidth:J

.field public final codec:Ljava/lang/String;

.field public final codecid:I

.field public final dash:Z

.field public final durationSec:J

.field public final fps:D

.field public final height:I

.field public final label:Ljava/lang/String;

.field public final qn:I

.field public final url:Ljava/lang/String;

.field public final width:I


# direct methods
.method public constructor <init>(ILjava/lang/String;IIDJLjava/lang/String;ILjava/lang/String;Ljava/lang/String;ZJ)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcom/novagrab/core/Quality;->qn:I

    iput-object p2, p0, Lcom/novagrab/core/Quality;->label:Ljava/lang/String;

    iput p3, p0, Lcom/novagrab/core/Quality;->width:I

    iput p4, p0, Lcom/novagrab/core/Quality;->height:I

    .line 23
    iput-wide p5, p0, Lcom/novagrab/core/Quality;->fps:D

    iput-wide p7, p0, Lcom/novagrab/core/Quality;->bandwidth:J

    iput-object p9, p0, Lcom/novagrab/core/Quality;->codec:Ljava/lang/String;

    iput p10, p0, Lcom/novagrab/core/Quality;->codecid:I

    .line 24
    iput-object p11, p0, Lcom/novagrab/core/Quality;->url:Ljava/lang/String;

    iput-object p12, p0, Lcom/novagrab/core/Quality;->backupUrl:Ljava/lang/String;

    iput-boolean p13, p0, Lcom/novagrab/core/Quality;->dash:Z

    iput-wide p14, p0, Lcom/novagrab/core/Quality;->durationSec:J

    return-void
.end method


# virtual methods
.method public audioSubtitle(Lcom/novagrab/core/AudioProbe;)Ljava/lang/String;
    .locals 4

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 95
    invoke-virtual {p0}, Lcom/novagrab/core/Quality;->audioTrackName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/novagrab/core/Quality;->bitrateText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    .line 96
    iget v2, p1, Lcom/novagrab/core/AudioProbe;->channels:I

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/novagrab/core/AudioProbe;->channelsText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    :cond_0
    invoke-virtual {p0}, Lcom/novagrab/core/Quality;->estimatedBytes()J

    move-result-wide p0

    const-wide/16 v1, 0x0

    cmp-long v1, p0, v1

    if-lez v1, :cond_1

    const-string v1, " \u00b7 \u7ea6 "

    .line 98
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Lcom/novagrab/core/Formats;->bytes(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public audioTitle(Lcom/novagrab/core/AudioProbe;)Ljava/lang/String;
    .locals 3

    .line 85
    iget-object v0, p0, Lcom/novagrab/core/Quality;->codec:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/AudioProbe;->codecName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " \u00b7 "

    if-eqz p1, :cond_0

    .line 86
    iget v2, p1, Lcom/novagrab/core/AudioProbe;->sampleRate:I

    if-lez v2, :cond_0

    .line 87
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/novagrab/core/AudioProbe;->sampleRateText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/novagrab/core/AudioProbe;->channelsText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 89
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/novagrab/core/Quality;->audioTrackName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public audioTrackName()Ljava/lang/String;
    .locals 5

    .line 71
    iget v0, p0, Lcom/novagrab/core/Quality;->qn:I

    const/16 v1, 0x7608

    if-ne v0, v1, :cond_0

    const-string p0, "64K"

    return-object p0

    :cond_0
    const/16 v1, 0x7618

    if-ne v0, v1, :cond_1

    const-string p0, "132K"

    return-object p0

    :cond_1
    const/16 v1, 0x7648

    if-ne v0, v1, :cond_2

    const-string p0, "192K"

    return-object p0

    :cond_2
    const/16 v1, 0x762a

    if-ne v0, v1, :cond_3

    const-string p0, "\u675c\u6bd4\u5168\u666f\u58f0"

    return-object p0

    :cond_3
    const/16 v1, 0x762b

    if-ne v0, v1, :cond_4

    const-string p0, "Hi-Res \u65e0\u635f"

    return-object p0

    :cond_4
    const/16 v1, 0x765c

    if-ne v0, v1, :cond_5

    const-string p0, "Hi-Res"

    return-object p0

    .line 77
    :cond_5
    iget-wide v0, p0, Lcom/novagrab/core/Quality;->bandwidth:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/novagrab/core/Quality;->bandwidth:J

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " kbps"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u97f3\u8f68 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/Quality;->qn:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bitrateText()Ljava/lang/String;
    .locals 5

    .line 43
    iget-wide v0, p0, Lcom/novagrab/core/Quality;->bandwidth:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const-string p0, "\u7801\u7387\u672a\u77e5"

    return-object p0

    .line 44
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/novagrab/core/Quality;->bandwidth:J

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " kbps"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public estimatedBytes()J
    .locals 6

    .line 49
    iget-wide v0, p0, Lcom/novagrab/core/Quality;->bandwidth:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    iget-wide v4, p0, Lcom/novagrab/core/Quality;->durationSec:J

    cmp-long p0, v4, v2

    if-gtz p0, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x8

    .line 50
    div-long/2addr v0, v2

    mul-long/2addr v0, v4

    return-wide v0

    :cond_1
    :goto_0
    return-wide v2
.end method

.method public fpsText()Ljava/lang/String;
    .locals 6

    .line 36
    iget-wide v0, p0, Lcom/novagrab/core/Quality;->fps:D

    const-wide/16 v2, 0x0

    cmpg-double p0, v0, v2

    if-gtz p0, :cond_0

    const-string p0, "\u5e27\u7387\u672a\u77e5"

    return-object p0

    :cond_0
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    .line 37
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-double v0, v0

    div-double/2addr v0, v2

    .line 38
    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v2

    sub-double v2, v0, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v4, 0x3f847ae147ae147bL    # 0.01

    cmpg-double p0, v2, v4

    const-string v2, " fps"

    if-gez p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 39
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public key()Ljava/lang/String;
    .locals 3

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/novagrab/core/Quality;->qn:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/novagrab/core/Quality;->codecid:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/novagrab/core/Quality;->dash:Z

    if-eqz p0, :cond_0

    const-string p0, "dash"

    goto :goto_0

    :cond_0
    const-string p0, "file"

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public playLabel()Ljava/lang/String;
    .locals 0

    .line 104
    iget-boolean p0, p0, Lcom/novagrab/core/Quality;->dash:Z

    if-eqz p0, :cond_0

    const-string p0, "\u65e0\u97f3\u8f68\u64ad\u653e"

    goto :goto_0

    :cond_0
    const-string p0, "\u64ad\u653e\uff08\u542b\u97f3\u9891\uff09"

    :goto_0
    return-object p0
.end method

.method public resolutionText()Ljava/lang/String;
    .locals 2

    .line 31
    iget v0, p0, Lcom/novagrab/core/Quality;->width:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/novagrab/core/Quality;->height:I

    if-gtz v0, :cond_0

    goto :goto_0

    .line 32
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/novagrab/core/Quality;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\u00d7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/novagrab/core/Quality;->height:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 31
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/novagrab/core/Quality;->label:Ljava/lang/String;

    return-object p0
.end method

.method public sizeText()Ljava/lang/String;
    .locals 4

    .line 54
    invoke-virtual {p0}, Lcom/novagrab/core/Quality;->estimatedBytes()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gtz p0, :cond_0

    const-string p0, ""

    goto :goto_0

    .line 55
    :cond_0
    invoke-static {v0, v1}, Lcom/novagrab/core/Formats;->bytes(J)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public subtitle()Ljava/lang/String;
    .locals 5

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 61
    invoke-virtual {p0}, Lcom/novagrab/core/Quality;->resolutionText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/novagrab/core/Quality;->fpsText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/novagrab/core/Quality;->bitrateText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    iget-object v2, p0, Lcom/novagrab/core/Quality;->codec:Ljava/lang/String;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/novagrab/core/Quality;->codec:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    :cond_0
    invoke-virtual {p0}, Lcom/novagrab/core/Quality;->estimatedBytes()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_1

    const-string v3, " \u00b7 \u7ea6 "

    .line 64
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1, v2}, Lcom/novagrab/core/Formats;->bytes(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    :cond_1
    iget-boolean p0, p0, Lcom/novagrab/core/Quality;->dash:Z

    if-nez p0, :cond_2

    const-string p0, " \u00b7 \u5355\u6587\u4ef6"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
