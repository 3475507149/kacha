.class Lcom/novagrab/ui/PlayerActivity$1;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 36
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity$1;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    return-void
.end method
