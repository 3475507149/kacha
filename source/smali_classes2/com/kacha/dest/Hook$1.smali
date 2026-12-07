.class Lcom/kacha/dest/Hook$1;
.super Ljava/lang/Object;
.source "Hook.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/kacha/dest/Hook;->attach0(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/kacha/dest/Hook$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 68
    iget-object p1, p0, Lcom/kacha/dest/Hook$1;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/kacha/dest/Saver;->pick(Landroid/app/Activity;)V

    .line 69
    return-void
.end method
