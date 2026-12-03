.class Lcom/novagrab/ui/AuthorActivity$2;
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


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$2;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 136
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$2;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p0}, Lcom/novagrab/ui/AuthorActivity;->access$100(Lcom/novagrab/ui/AuthorActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->access$200(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V

    return-void
.end method
