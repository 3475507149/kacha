.class final Lcom/novagrab/ui/DetailActivity$SimpleWatcher;
.super Ljava/lang/Object;
.source "DetailActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/ui/DetailActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SimpleWatcher"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/DetailActivity;


# direct methods
.method private constructor <init>(Lcom/novagrab/ui/DetailActivity;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/novagrab/ui/DetailActivity$SimpleWatcher;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/novagrab/ui/DetailActivity;Lcom/novagrab/ui/DetailActivity$1;)V
    .locals 0

    .line 164
    invoke-direct {p0, p1}, Lcom/novagrab/ui/DetailActivity$SimpleWatcher;-><init>(Lcom/novagrab/ui/DetailActivity;)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 168
    iget-object p1, p0, Lcom/novagrab/ui/DetailActivity$SimpleWatcher;->this$0:Lcom/novagrab/ui/DetailActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/novagrab/ui/DetailActivity;->access$1102(Lcom/novagrab/ui/DetailActivity;Z)Z

    .line 169
    iget-object p0, p0, Lcom/novagrab/ui/DetailActivity$SimpleWatcher;->this$0:Lcom/novagrab/ui/DetailActivity;

    invoke-static {p0}, Lcom/novagrab/ui/DetailActivity;->access$1200(Lcom/novagrab/ui/DetailActivity;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
