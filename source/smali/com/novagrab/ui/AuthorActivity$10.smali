.class Lcom/novagrab/ui/AuthorActivity$10;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->loadLikes()V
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

    .line 295
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$10;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 297
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$10;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$1800(Lcom/novagrab/ui/AuthorActivity;)Lcom/novagrab/core/SpaceApi;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$10;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/ui/AuthorActivity;->access$1700(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/novagrab/core/SpaceApi;->liked(J)Lcom/novagrab/core/SpaceApi$R;

    move-result-object v0

    .line 298
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$10;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/AuthorActivity$10$1;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/AuthorActivity$10$1;-><init>(Lcom/novagrab/ui/AuthorActivity$10;Lcom/novagrab/core/SpaceApi$R;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    return-void
.end method
