.class Lcom/novagrab/ui/LoginActivity$2;
.super Landroid/webkit/WebViewClient;
.source "LoginActivity.java"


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

    .line 72
    iput-object p1, p0, Lcom/novagrab/ui/LoginActivity$2;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 78
    iget-object p1, p0, Lcom/novagrab/ui/LoginActivity$2;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-static {p1}, Lcom/novagrab/ui/LoginActivity;->access$300(Lcom/novagrab/ui/LoginActivity;)Lcom/novagrab/ui/LoginActivity$ProgressBarShim;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/novagrab/ui/LoginActivity$ProgressBarShim;->show(Z)V

    .line 79
    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity$2;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-static {p0, p2}, Lcom/novagrab/ui/LoginActivity;->access$100(Lcom/novagrab/ui/LoginActivity;Z)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/novagrab/ui/LoginActivity$2;->this$0:Lcom/novagrab/ui/LoginActivity;

    invoke-static {p0}, Lcom/novagrab/ui/LoginActivity;->access$300(Lcom/novagrab/ui/LoginActivity;)Lcom/novagrab/ui/LoginActivity$ProgressBarShim;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/LoginActivity$ProgressBarShim;->show(Z)V

    return-void
.end method
