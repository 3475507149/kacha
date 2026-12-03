.class Lcom/novagrab/update/Updater$10;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/update/Updater;->download(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Lcom/novagrab/update/Updater$Bars;Landroid/os/Handler;)Ljava/io/File;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$b:Lcom/novagrab/update/Updater$Bars;

.field final synthetic val$step:I


# direct methods
.method constructor <init>(Lcom/novagrab/update/Updater$Bars;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 556
    iput-object p1, p0, Lcom/novagrab/update/Updater$10;->val$b:Lcom/novagrab/update/Updater$Bars;

    iput p2, p0, Lcom/novagrab/update/Updater$10;->val$step:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 558
    iget-object v0, p0, Lcom/novagrab/update/Updater$10;->val$b:Lcom/novagrab/update/Updater$Bars;

    iget-object v0, v0, Lcom/novagrab/update/Updater$Bars;->bar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 559
    iget-object v0, p0, Lcom/novagrab/update/Updater$10;->val$b:Lcom/novagrab/update/Updater$Bars;

    iget-object v0, v0, Lcom/novagrab/update/Updater$Bars;->pct:Landroid/widget/TextView;

    const-string v1, "0%"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 560
    iget-object v0, p0, Lcom/novagrab/update/Updater$10;->val$b:Lcom/novagrab/update/Updater$Bars;

    iget-object v0, v0, Lcom/novagrab/update/Updater$Bars;->stat:Landroid/widget/TextView;

    iget p0, p0, Lcom/novagrab/update/Updater$10;->val$step:I

    if-nez p0, :cond_0

    const-string p0, "\u6b63\u5728\u8fde\u63a5\u66f4\u65b0\u670d\u52a1\u5668 \u2026"

    goto :goto_0

    :cond_0
    const-string p0, "\u6362\u4e2a\u7ebf\u8def\u91cd\u8bd5 \u2026"

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
