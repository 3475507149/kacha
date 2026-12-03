.class public final Lcom/novagrab/dl/MergeSink;
.super Ljava/lang/Object;
.source "MergeSink.java"

# interfaces
.implements Lcom/novagrab/core/Mp4Mux$Progress;


# instance fields
.field private final d:Lcom/novagrab/dl/Downloader;


# direct methods
.method public constructor <init>(Lcom/novagrab/dl/Downloader;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/novagrab/dl/MergeSink;->d:Lcom/novagrab/dl/Downloader;

    .line 12
    return-void
.end method


# virtual methods
.method public update(JJ)V
    .locals 1

    .line 16
    :try_start_0
    iget-object v0, p0, Lcom/novagrab/dl/MergeSink;->d:Lcom/novagrab/dl/Downloader;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/novagrab/dl/Downloader;->mergeProgress(JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    goto :goto_0

    .line 17
    :catchall_0
    move-exception p1

    .line 19
    :goto_0
    return-void
.end method
