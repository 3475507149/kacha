.class Lcom/novagrab/update/Updater$11;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/update/Updater;->one(Landroid/app/Activity;Ljava/lang/String;Lcom/novagrab/update/Updater$Remote;Lcom/novagrab/update/Updater$Bars;Landroid/os/Handler;)Ljava/io/File;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$b:Lcom/novagrab/update/Updater$Bars;

.field final synthetic val$gg:J

.field final synthetic val$p:I

.field final synthetic val$tt:J


# direct methods
.method constructor <init>(ILcom/novagrab/update/Updater$Bars;JJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 608
    iput p1, p0, Lcom/novagrab/update/Updater$11;->val$p:I

    iput-object p2, p0, Lcom/novagrab/update/Updater$11;->val$b:Lcom/novagrab/update/Updater$Bars;

    iput-wide p3, p0, Lcom/novagrab/update/Updater$11;->val$gg:J

    iput-wide p5, p0, Lcom/novagrab/update/Updater$11;->val$tt:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 610
    iget v0, p0, Lcom/novagrab/update/Updater$11;->val$p:I

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    if-ltz v0, :cond_0

    .line 611
    iget-object v0, p0, Lcom/novagrab/update/Updater$11;->val$b:Lcom/novagrab/update/Updater$Bars;

    iget-object v0, v0, Lcom/novagrab/update/Updater$Bars;->bar:Landroid/widget/ProgressBar;

    iget v3, p0, Lcom/novagrab/update/Updater$11;->val$p:I

    invoke-virtual {v0, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 612
    iget-object v0, p0, Lcom/novagrab/update/Updater$11;->val$b:Lcom/novagrab/update/Updater$Bars;

    iget-object v0, v0, Lcom/novagrab/update/Updater$Bars;->pct:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/novagrab/update/Updater$11;->val$p:I

    div-int/lit8 v4, v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "%"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 613
    iget-object v0, p0, Lcom/novagrab/update/Updater$11;->val$b:Lcom/novagrab/update/Updater$Bars;

    iget-object v0, v0, Lcom/novagrab/update/Updater$Bars;->stat:Landroid/widget/TextView;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v4, p0, Lcom/novagrab/update/Updater$11;->val$gg:J

    long-to-double v4, v4

    div-double/2addr v4, v1

    .line 614
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    iget-wide v5, p0, Lcom/novagrab/update/Updater$11;->val$tt:J

    long-to-double v5, v5

    div-double/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {v4, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "\u5df2\u4e0b\u8f7d %.1f / %.1f MB"

    .line 613
    invoke-static {v3, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 616
    :cond_0
    iget-object v0, p0, Lcom/novagrab/update/Updater$11;->val$b:Lcom/novagrab/update/Updater$Bars;

    iget-object v0, v0, Lcom/novagrab/update/Updater$Bars;->stat:Landroid/widget/TextView;

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v4, p0, Lcom/novagrab/update/Updater$11;->val$gg:J

    long-to-double v4, v4

    div-double/2addr v4, v1

    .line 617
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "\u5df2\u4e0b\u8f7d %.1f MB"

    .line 616
    invoke-static {v3, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
