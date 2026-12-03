.class Lcom/novagrab/ui/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/MainActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/MainActivity;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$4;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 67
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$4;->this$0:Lcom/novagrab/ui/MainActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$4;->this$0:Lcom/novagrab/ui/MainActivity;

    const-class v1, Lcom/novagrab/ui/SettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/novagrab/ui/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
