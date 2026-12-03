.class Lcom/novagrab/ui/MainActivity$2;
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

    .line 57
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$2;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 59
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$2;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p1}, Lcom/novagrab/ui/MainActivity;->access$100(Lcom/novagrab/ui/MainActivity;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$2;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p1}, Lcom/novagrab/ui/MainActivity;->access$200(Lcom/novagrab/ui/MainActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$2;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v0}, Lcom/novagrab/ui/MainActivity;->access$100(Lcom/novagrab/ui/MainActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$2;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p0}, Lcom/novagrab/ui/MainActivity;->access$000(Lcom/novagrab/ui/MainActivity;)V

    :cond_0
    return-void
.end method
