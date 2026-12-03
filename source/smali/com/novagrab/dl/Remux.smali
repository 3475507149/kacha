.class public final Lcom/novagrab/dl/Remux;
.super Ljava/lang/Object;
.source "Remux.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static mux(Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/novagrab/core/Mp4Mux$Progress;)Lcom/novagrab/core/Mp4Mux$Result;
    .locals 2

    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/novagrab/dl/Frag2Mp4;->convert(Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/novagrab/core/Mp4Mux$Progress;)Lcom/novagrab/core/Mp4Mux$Result;

    move-result-object v0

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    const-string v1, "frag2mp4 fallback"

    invoke-static {v1, v0}, Lcom/novagrab/Diag;->t(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p0, p1, p2, p3}, Lcom/novagrab/core/Mp4Mux;->mux(Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/novagrab/core/Mp4Mux$Progress;)Lcom/novagrab/core/Mp4Mux$Result;

    move-result-object v0

    return-object v0
.end method
