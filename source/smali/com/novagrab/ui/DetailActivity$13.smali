.class Lcom/novagrab/ui/DetailActivity$13;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->render()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;

.field final synthetic val$v:Lcom/novagrab/core/VideoInfo;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/VideoInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 229
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$13;->this$0:Lcom/novagrab/ui/DetailActivity;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$13;->val$v:Lcom/novagrab/core/VideoInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 230
    iget-object p1, p0, Lcom/novagrab/ui/DetailActivity$13;->this$0:Lcom/novagrab/ui/DetailActivity;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$13;->val$v:Lcom/novagrab/core/VideoInfo;

    invoke-static {p1, p0}, Lcom/novagrab/ui/DetailActivity;->access$1800(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/core/VideoInfo;)V

    return-void
.end method
