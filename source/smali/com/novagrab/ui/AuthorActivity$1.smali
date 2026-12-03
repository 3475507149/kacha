.class Lcom/novagrab/ui/AuthorActivity$1;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/AuthorActivity;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 115
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$1;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$1;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 116
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$1;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$1;->val$key:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/novagrab/ui/AuthorActivity;->access$000(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V

    return-void
.end method
