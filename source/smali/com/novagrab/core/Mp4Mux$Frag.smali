.class final Lcom/novagrab/core/Mp4Mux$Frag;
.super Ljava/lang/Object;
.source "Mp4Mux.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/Mp4Mux;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Frag"
.end annotation


# instance fields
.field mdatSize:J

.field moofOffset:J

.field moofSize:I

.field timeSec:D


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/novagrab/core/Mp4Mux$1;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/novagrab/core/Mp4Mux$Frag;-><init>()V

    return-void
.end method
