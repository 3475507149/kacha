.class Lcom/novagrab/ui/PartRow$2;
.super Ljava/lang/Object;
.source "PartRow.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PartRow;->switchTo(Landroid/app/Activity;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$page:I

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Lcom/novagrab/ui/PartRow$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/novagrab/ui/PartRow$2;->val$url:Ljava/lang/String;

    iput p3, p0, Lcom/novagrab/ui/PartRow$2;->val$page:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 232
    nop

    .line 233
    nop

    .line 235
    const/4 v0, 0x0

    :try_start_3
    iget-object v1, p0, Lcom/novagrab/ui/PartRow$2;->val$act:Landroid/app/Activity;

    iget-object v2, p0, Lcom/novagrab/ui/PartRow$2;->val$url:Ljava/lang/String;

    # invokes: Lcom/novagrab/ui/PartRow;->grab(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Object;
    invoke-static {v1, v2}, Lcom/novagrab/ui/PartRow;->access$100(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_f

    .line 238
    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_11

    .line 236
    :catchall_f
    move-exception v1

    .line 237
    nop

    .line 239
    :goto_11
    nop

    .line 240
    nop

    .line 241
    iget-object v2, p0, Lcom/novagrab/ui/PartRow$2;->val$act:Landroid/app/Activity;

    new-instance v3, Lcom/novagrab/ui/PartRow$2$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/novagrab/ui/PartRow$2$1;-><init>(Lcom/novagrab/ui/PartRow$2;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 263
    return-void
.end method
