.class public final Lcom/novagrab/ui/VideoFit;
.super Ljava/lang/Object;
.source "VideoFit.java"


# static fields
.field private static cur:Landroid/widget/VideoView;

.field private static hooked:Landroid/view/View;

.field private static vh:I

.field private static vw:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method static synthetic access$000()Landroid/widget/VideoView;
    .registers 1

    .line 16
    sget-object v0, Lcom/novagrab/ui/VideoFit;->cur:Landroid/widget/VideoView;

    return-object v0
.end method

.method static synthetic access$100(Landroid/widget/VideoView;)V
    .registers 1

    .line 16
    invoke-static {p0}, Lcom/novagrab/ui/VideoFit;->apply(Landroid/widget/VideoView;)V

    return-void
.end method

.method private static apply(Landroid/widget/VideoView;)V
    .registers 6

    .line 65
    invoke-virtual {p0}, Landroid/widget/VideoView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 66
    if-eqz v0, :cond_7a

    sget v1, Lcom/novagrab/ui/VideoFit;->vw:I

    if-lez v1, :cond_7a

    sget v1, Lcom/novagrab/ui/VideoFit;->vh:I

    if-gtz v1, :cond_11

    goto :goto_7a

    .line 69
    :cond_11
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 70
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 71
    if-lez v1, :cond_79

    if-gtz v0, :cond_1e

    goto :goto_79

    .line 74
    :cond_1e
    int-to-float v1, v1

    sget v2, Lcom/novagrab/ui/VideoFit;->vw:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    int-to-float v0, v0

    sget v2, Lcom/novagrab/ui/VideoFit;->vh:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 75
    sget v1, Lcom/novagrab/ui/VideoFit;->vw:I

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 76
    sget v3, Lcom/novagrab/ui/VideoFit;->vh:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 77
    invoke-virtual {p0}, Landroid/widget/VideoView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 78
    instance-of v3, v2, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v3, :cond_68

    .line 79
    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 80
    iget v3, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/16 v4, 0x11

    if-ne v3, v1, :cond_5e

    iget v3, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-ne v3, v0, :cond_5e

    iget v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-ne v3, v4, :cond_5e

    .line 81
    return-void

    .line 83
    :cond_5e
    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 84
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 85
    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 86
    invoke-virtual {p0, v2}, Landroid/widget/VideoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    goto :goto_78

    .line 88
    :cond_68
    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-ne v3, v1, :cond_71

    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v3, v0, :cond_71

    .line 89
    return-void

    .line 91
    :cond_71
    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 92
    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 93
    invoke-virtual {p0, v2}, Landroid/widget/VideoView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    :goto_78
    return-void

    .line 72
    :cond_79
    :goto_79
    return-void

    .line 67
    :cond_7a
    :goto_7a
    return-void
.end method

.method public static fit(Landroid/widget/VideoView;II)V
    .registers 3

    .line 29
    if-eqz p0, :cond_16

    if-lez p1, :cond_16

    if-gtz p2, :cond_7

    goto :goto_16

    .line 32
    :cond_7
    :try_start_7
    sput-object p0, Lcom/novagrab/ui/VideoFit;->cur:Landroid/widget/VideoView;

    .line 33
    sput p1, Lcom/novagrab/ui/VideoFit;->vw:I

    .line 34
    sput p2, Lcom/novagrab/ui/VideoFit;->vh:I

    .line 35
    invoke-static {}, Lcom/novagrab/ui/VideoFit;->hook()V

    .line 36
    invoke-static {p0}, Lcom/novagrab/ui/VideoFit;->apply(Landroid/widget/VideoView;)V
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_14

    .line 38
    goto :goto_15

    .line 37
    :catchall_14
    move-exception p0

    .line 39
    :goto_15
    return-void

    .line 30
    :cond_16
    :goto_16
    return-void
.end method

.method private static hook()V
    .registers 2

    .line 44
    :try_start_0
    sget-object v0, Lcom/novagrab/ui/VideoFit;->cur:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 45
    if-eqz v0, :cond_1a

    sget-object v1, Lcom/novagrab/ui/VideoFit;->hooked:Landroid/view/View;

    if-ne v0, v1, :cond_f

    goto :goto_1a

    .line 48
    :cond_f
    sput-object v0, Lcom/novagrab/ui/VideoFit;->hooked:Landroid/view/View;

    .line 49
    new-instance v1, Lcom/novagrab/ui/VideoFit$1;

    invoke-direct {v1}, Lcom/novagrab/ui/VideoFit$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1b

    .line 61
    goto :goto_1c

    .line 46
    :cond_1a
    :goto_1a
    return-void

    .line 60
    :catchall_1b
    move-exception v0

    .line 62
    :goto_1c
    return-void
.end method
