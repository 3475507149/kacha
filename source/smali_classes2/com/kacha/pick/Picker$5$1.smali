.class Lcom/kacha/pick/Picker$5$1;
.super Ljava/lang/Object;
.source "Picker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kacha/pick/Picker$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kacha/pick/Picker$5;


# direct methods
.method constructor <init>(Lcom/kacha/pick/Picker$5;)V
    .registers 2

    .line 291
    iput-object p1, p0, Lcom/kacha/pick/Picker$5$1;->this$0:Lcom/kacha/pick/Picker$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 293
    iget-object p1, p0, Lcom/kacha/pick/Picker$5$1;->this$0:Lcom/kacha/pick/Picker$5;

    iget-object p1, p1, Lcom/kacha/pick/Picker$5;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 294
    iget-object p1, p0, Lcom/kacha/pick/Picker$5$1;->this$0:Lcom/kacha/pick/Picker$5;

    iget-object p1, p1, Lcom/kacha/pick/Picker$5;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/kacha/pick/Picker;->openAllFiles(Landroid/app/Activity;)V

    .line 295
    return-void
.end method
