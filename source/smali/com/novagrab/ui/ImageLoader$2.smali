.class Lcom/novagrab/ui/ImageLoader$2;
.super Ljava/lang/Object;
.source "ImageLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/ImageLoader;->load(Landroid/widget/ImageView;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$targetPx:I

.field final synthetic val$url:Ljava/lang/String;

.field final synthetic val$view:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Ljava/lang/String;ILandroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lcom/novagrab/ui/ImageLoader$2;->val$url:Ljava/lang/String;

    iput p2, p0, Lcom/novagrab/ui/ImageLoader$2;->val$targetPx:I

    iput-object p3, p0, Lcom/novagrab/ui/ImageLoader$2;->val$view:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 41
    iget-object v0, p0, Lcom/novagrab/ui/ImageLoader$2;->val$url:Ljava/lang/String;

    iget v1, p0, Lcom/novagrab/ui/ImageLoader$2;->val$targetPx:I

    invoke-static {v0, v1}, Lcom/novagrab/ui/ImageLoader;->fetch(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 43
    :cond_0
    invoke-static {}, Lcom/novagrab/ui/ImageLoader;->access$000()Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/ui/ImageLoader$2;->val$url:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    invoke-static {}, Lcom/novagrab/ui/ImageLoader;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/ImageLoader$2$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/ImageLoader$2$1;-><init>(Lcom/novagrab/ui/ImageLoader$2;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
