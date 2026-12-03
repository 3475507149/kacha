.class Lcom/novagrab/ui/AuthorActivity$9;
.super Ljava/lang/Object;
.source "AuthorActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AuthorActivity;->loadDynamic()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final offset:Ljava/lang/String;

.field private final reset:Z

.field final synthetic this$0:Lcom/novagrab/ui/AuthorActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/AuthorActivity;Ljava/lang/String;Z)V
    .locals 0

    .line 280
    iput-object p1, p0, Lcom/novagrab/ui/AuthorActivity$9;->this$0:Lcom/novagrab/ui/AuthorActivity;

    iput-object p2, p0, Lcom/novagrab/ui/AuthorActivity$9;->offset:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/novagrab/ui/AuthorActivity$9;->reset:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 282
    iget-object v0, p0, Lcom/novagrab/ui/AuthorActivity$9;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v0}, Lcom/novagrab/ui/AuthorActivity;->access$1800(Lcom/novagrab/ui/AuthorActivity;)Lcom/novagrab/core/SpaceApi;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$9;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/ui/AuthorActivity;->access$1700(Lcom/novagrab/ui/AuthorActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/novagrab/ui/AuthorActivity$9;->offset:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/novagrab/core/SpaceApi;->dynamics(JLjava/lang/String;)Lcom/novagrab/core/SpaceApi$R;

    move-result-object v0

    .line 283
    iget-object v1, p0, Lcom/novagrab/ui/AuthorActivity$9;->this$0:Lcom/novagrab/ui/AuthorActivity;

    invoke-static {v1}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/AuthorActivity$9$1;

    iget-boolean v3, p0, Lcom/novagrab/ui/AuthorActivity$9;->reset:Z

    invoke-direct {v2, p0, v0, v3}, Lcom/novagrab/ui/AuthorActivity$9$1;-><init>(Lcom/novagrab/ui/AuthorActivity$9;Lcom/novagrab/core/SpaceApi$R;Z)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->ui(Ljava/lang/Runnable;)V

    return-void
.end method
