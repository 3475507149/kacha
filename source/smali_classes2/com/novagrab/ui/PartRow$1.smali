.class Lcom/novagrab/ui/PartRow$1;
.super Ljava/lang/Object;
.source "PartRow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PartRow;->attach0(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$page:I


# direct methods
.method constructor <init>(Landroid/app/Activity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 172
    iput-object p1, p0, Lcom/novagrab/ui/PartRow$1;->val$act:Landroid/app/Activity;

    iput p2, p0, Lcom/novagrab/ui/PartRow$1;->val$page:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 174
    iget-object p1, p0, Lcom/novagrab/ui/PartRow$1;->val$act:Landroid/app/Activity;

    iget v0, p0, Lcom/novagrab/ui/PartRow$1;->val$page:I

    # invokes: Lcom/novagrab/ui/PartRow;->switchTo(Landroid/app/Activity;I)V
    invoke-static {p1, v0}, Lcom/novagrab/ui/PartRow;->access$000(Landroid/app/Activity;I)V

    .line 175
    return-void
.end method
