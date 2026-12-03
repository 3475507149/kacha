.class Lcom/novagrab/ui/DetailActivity$5;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->bind()V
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

    .line 147
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$5;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 148
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$5;->this$0:Lcom/novagrab/ui/DetailActivity;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/novagrab/ui/DetailActivity;->access$700(Lcom/novagrab/ui/DetailActivity;Z)V

    return-void
.end method
