.class public final Lcom/novagrab/core/DmPaging;
.super Ljava/lang/Object;
.source "DmPaging.java"


# static fields
.field public static final BATCH:I = 0x3c

.field public static final INITIAL:I = 0x5


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static collapseText(Z)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    const-string p0, "\u6536\u8d77\uff0c\u53ea\u770b\u524d 5 \u6761"

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public static moreText(IZI)Ljava/lang/String;
    .locals 1

    .line 26
    invoke-static {p0, p1, p2}, Lcom/novagrab/core/DmPaging;->remain(IZI)I

    move-result p0

    if-gtz p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const-string p2, " \u6761\uff09"

    if-eqz p1, :cond_1

    .line 28
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u518d\u52a0\u8f7d\u4e00\u6279\uff08\u8fd8\u6709 "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u67e5\u770b\u66f4\u591a\uff08\u8fd8\u6709 "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static remain(IZI)I
    .locals 0

    .line 21
    invoke-static {p0, p1, p2}, Lcom/novagrab/core/DmPaging;->shown(IZI)I

    move-result p1

    sub-int/2addr p0, p1

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static shown(IZI)I
    .locals 2

    const/4 v0, 0x0

    if-gtz p0, :cond_0

    return v0

    :cond_0
    if-nez p1, :cond_1

    const/4 p1, 0x5

    .line 14
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    .line 15
    :cond_1
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-long p1, p1

    const-wide/16 v0, 0x3c

    mul-long/2addr p1, v0

    const-wide/16 v0, 0x5

    add-long/2addr p1, v0

    int-to-long v0, p0

    .line 16
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0
.end method
