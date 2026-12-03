.class final Lcom/novagrab/dl/Frag2Mp4$W;
.super Ljava/lang/Object;
.source "Frag2Mp4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/dl/Frag2Mp4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "W"
.end annotation


# instance fields
.field private buf:[B

.field private n:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 754
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 755
    const/16 v0, 0x100

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/novagrab/dl/Frag2Mp4$W;->buf:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/novagrab/dl/Frag2Mp4$1;)V
    .locals 0

    .line 754
    invoke-direct {p0}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>()V

    return-void
.end method

.method private ensure(I)V
    .locals 4

    .line 801
    iget v0, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    add-int v1, v0, p1

    iget-object v2, p0, Lcom/novagrab/dl/Frag2Mp4$W;->buf:[B

    array-length v3, v2

    if-le v1, v3, :cond_0

    .line 802
    array-length v1, v2

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, p1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [B

    .line 803
    iget-object v0, p0, Lcom/novagrab/dl/Frag2Mp4$W;->buf:[B

    iget v1, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 804
    iput-object p1, p0, Lcom/novagrab/dl/Frag2Mp4$W;->buf:[B

    .line 806
    :cond_0
    return-void
.end method


# virtual methods
.method fourcc(Ljava/lang/String;)V
    .locals 5

    .line 776
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/novagrab/dl/Frag2Mp4$W;->ensure(I)V

    .line 777
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 778
    iget-object v2, p0, Lcom/novagrab/dl/Frag2Mp4$W;->buf:[B

    iget v3, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    int-to-byte v4, v4

    aput-byte v4, v2, v3

    .line 777
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 780
    :cond_0
    return-void
.end method

.method raw([B)V
    .locals 4

    .line 784
    array-length v0, p1

    invoke-direct {p0, v0}, Lcom/novagrab/dl/Frag2Mp4$W;->ensure(I)V

    .line 785
    iget-object v0, p0, Lcom/novagrab/dl/Frag2Mp4$W;->buf:[B

    iget v1, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 786
    iget v0, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    array-length p1, p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    .line 787
    return-void
.end method

.method u16(I)V
    .locals 4

    .line 770
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/novagrab/dl/Frag2Mp4$W;->ensure(I)V

    .line 771
    iget-object v0, p0, Lcom/novagrab/dl/Frag2Mp4$W;->buf:[B

    iget v1, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    shr-int/lit8 v3, p1, 0x8

    int-to-byte v3, v3

    aput-byte v3, v0, v1

    .line 772
    add-int/lit8 v1, v2, 0x1

    iput v1, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    int-to-byte p1, p1

    aput-byte p1, v0, v2

    .line 773
    return-void
.end method

.method u32(J)V
    .locals 3

    .line 759
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/novagrab/dl/Frag2Mp4$W;->ensure(I)V

    .line 760
    iget-object v1, p0, Lcom/novagrab/dl/Frag2Mp4$W;->buf:[B

    iget v2, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    invoke-static {v1, v2, p1, p2}, Lcom/novagrab/dl/Frag2Mp4;->access$300([BIJ)V

    .line 761
    iget p1, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    .line 762
    return-void
.end method

.method u64(J)V
    .locals 2

    .line 765
    const/16 v0, 0x20

    ushr-long v0, p1, v0

    invoke-virtual {p0, v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 766
    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 767
    return-void
.end method

.method wrap(Ljava/lang/String;)[B
    .locals 6

    .line 791
    iget v0, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    const/16 v1, 0x8

    add-int/2addr v0, v1

    new-array v2, v0, [B

    .line 792
    int-to-long v3, v0

    const/4 v0, 0x0

    invoke-static {v2, v0, v3, v4}, Lcom/novagrab/dl/Frag2Mp4;->access$300([BIJ)V

    .line 793
    move v3, v0

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_0

    .line 794
    add-int/lit8 v4, v3, 0x4

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    .line 793
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 796
    :cond_0
    iget-object p1, p0, Lcom/novagrab/dl/Frag2Mp4$W;->buf:[B

    iget v3, p0, Lcom/novagrab/dl/Frag2Mp4$W;->n:I

    invoke-static {p1, v0, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 797
    return-object v2
.end method
