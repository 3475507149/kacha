.class Lcom/novagrab/dl/Downloader$1;
.super Ljava/lang/Object;
.source "Downloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/dl/Downloader;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/dl/Downloader;


# direct methods
.method constructor <init>(Lcom/novagrab/dl/Downloader;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/novagrab/dl/Downloader$1;->this$0:Lcom/novagrab/dl/Downloader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 111
    iget-object p0, p0, Lcom/novagrab/dl/Downloader$1;->this$0:Lcom/novagrab/dl/Downloader;

    invoke-static {p0}, Lcom/novagrab/dl/Downloader;->access$000(Lcom/novagrab/dl/Downloader;)V

    return-void
.end method
