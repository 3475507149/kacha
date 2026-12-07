.class Lcom/kacha/pick/Picker$8;
.super Ljava/lang/Object;
.source "Picker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kacha/pick/Picker;->fill(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;Ljava/lang/String;[Ljava/io/File;[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$d:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 401
    iput-object p1, p0, Lcom/kacha/pick/Picker$8;->val$d:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/kacha/pick/Picker$8;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 403
    iget-object p1, p0, Lcom/kacha/pick/Picker$8;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 404
    iget-object p1, p0, Lcom/kacha/pick/Picker$8;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/kacha/pick/Picker;->openAllFiles(Landroid/app/Activity;)V

    .line 405
    return-void
.end method
