.class public final Lcom/novagrab/update/LoginHint;
.super Ljava/lang/Object;
.source "LoginHint.java"


# static fields
.field private static final MARKER:Ljava/lang/Object;

.field private static volatile armed:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/novagrab/update/LoginHint;->MARKER:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .locals 0

    .line 19
    sput-boolean p0, Lcom/novagrab/update/LoginHint;->armed:Z

    return p0
.end method

.method private static build(Landroid/app/Activity;)Landroid/view/View;
    .locals 11

    .line 59
    invoke-static {p0}, Lcom/novagrab/update/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x10

    .line 60
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v1, 0x1a7c5cff

    const/high16 v2, 0x41800000    # 16.0f

    const v3, 0x3d7c5cff

    const/high16 v4, 0x3f800000    # 1.0f

    .line 61
    invoke-static {v1, v2, v3, v4, p0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 62
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v3, 0x41400000    # 12.0f

    .line 63
    invoke-static {p0, v3}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v1, v5, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 64
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40000000    # 2.0f

    .line 66
    invoke-static {p0, v6}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 67
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    invoke-static {p0}, Lcom/novagrab/update/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 70
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    invoke-direct {v6, v7, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "\u6ca1\u767b\u5f55\uff1a\u73b0\u5728\u53ea\u6709\u8bbf\u5ba2\u6863\u4f4d"

    const/high16 v8, 0x41580000    # 13.5f

    const v9, -0x90c01

    const/4 v10, 0x1

    .line 72
    invoke-static {p0, v6, v8, v9, v10}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 73
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v6, 0x41380000    # 11.5f

    const v8, -0x565c3c

    const-string v9, "1080P \u8d77\u8981\u767b\u5f55 B\u7ad9\uff1b1080P60 / 4K / 8K \u8fd8\u8981\u5927\u4f1a\u5458"

    .line 75
    invoke-static {p0, v9, v6, v8, v7}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 76
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x40a00000    # 5.0f

    .line 78
    invoke-static {p0, v8}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v8, 0x40400000    # 3.0f

    .line 79
    invoke-static {p0, v8}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 80
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u53bb\u767b\u5f55"

    const/high16 v4, 0x41480000    # 12.5f

    .line 85
    invoke-static {p0, v1, v4, v3, v10}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const-string v3, "sans-serif-medium"

    .line 86
    invoke-static {v3, v10}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v3, 0x11

    .line 87
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    const v3, -0xb273

    const/high16 v4, 0x42c80000    # 100.0f

    const v6, -0x83a301

    const v7, -0x56b401

    .line 88
    invoke-static {v6, v7, v3, v4, p0}, Lcom/novagrab/update/Ui;->pill(IIIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 89
    invoke-static {p0, v2}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v2}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v3, v6, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 90
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 92
    invoke-static {p0, v3}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 93
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 94
    new-instance v2, Lcom/novagrab/update/LoginHint$1;

    invoke-direct {v2, p0}, Lcom/novagrab/update/LoginHint$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public static sync(Landroid/app/Activity;Landroid/widget/LinearLayout;Z)V
    .locals 3

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_1

    .line 41
    :cond_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    return-void

    .line 44
    :cond_2
    sget-object v1, Lcom/novagrab/update/LoginHint;->MARKER:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 45
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_3
    if-nez p2, :cond_4

    return-void

    .line 50
    :cond_4
    :try_start_0
    invoke-static {p0}, Lcom/novagrab/update/LoginHint;->build(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    invoke-virtual {p0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p2, 0x0

    .line 55
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :catchall_0
    :cond_5
    :goto_1
    return-void
.end method

.method public static takeReparse()Z
    .locals 2

    .line 29
    sget-boolean v0, Lcom/novagrab/update/LoginHint;->armed:Z

    const/4 v1, 0x0

    .line 30
    sput-boolean v1, Lcom/novagrab/update/LoginHint;->armed:Z

    return v0
.end method
