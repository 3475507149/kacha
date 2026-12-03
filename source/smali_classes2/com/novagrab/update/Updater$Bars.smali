.class final Lcom/novagrab/update/Updater$Bars;
.super Ljava/lang/Object;
.source "Updater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/update/Updater;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Bars"
.end annotation


# instance fields
.field bar:Landroid/widget/ProgressBar;

.field pct:Landroid/widget/TextView;

.field stat:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 459
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/novagrab/update/Updater$1;)V
    .locals 0

    .line 459
    invoke-direct {p0}, Lcom/novagrab/update/Updater$Bars;-><init>()V

    return-void
.end method
