.class Lcom/novagrab/ui/AudioFmtPanel$2;
.super Ljava/lang/Object;
.source "AudioFmtPanel.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/AudioFmtPanel;->install(Lcom/novagrab/ui/DetailActivity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$body:Landroid/widget/LinearLayout;

.field final synthetic val$head:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 92
    iput-object p1, p0, Lcom/novagrab/ui/AudioFmtPanel$2;->val$body:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/novagrab/ui/AudioFmtPanel$2;->val$head:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 94
    iget-object p1, p0, Lcom/novagrab/ui/AudioFmtPanel$2;->val$body:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    :cond_b
    move p1, v0

    .line 95
    :goto_c
    iget-object v1, p0, Lcom/novagrab/ui/AudioFmtPanel$2;->val$body:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_11

    goto :goto_13

    :cond_11
    const/16 v0, 0x8

    :goto_13
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 96
    iget-object v0, p0, Lcom/novagrab/ui/AudioFmtPanel$2;->val$head:Landroid/widget/TextView;

    # invokes: Lcom/novagrab/ui/AudioFmtPanel;->headText(Z)Ljava/lang/String;
    invoke-static {p1}, Lcom/novagrab/ui/AudioFmtPanel;->access$100(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    return-void
.end method
