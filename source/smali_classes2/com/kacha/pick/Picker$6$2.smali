.class Lcom/kacha/pick/Picker$6$2;
.super Ljava/lang/Object;
.source "Picker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kacha/pick/Picker$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/kacha/pick/Picker$6;

.field final synthetic val$err:Ljava/lang/String;

.field final synthetic val$fs:[Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/kacha/pick/Picker$6;[Ljava/io/File;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 374
    iput-object p1, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iput-object p2, p0, Lcom/kacha/pick/Picker$6$2;->val$fs:[Ljava/io/File;

    iput-object p3, p0, Lcom/kacha/pick/Picker$6$2;->val$err:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 376
    iget-object v0, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iget v0, v0, Lcom/kacha/pick/Picker$6;->val$mine:I

    iget-object v1, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iget-object v1, v1, Lcom/kacha/pick/Picker$6;->val$token:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    if-eq v0, v1, :cond_e

    .line 377
    return-void

    .line 379
    :cond_e
    iget-object v0, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iget-object v1, v0, Lcom/kacha/pick/Picker$6;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iget-object v2, v0, Lcom/kacha/pick/Picker$6;->val$d:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iget-object v3, v0, Lcom/kacha/pick/Picker$6;->val$pathView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iget-object v4, v0, Lcom/kacha/pick/Picker$6;->val$list:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iget-object v5, v0, Lcom/kacha/pick/Picker$6;->val$hint:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iget-object v6, v0, Lcom/kacha/pick/Picker$6;->val$dir:Ljava/io/File;

    iget-object v7, p0, Lcom/kacha/pick/Picker$6$2;->val$fs:[Ljava/io/File;

    iget-object v8, p0, Lcom/kacha/pick/Picker$6$2;->val$err:Ljava/lang/String;

    iget-object v0, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iget-object v9, v0, Lcom/kacha/pick/Picker$6;->val$curDir:[Ljava/io/File;

    iget-object v0, p0, Lcom/kacha/pick/Picker$6$2;->this$0:Lcom/kacha/pick/Picker$6;

    iget-object v10, v0, Lcom/kacha/pick/Picker$6;->val$token:[I

    invoke-static/range {v1 .. v10}, Lcom/kacha/pick/Picker;->fill(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;Ljava/lang/String;[Ljava/io/File;[I)V

    .line 380
    return-void
.end method
