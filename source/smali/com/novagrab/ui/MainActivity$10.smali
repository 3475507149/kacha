.class Lcom/novagrab/ui/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/MainActivity;->showCandidates(Ljava/util/List;Lcom/novagrab/core/RecentStore$Entry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/MainActivity;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$e:Lcom/novagrab/core/RecentStore$Entry;

.field final synthetic val$sc:Lcom/novagrab/core/TitleMatch$Scored;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/MainActivity;Landroid/app/AlertDialog;Lcom/novagrab/core/RecentStore$Entry;Lcom/novagrab/core/TitleMatch$Scored;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 312
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$10;->this$0:Lcom/novagrab/ui/MainActivity;

    iput-object p2, p0, Lcom/novagrab/ui/MainActivity$10;->val$dlg:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/novagrab/ui/MainActivity$10;->val$e:Lcom/novagrab/core/RecentStore$Entry;

    iput-object p4, p0, Lcom/novagrab/ui/MainActivity$10;->val$sc:Lcom/novagrab/core/TitleMatch$Scored;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 314
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$10;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 315
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$10;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p1}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$10;->val$e:Lcom/novagrab/core/RecentStore$Entry;

    iget-object v0, v0, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/novagrab/net/Prefs;->removeRecentByTitle(Ljava/lang/String;)V

    .line 316
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$10;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p1}, Lcom/novagrab/ui/MainActivity;->access$200(Lcom/novagrab/ui/MainActivity;)Landroid/widget/EditText;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://www.bilibili.com/video/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/novagrab/ui/MainActivity$10;->val$sc:Lcom/novagrab/core/TitleMatch$Scored;

    iget-object v1, v1, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    iget-object v1, v1, Lcom/novagrab/core/SearchApi$Item;->bvid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 317
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$10;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p1}, Lcom/novagrab/ui/MainActivity;->access$200(Lcom/novagrab/ui/MainActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$10;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v0}, Lcom/novagrab/ui/MainActivity;->access$200(Lcom/novagrab/ui/MainActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 318
    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$10;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p0}, Lcom/novagrab/ui/MainActivity;->access$000(Lcom/novagrab/ui/MainActivity;)V

    return-void
.end method
