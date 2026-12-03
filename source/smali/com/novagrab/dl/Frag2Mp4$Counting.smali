.class final Lcom/novagrab/dl/Frag2Mp4$Counting;
.super Ljava/io/BufferedOutputStream;
.source "Frag2Mp4.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/dl/Frag2Mp4;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Counting"
.end annotation


# instance fields
.field count:J

.field private last:J

.field final p:Lcom/novagrab/core/Mp4Mux$Progress;

.field final total:J


# direct methods
.method constructor <init>(Ljava/io/OutputStream;Lcom/novagrab/core/Mp4Mux$Progress;J)V
    .locals 1

    .line 731
    const/high16 v0, 0x800000

    invoke-direct {p0, p1, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    .line 732
    iput-object p2, p0, Lcom/novagrab/dl/Frag2Mp4$Counting;->p:Lcom/novagrab/core/Mp4Mux$Progress;

    .line 733
    iput-wide p3, p0, Lcom/novagrab/dl/Frag2Mp4$Counting;->total:J

    .line 734
    return-void
.end method


# virtual methods
.method public write(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 750
    const/4 v0, 0x1

    new-array v1, v0, [B

    int-to-byte p1, p1

    const/4 v2, 0x0

    aput-byte p1, v1, v2

    invoke-virtual {p0, v1, v2, v0}, Lcom/novagrab/dl/Frag2Mp4$Counting;->write([BII)V

    .line 751
    return-void
.end method

.method public declared-synchronized write([BII)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 737
    :try_start_0
    invoke-super {p0, p1, p2, p3}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 738
    iget-wide p1, p0, Lcom/novagrab/dl/Frag2Mp4$Counting;->count:J

    int-to-long v0, p3

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/novagrab/dl/Frag2Mp4$Counting;->count:J

    .line 739
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 740
    iget-object p3, p0, Lcom/novagrab/dl/Frag2Mp4$Counting;->p:Lcom/novagrab/core/Mp4Mux$Progress;

    if-eqz p3, :cond_0

    iget-wide v0, p0, Lcom/novagrab/dl/Frag2Mp4$Counting;->last:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x190

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    .line 741
    iput-wide p1, p0, Lcom/novagrab/dl/Frag2Mp4$Counting;->last:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 743
    :try_start_1
    iget-wide p1, p0, Lcom/novagrab/dl/Frag2Mp4$Counting;->count:J

    iget-wide v0, p0, Lcom/novagrab/dl/Frag2Mp4$Counting;->total:J

    invoke-interface {p3, p1, p2, v0, v1}, Lcom/novagrab/core/Mp4Mux$Progress;->update(JJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 745
    goto :goto_0

    .line 744
    :catchall_0
    move-exception p1

    .line 747
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 736
    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method
