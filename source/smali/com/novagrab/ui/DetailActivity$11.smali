.class Lcom/novagrab/ui/DetailActivity$11;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/DetailActivity;->showError(Lcom/novagrab/core/GrabException;)V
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

    .line 208
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$11;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 209
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$11;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-virtual {p0}, Lcom/novagrab/ui/DetailActivity;->finish()V

    return-void
.end method
