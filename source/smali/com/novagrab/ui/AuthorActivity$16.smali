.class Lcom/novagrab/ui/AuthorActivity$16;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->itemView(Lcom/novagrab/core/AuthorPage$Item;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/AuthorActivity;

.field final synthetic val$it:Lcom/novagrab/core/AuthorPage$Item;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity;Lcom/novagrab/core/AuthorPage$Item;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 627
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$16;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$16;->val$it:Lcom/novagrab/core/AuthorPage$Item;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 628
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$16;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$16;->val$it:Lcom/novagrab/core/AuthorPage$Item;

    invoke-static {p1, p0}, Lcom/novagrab/ui/AuthorActivity;->access$3700(Lcom/novagrab/ui/AuthorActivity;Lcom/novagrab/core/AuthorPage$Item;)V

    return-void
.end method
