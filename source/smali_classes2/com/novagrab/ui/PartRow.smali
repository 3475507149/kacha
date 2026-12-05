.class public final Lcom/novagrab/ui/PartRow;
.super Ljava/lang/Object;
.source "PartRow.java"


# static fields
.field private static final CARD:I = -0xe9eae2

.field private static final DIM:I = -0x565c3c

.field private static final OUTLINE:I = -0xd3d6c0

.field private static final PRIMARY:I = -0x83a301

.field private static final TAG:Ljava/lang/String; = "kacha-parts"

.field private static final TEXT:I = -0x90c01


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    return-void
.end method

.method static synthetic access$000(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 1

    .line 26
    invoke-static {p0}, Lcom/novagrab/ui/PartRow;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 2

    .line 26
    invoke-static {p0, p1}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 4

    .line 40
    :try_start_0
    invoke-static {p0}, Lcom/novagrab/ui/PartRow;->attach0(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 43
    goto :goto_1f

    .line 41
    :catchall_4
    move-exception v0

    .line 42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9009\u96c6\u51fa\u9519 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/novagrab/ui/PartRow;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 44
    :goto_1f
    return-void
.end method

.method private static attach0(Landroid/app/Activity;)V
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    move-object/from16 v1, p0

    const-string v0, "result"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 48
    if-nez v0, :cond_b

    .line 49
    return-void

    .line 51
    :cond_b
    const-string v2, "info"

    invoke-static {v0, v2}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 52
    if-nez v0, :cond_14

    .line 53
    return-void

    .line 55
    :cond_14
    const-string v2, "pages"

    invoke-static {v0, v2}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 56
    const-string v3, "pageIndex"

    invoke-static {v0, v3}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 57
    const-string v4, "pageCount"

    invoke-static {v0, v4}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 59
    const/4 v4, 0x0

    if-nez v2, :cond_39

    const/4 v5, 0x0

    goto :goto_3d

    :cond_39
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    .line 60
    :goto_3d
    const/4 v6, 0x1

    if-gt v5, v6, :cond_6b

    .line 61
    if-le v0, v6, :cond_5f

    .line 62
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u9009\u96c6: \u5206P\u5217\u8868\u4e3a\u7a7a (\u5171"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "P)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_6a

    .line 63
    :cond_5f
    invoke-static/range {p0 .. p0}, Lcom/novagrab/ui/PartRow;->hasPageParam(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 64
    const-string v0, "\u9009\u96c6: \u6ca1\u62ff\u5230\u5206P\u5217\u8868 (\u5730\u5740\u91cc\u5e26 p=)"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 66
    :cond_6a
    :goto_6a
    return-void

    .line 69
    :cond_6b
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 70
    nop

    .line 71
    nop

    .line 74
    const-string v7, "danmaku_summary"

    invoke-static {v1, v7}, Lcom/novagrab/ui/PartRow;->byId(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    .line 75
    const/4 v9, -0x1

    if-eqz v7, :cond_a5

    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    instance-of v10, v10, Landroid/view/ViewGroup;

    if-eqz v10, :cond_a5

    .line 76
    invoke-virtual {v7}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Landroid/view/ViewGroup;

    .line 77
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    instance-of v10, v10, Landroid/view/ViewGroup;

    if-eqz v10, :cond_a5

    .line 78
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    check-cast v10, Landroid/view/ViewGroup;

    .line 79
    invoke-virtual {v10, v7}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v7

    .line 80
    if-gez v7, :cond_a7

    .line 81
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    goto :goto_a7

    .line 86
    :cond_a5
    const/4 v7, -0x1

    const/4 v10, 0x0

    :cond_a7
    :goto_a7
    if-nez v10, :cond_c8

    .line 87
    invoke-static {v0}, Lcom/novagrab/ui/PartRow;->findDanmakuSection(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 88
    if-eqz v0, :cond_c8

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v11

    instance-of v11, v11, Landroid/view/ViewGroup;

    if-eqz v11, :cond_c8

    .line 89
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Landroid/view/ViewGroup;

    .line 90
    invoke-virtual {v10, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v7

    .line 91
    if-gez v7, :cond_c8

    .line 92
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    .line 97
    :cond_c8
    const/4 v11, 0x2

    if-nez v10, :cond_108

    .line 98
    const v0, 0x1020002

    invoke-virtual {v1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 99
    if-eqz v0, :cond_e2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    if-nez v12, :cond_dd

    goto :goto_e2

    .line 100
    :cond_dd
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_e3

    :cond_e2
    :goto_e2
    const/4 v0, 0x0

    .line 101
    :goto_e3
    instance-of v12, v0, Landroid/view/ViewGroup;

    if-eqz v12, :cond_108

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    if-lez v12, :cond_108

    .line 102
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 103
    instance-of v12, v0, Landroid/view/ViewGroup;

    if-eqz v12, :cond_108

    .line 104
    move-object v10, v0

    check-cast v10, Landroid/view/ViewGroup;

    .line 105
    nop

    .line 106
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-le v0, v11, :cond_103

    const/4 v7, 0x2

    goto :goto_108

    :cond_103
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    move v7, v0

    .line 110
    :cond_108
    :goto_108
    if-nez v10, :cond_110

    .line 111
    const-string v0, "\u9009\u96c6: \u9875\u9762\u4e0a\u627e\u4e0d\u5230\u63d2\u5165\u4f4d\u7f6e"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 112
    return-void

    .line 115
    :cond_110
    const-string v0, "kacha-parts"

    invoke-virtual {v10, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v12

    .line 116
    :goto_116
    if-eqz v12, :cond_120

    .line 117
    invoke-virtual {v10, v12}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 118
    invoke-virtual {v10, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v12

    goto :goto_116

    .line 121
    :cond_120
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v12

    iget v12, v12, Landroid/util/DisplayMetrics;->density:F

    .line 122
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 123
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 124
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 125
    const/4 v14, 0x6

    invoke-static {v12, v14}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v0

    .line 126
    invoke-virtual {v13, v4, v0, v4, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 128
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 129
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u9009\u96c6 \u00b7 \u5171 "

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v15, " \u96c6"

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 130
    const/high16 v8, 0x41400000    # 12.0f

    invoke-virtual {v0, v11, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 131
    const v15, -0x565c3c

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 135
    invoke-virtual {v0, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 136
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 137
    invoke-virtual {v15, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 138
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v4, v14, v14}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v15, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v4, v9, v14}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    const/4 v0, 0x0

    :goto_18e
    if-ge v0, v5, :cond_251

    .line 146
    add-int/lit8 v4, v0, 0x1

    .line 147
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "P"

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 148
    nop

    .line 150
    :try_start_1a6
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v14, "part"

    invoke-static {v0, v14}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1b0
    .catchall {:try_start_1a6 .. :try_end_1b0} :catchall_1b1

    .line 152
    goto :goto_1b3

    .line 151
    :catchall_1b1
    move-exception v0

    const/4 v0, 0x0

    .line 153
    :goto_1b3
    instance-of v14, v0, Ljava/lang/String;

    if-eqz v14, :cond_1e0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_1e0

    .line 154
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v14, " "

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v14, 0xa

    invoke-static {v0, v14}, Lcom/novagrab/ui/PartRow;->cut(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 156
    :cond_1e0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    invoke-virtual {v0, v11, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 159
    const/16 v9, 0xd

    invoke-static {v12, v9}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v14

    const/4 v8, 0x7

    invoke-static {v12, v8}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v11

    invoke-static {v12, v9}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v9

    invoke-static {v12, v8}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v8

    invoke-virtual {v0, v14, v11, v9, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 160
    if-ne v4, v3, :cond_205

    const/4 v8, 0x1

    goto :goto_206

    :cond_205
    const/4 v8, 0x0

    .line 161
    :goto_206
    if-eqz v8, :cond_20a

    const/4 v9, -0x1

    goto :goto_20d

    :cond_20a
    const v9, -0x90c01

    :goto_20d
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 162
    if-eqz v8, :cond_216

    const v9, -0x83a301

    goto :goto_219

    :cond_216
    const v9, -0xe9eae2

    .line 163
    :goto_219
    if-eqz v8, :cond_21d

    const/4 v8, 0x0

    goto :goto_221

    :cond_21d
    invoke-static {v12, v6}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v8

    :goto_221
    const/16 v11, 0xc

    invoke-static {v12, v11}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v11

    .line 162
    const v14, -0xd3d6c0

    invoke-static {v9, v8, v14, v11}, Lcom/novagrab/ui/PartRow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 164
    new-instance v8, Lcom/novagrab/ui/PartRow$1;

    invoke-direct {v8, v1, v4}, Lcom/novagrab/ui/PartRow$1;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 183
    const/4 v11, 0x6

    invoke-static {v12, v11}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v14

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 184
    invoke-virtual {v15, v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    move v0, v4

    const/high16 v8, 0x41400000    # 12.0f

    const/4 v9, -0x1

    const/4 v11, 0x2

    const/4 v14, -0x2

    goto/16 :goto_18e

    .line 187
    :cond_251
    const/4 v9, -0x2

    const/4 v11, 0x6

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 190
    invoke-static {v12, v11}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 191
    if-ltz v7, :cond_267

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-le v7, v1, :cond_26b

    .line 192
    :cond_267
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    .line 194
    :cond_26b
    invoke-virtual {v10, v13, v7, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 195
    invoke-virtual {v10}, Landroid/view/ViewGroup;->requestLayout()V

    .line 196
    return-void
.end method

.method private static brief(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 3

    .line 220
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 221
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 222
    if-eqz p0, :cond_2b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2b

    .line 223
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 225
    :cond_2b
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x28

    if-le p0, v1, :cond_38

    .line 226
    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 228
    :cond_38
    return-object v0
.end method

.method private static byId(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .registers 6

    .line 233
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 234
    if-nez p1, :cond_12

    .line 235
    return-object v0

    .line 237
    :cond_12
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_17

    return-object p0

    .line 238
    :catchall_17
    move-exception p0

    .line 239
    return-object v0
.end method

.method private static cut(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 258
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 259
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_b

    .line 260
    return-object p0

    .line 262
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u2026"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static dp(FI)I
    .registers 2

    .line 266
    int-to-float p1, p1

    mul-float p0, p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 244
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 245
    :goto_4
    if-eqz v0, :cond_19

    .line 247
    :try_start_6
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 248
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 249
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_12
    .catch Ljava/lang/NoSuchFieldException; {:try_start_6 .. :try_end_12} :catch_13

    return-object p0

    .line 250
    :catch_13
    move-exception v1

    .line 251
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 252
    goto :goto_4

    .line 254
    :cond_19
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static findDanmakuSection(Landroid/view/View;)Landroid/view/View;
    .registers 3

    .line 282
    const-string v0, "\u5f39\u5e55"

    invoke-static {p0, v0}, Lcom/novagrab/ui/PartRow;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    .line 283
    const/4 v0, 0x0

    if-nez p0, :cond_a

    .line 284
    return-object v0

    .line 286
    :cond_a
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 287
    if-nez p0, :cond_13

    .line 288
    return-object v0

    .line 290
    :cond_13
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 291
    if-eqz p0, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_24

    goto :goto_25

    .line 294
    :cond_24
    return-object p0

    .line 292
    :cond_25
    :goto_25
    return-object v0
.end method

.method private static findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 298
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_14

    .line 299
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 300
    if-eqz v1, :cond_14

    invoke-virtual {p1, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 301
    return-object v0

    .line 304
    :cond_14
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2f

    .line 305
    check-cast p0, Landroid/view/ViewGroup;

    .line 306
    const/4 v0, 0x0

    :goto_1b
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2f

    .line 307
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/novagrab/ui/PartRow;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 308
    if-eqz v1, :cond_2c

    .line 309
    return-object v1

    .line 306
    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 313
    :cond_2f
    const/4 p0, 0x0

    return-object p0
.end method

.method private static hasPageParam(Landroid/app/Activity;)Z
    .registers 3

    .line 201
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "input"

    invoke-static {p0, v1}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 202
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_1f

    .line 203
    check-cast p0, Ljava/lang/String;

    .line 204
    const-string v1, "?p="

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 205
    if-ltz v1, :cond_1e

    add-int/lit8 v1, v1, 0x4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_20

    if-ge v1, p0, :cond_1e

    const/4 v0, 0x1

    :cond_1e
    return v0

    .line 208
    :cond_1f
    goto :goto_21

    .line 207
    :catchall_20
    move-exception p0

    .line 209
    :goto_21
    return v0
.end method

.method private static round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .line 270
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 271
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 272
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 273
    int-to-float p0, p3

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 274
    if-lez p1, :cond_15

    .line 275
    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 277
    :cond_15
    return-object v0
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 214
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 216
    goto :goto_a

    .line 215
    :catchall_9
    move-exception p0

    .line 217
    :goto_a
    return-void
.end method
