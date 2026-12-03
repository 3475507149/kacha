.class Lcom/novagrab/ui/OpusActivity$1;
.super Ljava/lang/Object;
.source "OpusActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/OpusActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/OpusActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/OpusActivity;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/novagrab/ui/OpusActivity$1;->this$0:Lcom/novagrab/ui/OpusActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/novagrab/ui/OpusActivity$1;->this$0:Lcom/novagrab/ui/OpusActivity;

    invoke-virtual {p0}, Lcom/novagrab/ui/OpusActivity;->finish()V

    return-void
.end method
