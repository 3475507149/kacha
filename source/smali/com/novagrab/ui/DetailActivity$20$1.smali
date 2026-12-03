.class Lcom/novagrab/ui/DetailActivity$20$1;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity$20;->onProgress(Lcom/novagrab/dl/Downloader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/DetailActivity$20;

.field final synthetic val$d:Lcom/novagrab/dl/Downloader;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$20;Lcom/novagrab/dl/Downloader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 639
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$20$1;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$20$1;->val$d:Lcom/novagrab/dl/Downloader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 640
    iget-object v0, p0, Lcom/novagrab/ui/DetailActivity$20$1;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object v0, v0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$20$1;->val$d:Lcom/novagrab/dl/Downloader;

    invoke-static {v0, p0}, Lcom/novagrab/ui/DetailActivity;->access$2800(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/dl/Downloader;)V

    return-void
.end method
