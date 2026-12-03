.class Lcom/novagrab/ui/OpusActivity$4;
.super Ljava/lang/Object;
.source "OpusActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/OpusActivity;->render()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/OpusActivity;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/OpusActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lcom/novagrab/ui/OpusActivity$4;->this$0:Lcom/novagrab/ui/OpusActivity;

    iput-object p2, p0, Lcom/novagrab/ui/OpusActivity$4;->val$url:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 152
    iget-object p1, p0, Lcom/novagrab/ui/OpusActivity$4;->this$0:Lcom/novagrab/ui/OpusActivity;

    iget-object p0, p0, Lcom/novagrab/ui/OpusActivity$4;->val$url:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/novagrab/ui/OpusActivity;->access$400(Lcom/novagrab/ui/OpusActivity;Ljava/lang/String;)V

    return-void
.end method
