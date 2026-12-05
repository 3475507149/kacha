.class Lcom/novagrab/ui/VideoFit$1;
.super Ljava/lang/Object;
.source "VideoFit.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/VideoFit;->hook()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 53
    :try_start_0
    # getter for: Lcom/novagrab/ui/VideoFit;->cur:Landroid/widget/VideoView;
    invoke-static {}, Lcom/novagrab/ui/VideoFit;->access$000()Landroid/widget/VideoView;

    move-result-object p1

    if-eqz p1, :cond_d

    .line 54
    # getter for: Lcom/novagrab/ui/VideoFit;->cur:Landroid/widget/VideoView;
    invoke-static {}, Lcom/novagrab/ui/VideoFit;->access$000()Landroid/widget/VideoView;

    move-result-object p1

    # invokes: Lcom/novagrab/ui/VideoFit;->apply(Landroid/widget/VideoView;)V
    invoke-static {p1}, Lcom/novagrab/ui/VideoFit;->access$100(Landroid/widget/VideoView;)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    .line 57
    :cond_d
    goto :goto_f

    .line 56
    :catchall_e
    move-exception p1

    .line 58
    :goto_f
    return-void
.end method
