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

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 17

    .line 38
    move-object/from16 v1, p0

    const-string v0, "kacha-parts"

    :try_start_4
    const-string v2, "result"

    invoke-static {v1, v2}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 39
    if-nez v2, :cond_d

    .line 40
    return-void

    .line 42
    :cond_d
    const-string v3, "info"

    invoke-static {v2, v3}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 43
    if-nez v2, :cond_16

    .line 44
    return-void

    .line 46
    :cond_16
    const-string v3, "pages"

    invoke-static {v2, v3}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 47
    const-string v4, "pageIndex"

    invoke-static {v2, v4}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 49
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/ui/PartRow;->findDanmakuSection(Landroid/view/View;)Landroid/view/View;

    move-result-object v4

    .line 50
    if-nez v4, :cond_39

    .line 51
    return-void

    .line 53
    :cond_39
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    .line 54
    if-nez v5, :cond_42

    .line 55
    return-void

    .line 57
    :cond_42
    invoke-virtual {v5, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 58
    if-eqz v3, :cond_1ac

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    if-gt v6, v7, :cond_54

    goto/16 :goto_1ac

    .line 62
    :cond_54
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->density:F

    .line 63
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 64
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 65
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 66
    const/4 v9, 0x6

    invoke-static {v6, v9}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v0

    .line 67
    const/4 v10, 0x0

    invoke-virtual {v8, v10, v0, v10, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 69
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 70
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u9009\u96c6 \u00b7 \u5171 "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " \u96c6"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    const/high16 v11, 0x41400000    # 12.0f

    const/4 v12, 0x2

    invoke-virtual {v0, v12, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 72
    const v13, -0x565c3c

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 73
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 76
    invoke-virtual {v0, v10}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 77
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 79
    new-instance v14, Landroid/view/ViewGroup$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v14, v15, v15}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v13, v14}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    new-instance v14, Landroid/view/ViewGroup$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v14, v10, v15}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v14

    .line 87
    const/4 v0, 0x0

    :goto_cd
    if-ge v0, v14, :cond_196

    .line 88
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "P"

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    add-int/lit8 v10, v0, 0x1

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9
    :try_end_e4
    .catchall {:try_start_4 .. :try_end_e4} :catchall_1ad

    .line 90
    :try_start_e4
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v15, "part"

    invoke-static {v0, v15}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 91
    instance-of v15, v0, Ljava/lang/String;

    if-eqz v15, :cond_11f

    move-object v15, v0

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v15

    if-lez v15, :cond_11f

    .line 92
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v7, " "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    check-cast v0, Ljava/lang/String;

    const/16 v15, 0xa

    invoke-static {v0, v15}, Lcom/novagrab/ui/PartRow;->cut(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_11e
    .catchall {:try_start_e4 .. :try_end_11e} :catchall_120

    move-object v9, v0

    .line 95
    :cond_11f
    goto :goto_121

    .line 94
    :catchall_120
    move-exception v0

    .line 96
    :goto_121
    :try_start_121
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 97
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    invoke-virtual {v0, v12, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 99
    const/16 v7, 0xd

    invoke-static {v6, v7}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v9

    const/4 v15, 0x7

    invoke-static {v6, v15}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v11

    invoke-static {v6, v7}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v7

    invoke-static {v6, v15}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v15

    invoke-virtual {v0, v9, v11, v7, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 100
    if-ne v10, v2, :cond_146

    const/4 v7, 0x1

    goto :goto_147

    :cond_146
    const/4 v7, 0x0

    .line 101
    :goto_147
    if-eqz v7, :cond_14b

    const/4 v9, -0x1

    goto :goto_14e

    :cond_14b
    const v9, -0x90c01

    :goto_14e
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 102
    if-eqz v7, :cond_157

    const v9, -0x83a301

    goto :goto_15a

    :cond_157
    const v9, -0xe9eae2

    .line 103
    :goto_15a
    if-eqz v7, :cond_15f

    const/4 v7, 0x1

    const/4 v11, 0x0

    goto :goto_164

    :cond_15f
    const/4 v7, 0x1

    invoke-static {v6, v7}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v11

    :goto_164
    const/16 v15, 0xc

    invoke-static {v6, v15}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v15

    .line 102
    const v7, -0xd3d6c0

    invoke-static {v9, v11, v7, v15}, Lcom/novagrab/ui/PartRow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 104
    nop

    .line 105
    new-instance v7, Lcom/novagrab/ui/PartRow$1;

    invoke-direct {v7, v1, v10}, Lcom/novagrab/ui/PartRow$1;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 118
    const/4 v9, 0x6

    invoke-static {v6, v9}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 119
    invoke-virtual {v13, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    move v0, v10

    const/4 v7, 0x1

    const/4 v9, 0x6

    const/4 v10, -0x1

    const/high16 v11, 0x41400000    # 12.0f

    const/4 v15, -0x2

    goto/16 :goto_cd

    .line 122
    :cond_196
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 125
    const/4 v1, 0x6

    invoke-static {v6, v1}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 126
    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    invoke-virtual {v5, v8, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_1ab
    .catchall {:try_start_121 .. :try_end_1ab} :catchall_1ad

    .line 128
    goto :goto_1ae

    .line 59
    :cond_1ac
    :goto_1ac
    return-void

    .line 127
    :catchall_1ad
    move-exception v0

    .line 129
    :goto_1ae
    return-void
.end method

.method private static cut(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 138
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 139
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_b

    .line 140
    return-object p0

    .line 142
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

    .line 146
    int-to-float p1, p1

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 132
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 133
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 134
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static findDanmakuSection(Landroid/view/View;)Landroid/view/View;
    .registers 3

    .line 162
    const-string v0, "\u5f39\u5e55"

    invoke-static {p0, v0}, Lcom/novagrab/ui/PartRow;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    .line 163
    const/4 v0, 0x0

    if-nez p0, :cond_a

    .line 164
    return-object v0

    .line 166
    :cond_a
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 167
    if-nez p0, :cond_13

    .line 168
    return-object v0

    .line 170
    :cond_13
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 171
    if-eqz p0, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_24

    goto :goto_25

    .line 174
    :cond_24
    return-object p0

    .line 172
    :cond_25
    :goto_25
    return-object v0
.end method

.method private static findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 178
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_14

    .line 179
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 180
    if-eqz v1, :cond_14

    invoke-virtual {p1, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 181
    return-object v0

    .line 184
    :cond_14
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2f

    .line 185
    check-cast p0, Landroid/view/ViewGroup;

    .line 186
    const/4 v0, 0x0

    :goto_1b
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2f

    .line 187
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/novagrab/ui/PartRow;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 188
    if-eqz v1, :cond_2c

    .line 189
    return-object v1

    .line 186
    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 193
    :cond_2f
    const/4 p0, 0x0

    return-object p0
.end method

.method private static round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .line 150
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 151
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 152
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 153
    int-to-float p0, p3

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 154
    if-lez p1, :cond_15

    .line 155
    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 157
    :cond_15
    return-object v0
.end method
