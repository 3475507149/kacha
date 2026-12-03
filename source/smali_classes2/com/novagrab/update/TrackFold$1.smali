.class Lcom/novagrab/update/TrackFold$1;
.super Ljava/lang/Object;
.source "TrackFold.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/update/TrackFold;->attach(Landroid/view/View;[Landroid/view/View;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private open:Z

.field final synthetic val$closed:Ljava/lang/String;

.field final synthetic val$rest:[Landroid/view/View;

.field final synthetic val$toggle:Landroid/widget/TextView;


# direct methods
.method constructor <init>([Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lcom/novagrab/update/TrackFold$1;->val$rest:[Landroid/view/View;

    iput-object p2, p0, Lcom/novagrab/update/TrackFold$1;->val$toggle:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/novagrab/update/TrackFold$1;->val$closed:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 79
    iget-boolean p1, p0, Lcom/novagrab/update/TrackFold$1;->open:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/novagrab/update/TrackFold$1;->open:Z

    .line 80
    iget-object p1, p0, Lcom/novagrab/update/TrackFold$1;->val$rest:[Landroid/view/View;

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 81
    iget-boolean v4, p0, Lcom/novagrab/update/TrackFold$1;->open:Z

    if-eqz v4, :cond_0

    move v4, v1

    goto :goto_1

    :cond_0
    const/16 v4, 0x8

    :goto_1
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 83
    :cond_1
    iget-object p1, p0, Lcom/novagrab/update/TrackFold$1;->val$toggle:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/novagrab/update/TrackFold$1;->open:Z

    if-eqz v0, :cond_2

    const-string p0, "\u6536\u8d77\u5176\u4ed6\u7f16\u7801"

    goto :goto_2

    :cond_2
    iget-object p0, p0, Lcom/novagrab/update/TrackFold$1;->val$closed:Ljava/lang/String;

    :goto_2
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
