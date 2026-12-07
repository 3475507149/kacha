.class Lcom/kacha/pick/Picker$6;
.super Ljava/lang/Object;
.source "Picker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kacha/pick/Picker;->load(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$curDir:[Ljava/io/File;

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$dir:Ljava/io/File;

.field final synthetic val$hint:Landroid/widget/TextView;

.field final synthetic val$list:Landroid/widget/LinearLayout;

.field final synthetic val$mine:I

.field final synthetic val$pathView:Landroid/widget/TextView;

.field final synthetic val$token:[I


# direct methods
.method constructor <init>(Ljava/io/File;Landroid/app/Activity;I[ILandroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;[Ljava/io/File;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 345
    iput-object p1, p0, Lcom/kacha/pick/Picker$6;->val$dir:Ljava/io/File;

    iput-object p2, p0, Lcom/kacha/pick/Picker$6;->val$act:Landroid/app/Activity;

    iput p3, p0, Lcom/kacha/pick/Picker$6;->val$mine:I

    iput-object p4, p0, Lcom/kacha/pick/Picker$6;->val$token:[I

    iput-object p5, p0, Lcom/kacha/pick/Picker$6;->val$d:Landroid/app/Dialog;

    iput-object p6, p0, Lcom/kacha/pick/Picker$6;->val$pathView:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/kacha/pick/Picker$6;->val$list:Landroid/widget/LinearLayout;

    iput-object p8, p0, Lcom/kacha/pick/Picker$6;->val$hint:Landroid/widget/TextView;

    iput-object p9, p0, Lcom/kacha/pick/Picker$6;->val$curDir:[Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 349
    iget-object v0, p0, Lcom/kacha/pick/Picker$6;->val$dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v0

    const-string v1, "\u7cfb\u7edf\u4e0d\u8ba9\u8bfb\u8fd9\u4e2a\u6587\u4ef6\u5939"

    const/4 v2, 0x0

    if-eqz v0, :cond_41

    .line 350
    iget-object v0, p0, Lcom/kacha/pick/Picker$6;->val$dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 351
    if-nez v0, :cond_15

    .line 352
    nop

    .line 353
    goto :goto_40

    .line 355
    :cond_15
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 356
    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_1d
    if-ge v5, v3, :cond_2d

    aget-object v6, v0, v5

    .line 357
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_2a

    .line 358
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 356
    :cond_2a
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    .line 361
    :cond_2d
    new-array v0, v4, [Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/io/File;

    .line 362
    new-instance v1, Lcom/kacha/pick/Picker$6$1;

    invoke-direct {v1, p0}, Lcom/kacha/pick/Picker$6$1;-><init>(Lcom/kacha/pick/Picker$6;)V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 367
    nop

    .line 368
    move-object v1, v2

    move-object v2, v0

    .line 370
    :goto_40
    goto :goto_43

    .line 371
    :cond_41
    nop

    .line 372
    nop

    .line 374
    :goto_43
    iget-object v0, p0, Lcom/kacha/pick/Picker$6;->val$act:Landroid/app/Activity;

    new-instance v3, Lcom/kacha/pick/Picker$6$2;

    invoke-direct {v3, p0, v2, v1}, Lcom/kacha/pick/Picker$6$2;-><init>(Lcom/kacha/pick/Picker$6;[Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 382
    return-void
.end method
