.class Lcom/novagrab/ui/LoginActivity$3;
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

    .line 84
    iput-object p1, p0, Lcom/novagrab/ui/LoginActivity$3;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity$3;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-virtual {p0}, Lcom/novagrab/ui/LoginActivity;->finish()V

    return-void
.end method
