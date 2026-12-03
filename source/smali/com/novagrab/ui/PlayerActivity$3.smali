.class Lcom/novagrab/ui/PlayerActivity$3;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PlayerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/PlayerActivity;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$3;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 1

    .line 58
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity$3;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "\u64ad\u4e0d\u4e86\u8fd9\u4e00\u6863"

    .line 59
    invoke-virtual {p1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u89e3\u7801\u5668\u62d2\u7edd\u4e86\u8fd9\u6761\u6d41\uff08what="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", extra="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "\uff09\u3002\n\u5e38\u89c1\u539f\u56e0\uff1a\u8bbe\u5907\u4e0d\u652f\u6301\u8be5\u7f16\u7801\uff08\u5982 AV1\uff09\uff0c\u6216\u8fd9\u6761\u662f\u7eaf\u89c6\u9891\u8f68/\u7eaf\u97f3\u9891\u8f68\u3002\n\u53ef\u4ee5\u56de\u5230\u4e0a\u4e00\u9875\u6362 AVC \u6863\u4f4d\uff0c\u6216\u5148\u4e0b\u8f7d\u518d\u64ad\u5408\u5e76\u540e\u7684\u6587\u4ef6\u3002"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 60
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u77e5\u9053\u4e86"

    const/4 p2, 0x0

    .line 63
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 64
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 p0, 0x1

    return p0
.end method
