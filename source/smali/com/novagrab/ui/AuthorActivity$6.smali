.class Lcom/novagrab/ui/AuthorActivity$6;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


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

    .line 151
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$6;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChange(Landroid/view/View;IIII)V
    .locals 0

    .line 153
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$6;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p1}, Lcom/novagrab/ui/AuthorActivity;->access$900(Lcom/novagrab/ui/AuthorActivity;)Ljava/util/Map;

    move-result-object p1

    iget-object p2, p0, Lcom/novagrab/ui/AuthorActivity$6;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p2}, Lcom/novagrab/ui/AuthorActivity;->access$800(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p1, p2, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    iget-object p1, p0, Lcom/novagrab/ui/AuthorActivity$6;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p1}, Lcom/novagrab/ui/AuthorActivity;->access$1000(Lcom/novagrab/ui/AuthorActivity;)Landroid/widget/ScrollView;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 155
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    iget-object p2, p0, Lcom/novagrab/ui/AuthorActivity$6;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p2}, Lcom/novagrab/ui/AuthorActivity;->access$1000(Lcom/novagrab/ui/AuthorActivity;)Landroid/widget/ScrollView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/ScrollView;->getHeight()I

    move-result p2

    sub-int/2addr p1, p2

    iget-object p2, p0, Lcom/novagrab/ui/AuthorActivity$6;->this$0:Lcom/novagrab/ui/AuthorActivity;

    const/high16 p4, 0x42f00000    # 120.0f

    invoke-static {p2, p4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    sub-int/2addr p1, p2

    if-lt p3, p1, :cond_0

    .line 156
    iget-object p0, p0, Lcom/novagrab/ui/AuthorActivity$6;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {p0}, Lcom/novagrab/ui/AuthorActivity;->access$1100(Lcom/novagrab/ui/AuthorActivity;)V

    :cond_0
    return-void
.end method
