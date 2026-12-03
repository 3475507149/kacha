.class public final Lcom/novagrab/ui/AudioFmtPanel;
.super Ljava/lang/Object;
.source "AudioFmtPanel.java"


# static fields
.field private static final C_CARD:I = 0x7f010008

.field private static final C_DIM:I = 0x7f01000b

.field private static final C_FAINT:I = 0x7f01000c

.field private static final C_OUTLINE:I = 0x7f010003

.field private static final C_PRIMARY:I = 0x7f010004

.field private static final C_SOFT:I = 0x7f01000e

.field private static final C_TEXT:I = 0x7f01000a

.field private static last:Landroid/view/View;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/DetailActivity;[Landroid/widget/TextView;)V
    .registers 2

    .line 14
    invoke-static {p0, p1}, Lcom/novagrab/ui/AudioFmtPanel;->paint(Lcom/novagrab/ui/DetailActivity;[Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$100(Z)Ljava/lang/String;
    .registers 1

    .line 14
    invoke-static {p0}, Lcom/novagrab/ui/AudioFmtPanel;->headText(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static clear()V
    .registers 3

    .line 31
    sget-object v0, Lcom/novagrab/ui/AudioFmtPanel;->last:Landroid/view/View;

    .line 32
    const/4 v1, 0x0

    sput-object v1, Lcom/novagrab/ui/AudioFmtPanel;->last:Landroid/view/View;

    .line 33
    if-nez v0, :cond_8

    return-void

    .line 34
    :cond_8
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    .line 35
    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_15

    .line 36
    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 38
    :cond_15
    return-void
.end method

.method private static headText(Z)Ljava/lang/String;
    .registers 4

    .line 140
    invoke-static {}, Lcom/novagrab/dl/AudioFmt;->key()Ljava/lang/String;

    move-result-object v0

    .line 141
    if-eqz p0, :cond_9

    const-string p0, "\u3000\u6536\u8d77 \u25b4"

    goto :goto_b

    :cond_9
    const-string p0, "\u3000\u70b9\u8fd9\u91cc\u9009\u683c\u5f0f \u25be"

    .line 142
    :goto_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5b58\u50a8\u683c\u5f0f\uff1a."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/novagrab/dl/AudioFmt;->shortLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hintText()Ljava/lang/String;
    .registers 1

    .line 146
    const-string v0, ".m4a / .mp4 / .aac \u90fd\u4e0d\u91cd\u7f16\u7801\uff0c\u5b58\u5b8c\u5373\u53ef\u64ad\u653e\uff1b.wav \u662f\u5f53\u573a\u89e3\u7801\u6210 PCM\uff0c\u957f\u89c6\u9891\u4f1a\u6162\u4e00\u70b9\uff0c\u4f53\u79ef\u5927 5~15 \u500d\u3002"

    return-object v0
.end method

.method public static install(Lcom/novagrab/ui/DetailActivity;Landroid/widget/LinearLayout;)V
    .registers 18

    .line 41
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v0, :cond_161

    if-nez v1, :cond_a

    goto/16 :goto_161

    .line 42
    :cond_a
    invoke-static/range {p0 .. p0}, Lcom/novagrab/dl/AudioFmt;->init(Landroid/content/Context;)V

    .line 43
    invoke-static {}, Lcom/novagrab/ui/AudioFmtPanel;->clear()V

    .line 44
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/ViewGroup;

    if-nez v2, :cond_19

    return-void

    .line 45
    :cond_19
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 47
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 48
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 49
    const-string v5, "audio_fmt"

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 50
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 52
    const/4 v5, 0x0

    invoke-static {v5}, Lcom/novagrab/ui/AudioFmtPanel;->headText(Z)Ljava/lang/String;

    move-result-object v8

    const v9, 0x7f01000a

    const/high16 v10, 0x41500000    # 13.0f

    invoke-static {v0, v8, v10, v9}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    .line 53
    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 54
    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v0, v12}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v12}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v8, v11, v13, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 55
    const v11, 0x7f010003

    const/high16 v13, 0x3f800000    # 1.0f

    const v14, 0x7f010008

    invoke-static {v0, v14, v11, v12, v13}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 57
    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v0, v13}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 58
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 61
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 62
    const/16 v14, 0x8

    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 63
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 64
    const/high16 v15, 0x40c00000    # 6.0f

    invoke-static {v0, v15}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v14, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 65
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    sget-object v5, Lcom/novagrab/dl/AudioFmt;->KEYS:[Ljava/lang/String;

    array-length v5, v5

    new-array v5, v5, [Landroid/widget/TextView;

    .line 68
    const/4 v14, 0x0

    :goto_a3
    sget-object v4, Lcom/novagrab/dl/AudioFmt;->KEYS:[Ljava/lang/String;

    array-length v4, v4

    if-ge v14, v4, :cond_10a

    .line 69
    sget-object v4, Lcom/novagrab/dl/AudioFmt;->KEYS:[Ljava/lang/String;

    aget-object v4, v4, v14

    .line 70
    const-string v13, ""

    const v12, 0x7f01000b

    invoke-static {v0, v13, v10, v12}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v12

    .line 71
    invoke-static {v0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static {v0, v10}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v10}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v12, v13, v15, v6, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 72
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "audio_fmt_"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v12, v6}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 73
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v6, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 74
    const/high16 v13, 0x40c00000    # 6.0f

    invoke-static {v0, v13}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    iput v15, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 75
    invoke-virtual {v12, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    new-instance v6, Lcom/novagrab/ui/AudioFmtPanel$1;

    invoke-direct {v6, v0, v4, v5, v1}, Lcom/novagrab/ui/AudioFmtPanel$1;-><init>(Lcom/novagrab/ui/DetailActivity;Ljava/lang/String;[Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    invoke-virtual {v12, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 84
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    aput-object v12, v5, v14

    .line 68
    add-int/lit8 v14, v14, 0x1

    move v6, v10

    move v15, v13

    const/4 v4, 0x1

    const/high16 v10, 0x41500000    # 13.0f

    const/high16 v12, 0x41400000    # 12.0f

    const/high16 v13, 0x41000000    # 8.0f

    goto :goto_a3

    .line 88
    :cond_10a
    invoke-static {}, Lcom/novagrab/ui/AudioFmtPanel;->hintText()Ljava/lang/String;

    move-result-object v4

    const v6, 0x7f01000c

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v0, v4, v7, v6}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 89
    invoke-static {v0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v0, v7}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    invoke-static {v0, v10}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v4, v6, v7, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 90
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    new-instance v4, Lcom/novagrab/ui/AudioFmtPanel$2;

    invoke-direct {v4, v11, v8}, Lcom/novagrab/ui/AudioFmtPanel$2;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 101
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    const/4 v6, 0x1

    add-int/2addr v4, v6

    .line 103
    const/4 v6, 0x0

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 104
    sput-object v3, Lcom/novagrab/ui/AudioFmtPanel;->last:Landroid/view/View;

    .line 105
    invoke-static {v0, v5}, Lcom/novagrab/ui/AudioFmtPanel;->paint(Lcom/novagrab/ui/DetailActivity;[Landroid/widget/TextView;)V

    .line 106
    invoke-static/range {p1 .. p1}, Lcom/novagrab/ui/AudioFmtPanel;->refreshLabels(Landroid/widget/LinearLayout;)V

    .line 107
    invoke-virtual/range {p0 .. p0}, Lcom/novagrab/ui/DetailActivity;->onAudioFmt()V

    .line 108
    return-void

    .line 41
    :cond_161
    :goto_161
    return-void
.end method

.method private static paint(Lcom/novagrab/ui/DetailActivity;[Landroid/widget/TextView;)V
    .registers 9

    .line 111
    invoke-static {}, Lcom/novagrab/dl/AudioFmt;->key()Ljava/lang/String;

    move-result-object v0

    .line 112
    const/4 v1, 0x0

    :goto_5
    array-length v2, p1

    if-ge v1, v2, :cond_61

    .line 113
    sget-object v2, Lcom/novagrab/dl/AudioFmt;->KEYS:[Ljava/lang/String;

    aget-object v2, v2, v1

    .line 114
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 115
    aget-object v4, p1, v1

    .line 116
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v3, :cond_1c

    const-string v6, "\u2713 "

    goto :goto_1e

    :cond_1c
    const-string v6, "\u3000"

    :goto_1e
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v2}, Lcom/novagrab/dl/AudioFmt;->optionText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    if-eqz v3, :cond_37

    const v2, 0x7f01000a

    goto :goto_3a

    :cond_37
    const v2, 0x7f01000b

    :goto_3a
    invoke-static {p0, v2}, Lcom/novagrab/ui/Ui;->color(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    if-eqz v3, :cond_47

    const v2, 0x7f01000e

    goto :goto_4a

    :cond_47
    const v2, 0x7f010008

    :goto_4a
    if-eqz v3, :cond_50

    const v3, 0x7f010004

    goto :goto_53

    :cond_50
    const v3, 0x7f010003

    :goto_53
    const/high16 v5, 0x41400000    # 12.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {p0, v2, v3, v5, v6}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 112
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 120
    :cond_61
    return-void
.end method

.method public static refreshLabels(Landroid/widget/LinearLayout;)V
    .registers 6

    .line 124
    if-nez p0, :cond_3

    return-void

    .line 125
    :cond_3
    invoke-static {}, Lcom/novagrab/dl/AudioFmt;->downloadLabel()Ljava/lang/String;

    move-result-object v0

    .line 126
    const/4 v1, 0x0

    :goto_8
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 127
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 128
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-nez v3, :cond_17

    goto :goto_3d

    .line 129
    :cond_17
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    .line 130
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_3d

    const-string v4, "audio_fmt"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_28

    goto :goto_3d

    .line 131
    :cond_28
    check-cast v2, Landroid/widget/LinearLayout;

    .line 132
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 133
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_3d

    .line 134
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    :cond_3d
    :goto_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 137
    :cond_40
    return-void
.end method
