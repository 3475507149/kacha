.class Lcom/novagrab/ui/DetailActivity$20$2$1;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity$20$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/novagrab/ui/DetailActivity$20$2;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity$20$2;)V
    .locals 0

    .line 654
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$20$2$1;->this$2:Lcom/novagrab/ui/DetailActivity$20$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 655
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$20$2$1;->this$2:Lcom/novagrab/ui/DetailActivity$20$2;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$20$2;->this$1:Lcom/novagrab/ui/DetailActivity$20;

    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$20;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p0}, Lcom/novagrab/ui/DetailActivity;->access$3600(Lcom/novagrab/ui/DetailActivity;)Landroid/widget/LinearLayout;

    move-result-object p0

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method
