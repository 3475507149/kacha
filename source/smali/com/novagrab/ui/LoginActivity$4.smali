.class Lcom/novagrab/ui/LoginActivity$4;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/LoginActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/LoginActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/LoginActivity;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/novagrab/ui/LoginActivity$4;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity$4;->this$0:Lcom/novagrab/ui/LoginActivity;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/novagrab/ui/LoginActivity;->access$100(Lcom/novagrab/ui/LoginActivity;Z)V

    return-void
.end method
