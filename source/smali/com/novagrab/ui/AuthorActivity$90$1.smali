.class Lcom/novagrab/ui/AuthorActivity$90$1;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic act:Lcom/novagrab/ui/AuthorActivity;

.field final synthetic card:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity;Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$90$1;->act:Lcom/novagrab/ui/AuthorActivity;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$90$1;->card:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$90$1;->act:Lcom/novagrab/ui/AuthorActivity;

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$90$1;->card:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/novagrab/ui/AuthorActivity;->access$9000(Lcom/novagrab/ui/AuthorActivity;Ljava/util/Map;)V

    return-void
.end method
