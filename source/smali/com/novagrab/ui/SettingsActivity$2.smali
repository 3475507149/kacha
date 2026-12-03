.class Lcom/novagrab/ui/SettingsActivity$2;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/SettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/SettingsActivity;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity$2;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 75
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity$2;->this$0:Lcom/novagrab/ui/SettingsActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity$2;->this$0:Lcom/novagrab/ui/SettingsActivity;

    const-class v1, Lcom/novagrab/ui/LoginActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 p0, 0x1

    invoke-virtual {p1, v0, p0}, Lcom/novagrab/ui/SettingsActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
