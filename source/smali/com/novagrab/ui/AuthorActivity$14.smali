.class Lcom/novagrab/ui/AuthorActivity$14;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->render()V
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

    .line 471
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$14;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 472
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$14;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p0}, Lcom/novagrab/ui/AuthorActivity;->access$800(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/novagrab/ui/AuthorActivity;->access$3500(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V

    return-void
.end method
