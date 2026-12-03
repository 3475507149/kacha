.class public final Lcom/novagrab/update/TrackFold;
.super Ljava/lang/Object;
.source "TrackFold.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static attach(Landroid/view/View;[Landroid/view/View;Ljava/lang/String;)V
    .locals 5

    .line 62
    move-object v0, p0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 63
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8fd8\u6709 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u00b7 \u70b9\u5f00"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 64
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x2

    const/high16 v3, 0x41380000    # 11.5f

    .line 65
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const v2, -0x749401

    .line 66
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const-string v2, "sans-serif-medium"

    const/4 v3, 0x0

    .line 67
    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 68
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 69
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 72
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 73
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance p0, Lcom/novagrab/update/TrackFold$1;

    invoke-direct {p0, p1, v1, p2}, Lcom/novagrab/update/TrackFold$1;-><init>([Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static codecName(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x7

    if-eq p0, v0, :cond_2

    const/16 v0, 0xc

    if-eq p0, v0, :cond_1

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    const-string p0, "\u5176\u4ed6\u7f16\u7801"

    return-object p0

    :cond_0
    const-string p0, "AV1"

    return-object p0

    :cond_1
    const-string p0, "H.265"

    return-object p0

    :cond_2
    const-string p0, "H.264"

    return-object p0
.end method

.method private static codecidOf(Landroid/view/View;)I
    .locals 3

    .line 98
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 99
    instance-of v0, p0, Ljava/lang/String;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 100
    :cond_0
    check-cast p0, Ljava/lang/String;

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 101
    array-length v0, p0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x1

    .line 103
    :try_start_0
    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return v1
.end method

.method private static doFold(Landroid/widget/LinearLayout;)V
    .locals 11

    .line 33
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_5

    .line 36
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/novagrab/update/TrackFold;->qnOf(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v3, v1, 0x1

    move v4, v3

    if-eqz v2, :cond_0

    :goto_1
    if-ge v4, v0, :cond_0

    .line 39
    invoke-virtual {p0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5}, Lcom/novagrab/update/TrackFold;->qnOf(Landroid/view/View;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    if-eqz v2, :cond_3

    sub-int v2, v4, v1

    const/4 v5, 0x1

    if-le v2, v5, :cond_3

    .line 42
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    add-int/lit8 v2, v2, -0x1

    .line 43
    new-array v2, v2, [Landroid/view/View;

    .line 44
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move v8, v3

    :goto_2
    if-ge v8, v4, :cond_2

    .line 46
    invoke-virtual {p0, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    sub-int v10, v8, v1

    sub-int/2addr v10, v5

    .line 47
    aput-object v9, v2, v10

    const/16 v10, 0x8

    .line 48
    invoke-virtual {v9, v10}, Landroid/view/View;->setVisibility(I)V

    .line 49
    invoke-static {v9}, Lcom/novagrab/update/TrackFold;->codecidOf(Landroid/view/View;)I

    move-result v9

    invoke-static {v9}, Lcom/novagrab/update/TrackFold;->codecName(I)Ljava/lang/String;

    move-result-object v9

    .line 50
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-lez v10, :cond_1

    const-string v10, " / "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    :cond_1
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 53
    :cond_2
    instance-of v5, v6, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_3

    .line 54
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v2, v5}, Lcom/novagrab/update/TrackFold;->attach(Landroid/view/View;[Landroid/view/View;Ljava/lang/String;)V

    :cond_3
    if-le v4, v1, :cond_4

    move v1, v4

    goto :goto_0

    :cond_4
    move v1, v3

    goto :goto_0

    :cond_5
    return-void
.end method

.method public static fold(Landroid/widget/LinearLayout;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 27
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/novagrab/update/TrackFold;->doFold(Landroid/widget/LinearLayout;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static qnOf(Landroid/view/View;)Ljava/lang/String;
    .locals 2

    .line 90
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    .line 91
    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 92
    :cond_0
    check-cast p0, Ljava/lang/String;

    const/16 v0, 0x2f

    .line 93
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_1

    const/4 v1, 0x0

    .line 94
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method
