.class Lcom/novagrab/ui/DetailActivity$16;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->qualityRow(Lcom/novagrab/core/Quality;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;

.field final synthetic val$q:Lcom/novagrab/core/Quality;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/Quality;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 394
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$16;->this$0:Lcom/novagrab/ui/DetailActivity;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$16;->val$q:Lcom/novagrab/core/Quality;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 395
    iget-object p1, p0, Lcom/novagrab/ui/DetailActivity$16;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$16;->val$q:Lcom/novagrab/core/Quality;

    invoke-static {p1, p0}, Lcom/novagrab/ui/DetailActivity;->access$2200(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/Quality;)V

    return-void
.end method
