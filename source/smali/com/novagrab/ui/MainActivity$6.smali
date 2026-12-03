.class Lcom/novagrab/ui/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/MainActivity;->renderRecent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/MainActivity;

.field final synthetic val$e:Lcom/novagrab/core/RecentStore$Entry;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/MainActivity;Lcom/novagrab/core/RecentStore$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 206
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$6;->this$0:Lcom/novagrab/ui/MainActivity;

    iput-object p2, p0, Lcom/novagrab/ui/MainActivity$6;->val$e:Lcom/novagrab/core/RecentStore$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 208
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$6;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p1}, Lcom/novagrab/ui/MainActivity;->access$200(Lcom/novagrab/ui/MainActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$6;->val$e:Lcom/novagrab/core/RecentStore$Entry;

    iget-object v0, v0, Lcom/novagrab/core/RecentStore$Entry;->link:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 209
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$6;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p1}, Lcom/novagrab/ui/MainActivity;->access$200(Lcom/novagrab/ui/MainActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$6;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v0}, Lcom/novagrab/ui/MainActivity;->access$200(Lcom/novagrab/ui/MainActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 210
    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$6;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p0}, Lcom/novagrab/ui/MainActivity;->access$000(Lcom/novagrab/ui/MainActivity;)V

    return-void
.end method
