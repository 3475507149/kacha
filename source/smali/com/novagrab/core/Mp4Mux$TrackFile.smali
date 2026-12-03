.class final Lcom/novagrab/core/Mp4Mux$TrackFile;
.super Ljava/lang/Object;
.source "Mp4Mux.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/Mp4Mux;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TrackFile"
.end annotation


# instance fields
.field cursor:I

.field file:Ljava/io/File;

.field frags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/novagrab/core/Mp4Mux$Frag;",
            ">;"
        }
    .end annotation
.end field

.field ftyp:[B

.field moov:[B

.field raf:Ljava/io/RandomAccessFile;

.field timescale:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x15f90

    .line 48
    iput v0, p0, Lcom/novagrab/core/Mp4Mux$TrackFile;->timescale:I

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/novagrab/core/Mp4Mux$1;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/novagrab/core/Mp4Mux$TrackFile;-><init>()V

    return-void
.end method
