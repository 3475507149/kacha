.class Lcom/novagrab/ui/AuthorActivity$91;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->footer(Ljava/lang/String;)Landroid/view/View;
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

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$91;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$91;->this$0:Lcom/novagrab/ui/AuthorActivity;

    const-string p1, "more tap"

    invoke-static {p1}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/novagrab/ui/AuthorActivity;->access$1100(Lcom/novagrab/ui/AuthorActivity;)V

    return-void
.end method
