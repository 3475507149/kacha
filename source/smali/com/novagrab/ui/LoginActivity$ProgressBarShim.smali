.class final Lcom/novagrab/ui/LoginActivity$ProgressBarShim;
.super Ljava/lang/Object;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/ui/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ProgressBarShim"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/LoginActivity;

.field final v:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/LoginActivity;Landroid/view/View;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/novagrab/ui/LoginActivity$ProgressBarShim;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/novagrab/ui/LoginActivity$ProgressBarShim;->v:Landroid/view/View;

    return-void
.end method


# virtual methods
.method show(Z)V
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity$ProgressBarShim;->v:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
