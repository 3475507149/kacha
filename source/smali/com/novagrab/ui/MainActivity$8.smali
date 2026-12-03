.class Lcom/novagrab/ui/MainActivity$8;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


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

    .line 218
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$8;->this$0:Lcom/novagrab/ui/MainActivity;

    iput-object p2, p0, Lcom/novagrab/ui/MainActivity$8;->val$e:Lcom/novagrab/core/RecentStore$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    .line 220
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity$8;->this$0:Lcom/novagrab/ui/MainActivity;

    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$8;->val$e:Lcom/novagrab/core/RecentStore$Entry;

    invoke-static {p1, p0}, Lcom/novagrab/ui/MainActivity;->access$800(Lcom/novagrab/ui/MainActivity;Lcom/novagrab/core/RecentStore$Entry;)V

    const/4 p0, 0x1

    return p0
.end method
