.class Lcom/novagrab/ui/AuthorActivity$90;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic act:Lcom/novagrab/ui/AuthorActivity;

.field final synthetic mid:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$90;->act:Lcom/novagrab/ui/AuthorActivity;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$90;->mid:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$90;->act:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$1800(Lcom/novagrab/ui/AuthorActivity;)Lcom/novagrab/core/SpaceApi;

    move-result-object v1

    iget-object v2, p0, Lcom/novagrab/ui/AuthorActivity$90;->mid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/novagrab/core/SpaceApi;->card(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v3, Lcom/novagrab/ui/AuthorActivity$90$1;

    invoke-direct {v3, v0, v2}, Lcom/novagrab/ui/AuthorActivity$90$1;-><init>(Lcom/novagrab/ui/AuthorActivity;Ljava/util/Map;)V

    invoke-virtual {v1, v3}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :goto_0
    return-void
.end method
