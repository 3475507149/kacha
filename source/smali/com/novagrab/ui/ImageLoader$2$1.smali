.class Lcom/novagrab/ui/ImageLoader$2$1;
.super Ljava/lang/Object;
.source "ImageLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/ImageLoader$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/ImageLoader$2;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/ImageLoader$2;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/novagrab/ui/ImageLoader$2$1;->this$0:Lcom/novagrab/ui/ImageLoader$2;

    iput-object p2, p0, Lcom/novagrab/ui/ImageLoader$2$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/novagrab/ui/ImageLoader$2$1;->this$0:Lcom/novagrab/ui/ImageLoader$2;

    iget-object v0, v0, Lcom/novagrab/ui/ImageLoader$2;->val$url:Ljava/lang/String;

    iget-object v1, p0, Lcom/novagrab/ui/ImageLoader$2$1;->this$0:Lcom/novagrab/ui/ImageLoader$2;

    iget-object v1, v1, Lcom/novagrab/ui/ImageLoader$2;->val$view:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/novagrab/ui/ImageLoader$2$1;->this$0:Lcom/novagrab/ui/ImageLoader$2;

    iget-object v0, v0, Lcom/novagrab/ui/ImageLoader$2;->val$view:Landroid/widget/ImageView;

    iget-object p0, p0, Lcom/novagrab/ui/ImageLoader$2$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method
