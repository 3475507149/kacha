.class Lcom/novagrab/ui/SettingsActivity$10;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/SettingsActivity;->confirmLogout()V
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

    .line 215
    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity$10;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 217
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity$10;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {p1}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object p1

    iget-object p2, p0, Lcom/novagrab/ui/SettingsActivity$10;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-virtual {p1, p2}, Lcom/novagrab/net/CredStore;->logout(Landroid/content/Context;)V

    .line 218
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity$10;->this$0:Lcom/novagrab/ui/SettingsActivity;

    invoke-static {p1}, Lcom/novagrab/ui/SettingsActivity;->access$1300(Lcom/novagrab/ui/SettingsActivity;)V

    .line 219
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity$10;->this$0:Lcom/novagrab/ui/SettingsActivity;

    const-string p1, "\u5df2\u9000\u51fa\u767b\u5f55\uff0c\u51ed\u8bc1\u5df2\u6e05\u9664"

    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
