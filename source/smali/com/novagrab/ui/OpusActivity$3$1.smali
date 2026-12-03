.class Lcom/novagrab/ui/OpusActivity$3$1;
.super Ljava/lang/Object;
.source "OpusActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/OpusActivity$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/OpusActivity$3;

.field final synthetic val$d:Lcom/novagrab/core/OpusDetail;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/OpusActivity$3;Lcom/novagrab/core/OpusDetail;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcom/novagrab/ui/OpusActivity$3$1;->this$1:Lcom/novagrab/ui/OpusActivity$3;

    iput-object p2, p0, Lcom/novagrab/ui/OpusActivity$3$1;->val$d:Lcom/novagrab/core/OpusDetail;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/novagrab/ui/OpusActivity$3$1;->this$1:Lcom/novagrab/ui/OpusActivity$3;

    iget-object v0, v0, Lcom/novagrab/ui/OpusActivity$3;->this$0:Lcom/novagrab/ui/OpusActivity;

    iget-object v1, p0, Lcom/novagrab/ui/OpusActivity$3$1;->val$d:Lcom/novagrab/core/OpusDetail;

    invoke-static {v0, v1}, Lcom/novagrab/ui/OpusActivity;->access$202(Lcom/novagrab/ui/OpusActivity;Lcom/novagrab/core/OpusDetail;)Lcom/novagrab/core/OpusDetail;

    .line 85
    iget-object p0, p0, Lcom/novagrab/ui/OpusActivity$3$1;->this$1:Lcom/novagrab/ui/OpusActivity$3;

    iget-object p0, p0, Lcom/novagrab/ui/OpusActivity$3;->this$0:Lcom/novagrab/ui/OpusActivity;

    invoke-static {p0}, Lcom/novagrab/ui/OpusActivity;->access$300(Lcom/novagrab/ui/OpusActivity;)V

    return-void
.end method
