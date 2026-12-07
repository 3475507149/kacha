.class Lcom/kacha/pick/Picker$7;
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

.field final synthetic val$curDir:[Ljava/io/File;

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$dir:Ljava/io/File;

.field final synthetic val$hint:Landroid/widget/TextView;

.field final synthetic val$list:Landroid/widget/LinearLayout;

.field final synthetic val$pathView:Landroid/widget/TextView;

.field final synthetic val$token:[I


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;[I)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 393
    iput-object p1, p0, Lcom/kacha/pick/Picker$7;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/kacha/pick/Picker$7;->val$d:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/kacha/pick/Picker$7;->val$pathView:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/kacha/pick/Picker$7;->val$list:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/kacha/pick/Picker$7;->val$hint:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/kacha/pick/Picker$7;->val$dir:Ljava/io/File;

    iput-object p7, p0, Lcom/kacha/pick/Picker$7;->val$curDir:[Ljava/io/File;

    iput-object p8, p0, Lcom/kacha/pick/Picker$7;->val$token:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 10

    .line 395
    iget-object v0, p0, Lcom/kacha/pick/Picker$7;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/kacha/pick/Picker$7;->val$d:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/kacha/pick/Picker$7;->val$pathView:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/kacha/pick/Picker$7;->val$list:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/kacha/pick/Picker$7;->val$hint:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/kacha/pick/Picker$7;->val$dir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    iget-object v6, p0, Lcom/kacha/pick/Picker$7;->val$curDir:[Ljava/io/File;

    iget-object v7, p0, Lcom/kacha/pick/Picker$7;->val$token:[I

    invoke-static/range {v0 .. v7}, Lcom/kacha/pick/Picker;->load(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;[I)V

    .line 396
    return-void
.end method
