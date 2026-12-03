.class public interface abstract Lcom/novagrab/dl/Downloader$Callback;
.super Ljava/lang/Object;
.source "Downloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/dl/Downloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Callback"
.end annotation


# virtual methods
.method public abstract onDone(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onError(Lcom/novagrab/core/GrabException;)V
.end method

.method public abstract onProgress(Lcom/novagrab/dl/Downloader;)V
.end method
