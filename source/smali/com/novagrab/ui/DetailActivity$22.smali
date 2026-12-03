.class Lcom/novagrab/ui/DetailActivity$22;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->showCoverDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;

.field final synthetic val$d:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 789
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$22;->this$0:Lcom/novagrab/ui/DetailActivity;

    iput-object p2, p0, Lcom/novagrab/ui/DetailActivity$22;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 790
    iget-object p1, p0, Lcom/novagrab/ui/DetailActivity$22;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$22;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p0}, Lcom/novagrab/ui/DetailActivity;->access$400(Lcom/novagrab/ui/DetailActivity;)V

    return-void
.end method
