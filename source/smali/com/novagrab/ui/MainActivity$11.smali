.class Lcom/novagrab/ui/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/MainActivity;->confirmDelete(Lcom/novagrab/core/RecentStore$Entry;)V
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

    .line 330
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$11;->this$0:Lcom/novagrab/ui/MainActivity;

    iput-object p2, p0, Lcom/novagrab/ui/MainActivity$11;->val$e:Lcom/novagrab/core/RecentStore$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 332
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$11;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p1}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object p1

    iget-object p2, p0, Lcom/novagrab/ui/MainActivity$11;->val$e:Lcom/novagrab/core/RecentStore$Entry;

    iget-object p2, p2, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/novagrab/net/Prefs;->removeRecentByTitle(Ljava/lang/String;)V

    .line 333
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$11;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {p1}, Lcom/novagrab/ui/MainActivity;->access$500(Lcom/novagrab/ui/MainActivity;)V

    .line 334
    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$11;->this$0:Lcom/novagrab/ui/MainActivity;

    const-string p1, "\u5df2\u5220\u9664"

    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
