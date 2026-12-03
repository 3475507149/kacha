.class Lcom/novagrab/ui/FeedbackActivity$2;
.super Ljava/lang/Object;
.source "FeedbackActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/FeedbackActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/FeedbackActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/FeedbackActivity;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity$2;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 89
    iget-object p1, p0, Lcom/novagrab/ui/FeedbackActivity$2;->this$0:Lcom/novagrab/ui/FeedbackActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/novagrab/ui/FeedbackActivity;->access$000(Lcom/novagrab/ui/FeedbackActivity;Z)V

    return-void
.end method
