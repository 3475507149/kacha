.class Lcom/kacha/pick/Picker$3;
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

.field final synthetic val$nameIn:Landroid/widget/EditText;

.field final synthetic val$newRow:Landroid/widget/LinearLayout;

.field final synthetic val$pathView:Landroid/widget/TextView;

.field final synthetic val$token:[I


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/TextView;[Ljava/io/File;Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;[ILandroid/widget/LinearLayout;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 251
    iput-object p1, p0, Lcom/kacha/pick/Picker$3;->val$nameIn:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/kacha/pick/Picker$3;->val$hint:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/kacha/pick/Picker$3;->val$curDir:[Ljava/io/File;

    iput-object p4, p0, Lcom/kacha/pick/Picker$3;->val$act:Landroid/app/Activity;

    iput-object p5, p0, Lcom/kacha/pick/Picker$3;->val$d:Landroid/app/Dialog;

    iput-object p6, p0, Lcom/kacha/pick/Picker$3;->val$pathView:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/kacha/pick/Picker$3;->val$list:Landroid/widget/LinearLayout;

    iput-object p8, p0, Lcom/kacha/pick/Picker$3;->val$token:[I

    iput-object p9, p0, Lcom/kacha/pick/Picker$3;->val$newRow:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 12

    .line 253
    iget-object p1, p0, Lcom/kacha/pick/Picker$3;->val$nameIn:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 254
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    .line 255
    iget-object p1, p0, Lcom/kacha/pick/Picker$3;->val$hint:Landroid/widget/TextView;

    const-string v0, "\u5148\u5199\u4e2a\u540d\u5b57"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 256
    iget-object p1, p0, Lcom/kacha/pick/Picker$3;->val$hint:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 257
    return-void

    .line 259
    :cond_22
    new-instance v7, Ljava/io/File;

    iget-object v0, p0, Lcom/kacha/pick/Picker$3;->val$curDir:[Ljava/io/File;

    aget-object v0, v0, v1

    invoke-direct {v7, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 260
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_43

    .line 261
    iget-object v2, p0, Lcom/kacha/pick/Picker$3;->val$act:Landroid/app/Activity;

    iget-object v3, p0, Lcom/kacha/pick/Picker$3;->val$d:Landroid/app/Dialog;

    iget-object v4, p0, Lcom/kacha/pick/Picker$3;->val$pathView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/kacha/pick/Picker$3;->val$list:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/kacha/pick/Picker$3;->val$hint:Landroid/widget/TextView;

    iget-object v8, p0, Lcom/kacha/pick/Picker$3;->val$curDir:[Ljava/io/File;

    iget-object v9, p0, Lcom/kacha/pick/Picker$3;->val$token:[I

    invoke-static/range {v2 .. v9}, Lcom/kacha/pick/Picker;->load(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;[I)V

    goto :goto_73

    .line 262
    :cond_43
    invoke-virtual {v7}, Ljava/io/File;->mkdir()Z

    move-result p1

    if-eqz p1, :cond_67

    .line 263
    iget-object p1, p0, Lcom/kacha/pick/Picker$3;->val$newRow:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 264
    iget-object p1, p0, Lcom/kacha/pick/Picker$3;->val$hint:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 265
    iget-object v2, p0, Lcom/kacha/pick/Picker$3;->val$act:Landroid/app/Activity;

    iget-object v3, p0, Lcom/kacha/pick/Picker$3;->val$d:Landroid/app/Dialog;

    iget-object v4, p0, Lcom/kacha/pick/Picker$3;->val$pathView:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/kacha/pick/Picker$3;->val$list:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/kacha/pick/Picker$3;->val$hint:Landroid/widget/TextView;

    iget-object v8, p0, Lcom/kacha/pick/Picker$3;->val$curDir:[Ljava/io/File;

    iget-object v9, p0, Lcom/kacha/pick/Picker$3;->val$token:[I

    invoke-static/range {v2 .. v9}, Lcom/kacha/pick/Picker;->load(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;[I)V

    goto :goto_73

    .line 267
    :cond_67
    iget-object p1, p0, Lcom/kacha/pick/Picker$3;->val$hint:Landroid/widget/TextView;

    const-string v0, "\u5efa\u4e0d\u4e86\uff1a\u8fd9\u4e2a\u6587\u4ef6\u5939\u7cfb\u7edf\u4e0d\u7ed9\u5199"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 268
    iget-object p1, p0, Lcom/kacha/pick/Picker$3;->val$hint:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 270
    :goto_73
    return-void
.end method
