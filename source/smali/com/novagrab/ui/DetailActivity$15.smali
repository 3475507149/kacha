.class Lcom/novagrab/ui/DetailActivity$15;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->renderDmList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 316
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$15;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 318
    iget-object p1, p0, Lcom/novagrab/ui/DetailActivity$15;->this$0:Lcom/novagrab/ui/DetailActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/novagrab/ui/DetailActivity;->access$1902(Lcom/novagrab/ui/DetailActivity;Z)Z

    .line 319
    iget-object p1, p0, Lcom/novagrab/ui/DetailActivity$15;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p1, v0}, Lcom/novagrab/ui/DetailActivity;->access$2002(Lcom/novagrab/ui/DetailActivity;I)I

    .line 320
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$15;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p0}, Lcom/novagrab/ui/DetailActivity;->access$2100(Lcom/novagrab/ui/DetailActivity;)V

    return-void
.end method
