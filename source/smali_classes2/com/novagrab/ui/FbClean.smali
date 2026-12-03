.class public final Lcom/novagrab/ui/FbClean;
.super Ljava/lang/Object;
.source "FbClean.java"


# static fields
.field private static final ID_FOOT:I = 0x7f030067

.field private static final ID_KEY_BOX:I = 0x7f030063

.field private static final ID_KEY_TOGGLE:I = 0x7f030062


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    return-void
.end method

.method public static apply(Landroid/app/Activity;)V
    .registers 2

    .line 18
    const v0, 0x7f030062

    invoke-static {p0, v0}, Lcom/novagrab/ui/FbClean;->hide(Landroid/app/Activity;I)V

    .line 19
    const v0, 0x7f030063

    invoke-static {p0, v0}, Lcom/novagrab/ui/FbClean;->hide(Landroid/app/Activity;I)V

    .line 20
    const v0, 0x7f030067

    invoke-static {p0, v0}, Lcom/novagrab/ui/FbClean;->hide(Landroid/app/Activity;I)V

    .line 21
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const-string v0, "\u53d1\u9001\u8bbe\u7f6e"

    invoke-static {p0, v0}, Lcom/novagrab/ui/FbClean;->hideByText(Landroid/view/View;Ljava/lang/String;)Z

    .line 22
    return-void
.end method

.method private static hide(Landroid/app/Activity;I)V
    .registers 2

    .line 25
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 26
    if-eqz p0, :cond_b

    .line 27
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 29
    :cond_b
    return-void
.end method

.method private static hideByText(Landroid/view/View;Ljava/lang/String;)Z
    .registers 6

    .line 32
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 33
    return v0

    .line 35
    :cond_4
    instance-of v1, p0, Landroid/widget/TextView;

    const/4 v2, 0x1

    if-eqz v1, :cond_28

    .line 36
    move-object v1, p0

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 37
    if-eqz v1, :cond_28

    invoke-virtual {p1, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 38
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 39
    instance-of v3, v1, Landroid/view/View;

    if-eqz v3, :cond_28

    .line 40
    check-cast v1, Landroid/view/View;

    const/16 p0, 0x8

    invoke-virtual {v1, p0}, Landroid/view/View;->setVisibility(I)V

    .line 41
    return v2

    .line 45
    :cond_28
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_43

    .line 46
    check-cast p0, Landroid/view/ViewGroup;

    .line 47
    move v1, v0

    :goto_2f
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_43

    .line 48
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/novagrab/ui/FbClean;->hideByText(Landroid/view/View;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 49
    return v2

    .line 47
    :cond_40
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    .line 53
    :cond_43
    return v0
.end method
