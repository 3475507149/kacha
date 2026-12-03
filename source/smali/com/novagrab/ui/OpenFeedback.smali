.class public final Lcom/novagrab/ui/OpenFeedback;
.super Ljava/lang/Object;
.source "OpenFeedback.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final host:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/novagrab/ui/OpenFeedback;->host:Landroid/app/Activity;

    .line 13
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 16
    iget-object p1, p0, Lcom/novagrab/ui/OpenFeedback;->host:Landroid/app/Activity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/novagrab/ui/OpenFeedback;->host:Landroid/app/Activity;

    const-class v2, Lcom/novagrab/ui/FeedbackActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 17
    return-void
.end method
