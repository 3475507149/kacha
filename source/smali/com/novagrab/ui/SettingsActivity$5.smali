.class Lcom/novagrab/ui/SettingsActivity$5;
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

    .line 84
    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity$5;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 86
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity$5;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {p1}, Lcom/novagrab/ui/SettingsActivity;->access$700(Lcom/novagrab/ui/SettingsActivity;)V

    .line 87
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity$5;->this$0:Lcom/novagrab/ui/SettingsActivity;

    const-string p1, "\u526a\u8d34\u677f\u5df2\u6e05\u7a7a"

    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
