.class Lcom/novagrab/ui/AudioFmtPanel$1;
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
.field final synthetic val$act:Lcom/novagrab/ui/DetailActivity;

.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$k:Ljava/lang/String;

.field final synthetic val$rows:[Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/DetailActivity;Ljava/lang/String;[Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lcom/novagrab/ui/AudioFmtPanel$1;->val$act:Lcom/novagrab/ui/DetailActivity;

    iput-object p2, p0, Lcom/novagrab/ui/AudioFmtPanel$1;->val$k:Ljava/lang/String;

    iput-object p3, p0, Lcom/novagrab/ui/AudioFmtPanel$1;->val$rows:[Landroid/widget/TextView;

    iput-object p4, p0, Lcom/novagrab/ui/AudioFmtPanel$1;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 78
    iget-object p1, p0, Lcom/novagrab/ui/AudioFmtPanel$1;->val$act:Lcom/novagrab/ui/DetailActivity;

    iget-object v0, p0, Lcom/novagrab/ui/AudioFmtPanel$1;->val$k:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/novagrab/dl/AudioFmt;->set(Landroid/content/Context;Ljava/lang/String;)V

    .line 79
    iget-object p1, p0, Lcom/novagrab/ui/AudioFmtPanel$1;->val$act:Lcom/novagrab/ui/DetailActivity;

    iget-object v0, p0, Lcom/novagrab/ui/AudioFmtPanel$1;->val$rows:[Landroid/widget/TextView;

    # invokes: Lcom/novagrab/ui/AudioFmtPanel;->paint(Lcom/novagrab/ui/DetailActivity;[Landroid/widget/TextView;)V
    invoke-static {p1, v0}, Lcom/novagrab/ui/AudioFmtPanel;->access$000(Lcom/novagrab/ui/DetailActivity;[Landroid/widget/TextView;)V

    .line 80
    iget-object p1, p0, Lcom/novagrab/ui/AudioFmtPanel$1;->val$box:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/novagrab/ui/AudioFmtPanel;->refreshLabels(Landroid/widget/LinearLayout;)V

    .line 81
    iget-object p1, p0, Lcom/novagrab/ui/AudioFmtPanel$1;->val$act:Lcom/novagrab/ui/DetailActivity;

    invoke-virtual {p1}, Lcom/novagrab/ui/DetailActivity;->onAudioFmt()V

    .line 82
    return-void
.end method
