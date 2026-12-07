.class Lcom/kacha/pick/Picker$5;
.super Ljava/lang/Object;
.source "Picker.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kacha/pick/Picker;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$curDir:[Ljava/io/File;

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$hint:Landroid/widget/TextView;

.field final synthetic val$list:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>([Ljava/io/File;Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 279
    iput-object p1, p0, Lcom/kacha/pick/Picker$5;->val$curDir:[Ljava/io/File;

    iput-object p2, p0, Lcom/kacha/pick/Picker$5;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/kacha/pick/Picker$5;->val$d:Landroid/app/Dialog;

    iput-object p4, p0, Lcom/kacha/pick/Picker$5;->val$hint:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/kacha/pick/Picker$5;->val$list:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 281
    iget-object p1, p0, Lcom/kacha/pick/Picker$5;->val$curDir:[Ljava/io/File;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-static {p1}, Lcom/kacha/pick/Picker;->probe(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 282
    if-nez p1, :cond_1a

    .line 283
    iget-object p1, p0, Lcom/kacha/pick/Picker$5;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/kacha/pick/Picker$5;->val$curDir:[Ljava/io/File;

    aget-object v0, v1, v0

    invoke-static {p1, v0}, Lcom/kacha/dest/Saver;->setDir(Landroid/app/Activity;Ljava/io/File;)V

    .line 284
    iget-object p1, p0, Lcom/kacha/pick/Picker$5;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 285
    return-void

    .line 287
    :cond_1a
    iget-object v1, p0, Lcom/kacha/pick/Picker$5;->val$hint:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 288
    iget-object p1, p0, Lcom/kacha/pick/Picker$5;->val$hint:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 289
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt p1, v1, :cond_45

    invoke-static {}, Lcom/kacha/pick/Picker;->allFiles()Z

    move-result p1

    if-nez p1, :cond_45

    .line 290
    iget-object p1, p0, Lcom/kacha/pick/Picker$5;->val$list:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/kacha/pick/Picker$5;->val$act:Landroid/app/Activity;

    new-instance v2, Lcom/kacha/pick/Picker$5$1;

    invoke-direct {v2, p0}, Lcom/kacha/pick/Picker$5$1;-><init>(Lcom/kacha/pick/Picker$5;)V

    const-string v3, "\u53bb\u5f00\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\u300d"

    const v4, -0x83a301

    invoke-static {v1, v3, v4, v2}, Lcom/kacha/pick/Picker;->row(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 298
    :cond_45
    return-void
.end method
