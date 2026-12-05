.class public final Lcom/novagrab/ui/PartRow;
.super Ljava/lang/Object;
.source "PartRow.java"


# static fields
.field private static volatile BUSY:Z = false

.field private static final CARD:I = -0xe9eae2

.field private static final DIM:I = -0x565c3c

.field private static HEAD:Landroid/widget/TextView; = null

.field private static final OUTLINE:I = -0xd3d6c0

.field private static final PRIMARY:I = -0x83a301

.field private static final TAG:Ljava/lang/String; = "kacha-parts"

.field private static final TEXT:I = -0x90c01


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;I)V
    .registers 2

    .line 28
    invoke-static {p0, p1}, Lcom/novagrab/ui/PartRow;->switchTo(Landroid/app/Activity;I)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    invoke-static {p0, p1}, Lcom/novagrab/ui/PartRow;->grab(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 28
    sput-boolean p0, Lcom/novagrab/ui/PartRow;->BUSY:Z

    return p0
.end method

.method static synthetic access$300(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 1

    .line 28
    invoke-static {p0}, Lcom/novagrab/ui/PartRow;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljava/lang/String;)V
    .registers 1

    .line 28
    invoke-static {p0}, Lcom/novagrab/ui/PartRow;->status(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 2

    .line 28
    invoke-static {p0, p1}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    invoke-static {p0, p1, p2}, Lcom/novagrab/ui/PartRow;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$700(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    invoke-static {p0, p1}, Lcom/novagrab/ui/PartRow;->call(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 4

    .line 46
    :try_start_0
    invoke-static {p0}, Lcom/novagrab/ui/PartRow;->attach0(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 49
    goto :goto_1f

    .line 47
    :catchall_4
    move-exception v0

    .line 48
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

    .line 50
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

    .line 53
    move-object/from16 v1, p0

    const/4 v2, 0x0

    sput-object v2, Lcom/novagrab/ui/PartRow;->HEAD:Landroid/widget/TextView;

    .line 54
    const-string v0, "result"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 55
    if-nez v0, :cond_e

    .line 56
    return-void

    .line 58
    :cond_e
    const-string v3, "info"

    invoke-static {v0, v3}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 59
    if-nez v0, :cond_17

    .line 60
    return-void

    .line 62
    :cond_17
    const-string v3, "pages"

    invoke-static {v0, v3}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 63
    const-string v4, "pageIndex"

    invoke-static {v0, v4}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 64
    const-string v5, "pageCount"

    invoke-static {v0, v5}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 66
    const/4 v5, 0x0

    if-nez v3, :cond_3c

    const/4 v6, 0x0

    goto :goto_40

    :cond_3c
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    .line 67
    :goto_40
    const/4 v7, 0x1

    if-gt v6, v7, :cond_6e

    .line 68
    if-le v0, v7, :cond_62

    .line 69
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

    goto :goto_6d

    .line 70
    :cond_62
    invoke-static/range {p0 .. p0}, Lcom/novagrab/ui/PartRow;->hasPageParam(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 71
    const-string v0, "\u9009\u96c6: \u6ca1\u62ff\u5230\u5206P\u5217\u8868 (\u5730\u5740\u91cc\u5e26 p=)"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 73
    :cond_6d
    :goto_6d
    return-void

    .line 76
    :cond_6e
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 77
    nop

    .line 78
    nop

    .line 81
    const-string v8, "danmaku_summary"

    invoke-static {v1, v8}, Lcom/novagrab/ui/PartRow;->byId(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object v8

    .line 82
    const/4 v9, -0x1

    if-eqz v8, :cond_a8

    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    instance-of v10, v10, Landroid/view/ViewGroup;

    if-eqz v10, :cond_a8

    .line 83
    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    check-cast v8, Landroid/view/ViewGroup;

    .line 84
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    instance-of v10, v10, Landroid/view/ViewGroup;

    if-eqz v10, :cond_a8

    .line 85
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v10

    check-cast v10, Landroid/view/ViewGroup;

    .line 86
    invoke-virtual {v10, v8}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v8

    .line 87
    if-gez v8, :cond_aa

    .line 88
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    goto :goto_aa

    .line 93
    :cond_a8
    move-object v10, v2

    const/4 v8, -0x1

    :cond_aa
    :goto_aa
    if-nez v10, :cond_cb

    .line 94
    invoke-static {v0}, Lcom/novagrab/ui/PartRow;->findDanmakuSection(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 95
    if-eqz v0, :cond_cb

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v11

    instance-of v11, v11, Landroid/view/ViewGroup;

    if-eqz v11, :cond_cb

    .line 96
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Landroid/view/ViewGroup;

    .line 97
    invoke-virtual {v10, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v8

    .line 98
    if-gez v8, :cond_cb

    .line 99
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    .line 104
    :cond_cb
    const/4 v11, 0x2

    if-nez v10, :cond_10b

    .line 105
    const v0, 0x1020002

    invoke-virtual {v1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 106
    if-eqz v0, :cond_e5

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    if-nez v12, :cond_e0

    goto :goto_e5

    .line 107
    :cond_e0
    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_e6

    :cond_e5
    :goto_e5
    move-object v0, v2

    .line 108
    :goto_e6
    instance-of v12, v0, Landroid/view/ViewGroup;

    if-eqz v12, :cond_10b

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v12

    if-lez v12, :cond_10b

    .line 109
    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 110
    instance-of v12, v0, Landroid/view/ViewGroup;

    if-eqz v12, :cond_10b

    .line 111
    move-object v10, v0

    check-cast v10, Landroid/view/ViewGroup;

    .line 112
    nop

    .line 113
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-le v0, v11, :cond_106

    const/4 v8, 0x2

    goto :goto_10b

    :cond_106
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    move v8, v0

    .line 117
    :cond_10b
    :goto_10b
    if-nez v10, :cond_113

    .line 118
    const-string v0, "\u9009\u96c6: \u9875\u9762\u4e0a\u627e\u4e0d\u5230\u63d2\u5165\u4f4d\u7f6e"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 119
    return-void

    .line 122
    :cond_113
    const-string v0, "kacha-parts"

    invoke-virtual {v10, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v12

    .line 123
    :goto_119
    if-eqz v12, :cond_123

    .line 124
    invoke-virtual {v10, v12}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 125
    invoke-virtual {v10, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v12

    goto :goto_119

    .line 128
    :cond_123
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v12

    iget v12, v12, Landroid/util/DisplayMetrics;->density:F

    .line 129
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 130
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 131
    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 132
    const/4 v14, 0x6

    invoke-static {v12, v14}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v0

    .line 133
    invoke-virtual {v13, v5, v0, v5, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 135
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 136
    invoke-static {v3, v4, v6}, Lcom/novagrab/ui/PartRow;->headline(Ljava/util/List;II)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    const/high16 v15, 0x41400000    # 12.0f

    invoke-virtual {v0, v11, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 138
    const v2, -0x565c3c

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 139
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    sput-object v0, Lcom/novagrab/ui/PartRow;->HEAD:Landroid/widget/TextView;

    .line 142
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-virtual {v0, v5}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 144
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 145
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 146
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v5, v14, v14}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v5, v9, v14}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    const/4 v0, 0x0

    :goto_17e
    if-ge v0, v6, :cond_241

    .line 154
    add-int/lit8 v5, v0, 0x1

    .line 155
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "P"

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 156
    nop

    .line 158
    :try_start_196
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v14, "part"

    invoke-static {v0, v14}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1a0
    .catchall {:try_start_196 .. :try_end_1a0} :catchall_1a1

    .line 160
    goto :goto_1a3

    .line 159
    :catchall_1a1
    move-exception v0

    const/4 v0, 0x0

    .line 161
    :goto_1a3
    instance-of v14, v0, Ljava/lang/String;

    if-eqz v14, :cond_1d0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    if-lez v14, :cond_1d0

    .line 162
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

    .line 164
    :cond_1d0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 165
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    invoke-virtual {v0, v11, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 167
    const/16 v9, 0xd

    invoke-static {v12, v9}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v14

    const/4 v11, 0x7

    invoke-static {v12, v11}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v15

    invoke-static {v12, v9}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v9

    invoke-static {v12, v11}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v11

    invoke-virtual {v0, v14, v15, v9, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 168
    if-ne v5, v4, :cond_1f5

    const/4 v9, 0x1

    goto :goto_1f6

    :cond_1f5
    const/4 v9, 0x0

    .line 169
    :goto_1f6
    if-eqz v9, :cond_1fa

    const/4 v11, -0x1

    goto :goto_1fd

    :cond_1fa
    const v11, -0x90c01

    :goto_1fd
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 170
    if-eqz v9, :cond_206

    const v11, -0x83a301

    goto :goto_209

    :cond_206
    const v11, -0xe9eae2

    .line 171
    :goto_209
    if-eqz v9, :cond_20d

    const/4 v9, 0x0

    goto :goto_211

    :cond_20d
    invoke-static {v12, v7}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v9

    :goto_211
    const/16 v14, 0xc

    invoke-static {v12, v14}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v14

    .line 170
    const v15, -0xd3d6c0

    invoke-static {v11, v9, v15, v14}, Lcom/novagrab/ui/PartRow;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 172
    new-instance v9, Lcom/novagrab/ui/PartRow$1;

    invoke-direct {v9, v1, v5}, Lcom/novagrab/ui/PartRow$1;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v9, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 180
    const/4 v14, 0x6

    invoke-static {v12, v14}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v15

    iput v15, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 181
    invoke-virtual {v2, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    move v0, v5

    const/4 v9, -0x1

    const/4 v11, 0x2

    const/4 v14, -0x2

    const/high16 v15, 0x41400000    # 12.0f

    goto/16 :goto_17e

    .line 184
    :cond_241
    const/4 v11, -0x2

    const/4 v14, 0x6

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 187
    invoke-static {v12, v14}, Lcom/novagrab/ui/PartRow;->dp(FI)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 188
    if-ltz v8, :cond_257

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-le v8, v1, :cond_25b

    .line 189
    :cond_257
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    .line 191
    :cond_25b
    invoke-virtual {v10, v13, v8, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 192
    invoke-virtual {v10}, Landroid/view/ViewGroup;->requestLayout()V

    .line 193
    return-void
.end method

.method private static brief(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 3

    .line 348
    if-nez p0, :cond_5

    .line 349
    const-string p0, "\u672a\u77e5\u9519\u8bef"

    return-object p0

    .line 351
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 352
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 353
    if-eqz p0, :cond_30

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_30

    .line 354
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

    .line 356
    :cond_30
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x28

    if-le p0, v1, :cond_3d

    .line 357
    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 359
    :cond_3d
    return-object v0
.end method

.method private static byId(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .registers 6

    .line 364
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 365
    if-nez p1, :cond_12

    .line 366
    return-object v0

    .line 368
    :cond_12
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_17

    return-object p0

    .line 369
    :catchall_17
    move-exception p0

    .line 370
    return-object v0
.end method

.method private static call(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 398
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 399
    :goto_4
    if-eqz v0, :cond_1d

    .line 401
    const/4 v1, 0x0

    :try_start_7
    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 402
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 403
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catch Ljava/lang/NoSuchMethodException; {:try_start_7 .. :try_end_16} :catch_17

    .line 404
    return-void

    .line 405
    :catch_17
    move-exception v1

    .line 406
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 407
    goto :goto_4

    .line 409
    :cond_1d
    new-instance p0, Ljava/lang/NoSuchMethodException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static cut(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 413
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 414
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_b

    .line 415
    return-object p0

    .line 417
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

    .line 421
    int-to-float p1, p1

    mul-float p0, p0, p1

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

    .line 375
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/novagrab/ui/PartRow;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 376
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static findDanmakuSection(Landroid/view/View;)Landroid/view/View;
    .registers 3

    .line 437
    const-string v0, "\u5f39\u5e55"

    invoke-static {p0, v0}, Lcom/novagrab/ui/PartRow;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    .line 438
    const/4 v0, 0x0

    if-nez p0, :cond_a

    .line 439
    return-object v0

    .line 441
    :cond_a
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 442
    if-nez p0, :cond_13

    .line 443
    return-object v0

    .line 445
    :cond_13
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    .line 446
    if-eqz p0, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_24

    goto :goto_25

    .line 449
    :cond_24
    return-object p0

    .line 447
    :cond_25
    :goto_25
    return-object v0
.end method

.method private static findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchFieldException;
        }
    .end annotation

    .line 385
    nop

    :goto_1
    if-eqz p0, :cond_12

    .line 387
    :try_start_3
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 388
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_b
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_b} :catch_c

    .line 389
    return-object v0

    .line 390
    :catch_c
    move-exception v0

    .line 391
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p0

    .line 392
    goto :goto_1

    .line 394
    :cond_12
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 453
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_14

    .line 454
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    .line 455
    if-eqz v1, :cond_14

    invoke-virtual {p1, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 456
    return-object v0

    .line 459
    :cond_14
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2f

    .line 460
    check-cast p0, Landroid/view/ViewGroup;

    .line 461
    const/4 v0, 0x0

    :goto_1b
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2f

    .line 462
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/novagrab/ui/PartRow;->findText(Landroid/view/View;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 463
    if-eqz v1, :cond_2c

    .line 464
    return-object v1

    .line 461
    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 468
    :cond_2f
    const/4 p0, 0x0

    return-object p0
.end method

.method private static grab(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Object;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 285
    const-string v0, "com.novagrab.net.AndroidHttp"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 286
    const-string v1, "com.novagrab.net.CredStore"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 287
    const-string v2, "com.novagrab.net.Prefs"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 288
    const-string v3, "com.novagrab.core.HttpClient"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 289
    const-string v4, "com.novagrab.core.Creds"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 290
    const-string v5, "com.novagrab.core.Grabber"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    .line 292
    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v7}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v7, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 293
    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Landroid/content/Context;

    aput-object v9, v8, v6

    const-string v9, "get"

    invoke-virtual {v1, v9, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    new-array v10, v7, [Ljava/lang/Object;

    aput-object p0, v10, v6

    const/4 v11, 0x0

    invoke-virtual {v8, v11, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 294
    const-string v10, "creds"

    new-array v12, v6, [Ljava/lang/Class;

    invoke-virtual {v1, v10, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {v1, v8, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 295
    new-array v8, v7, [Ljava/lang/Class;

    const-class v10, Landroid/content/Context;

    aput-object v10, v8, v6

    invoke-virtual {v2, v9, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    new-array v9, v7, [Ljava/lang/Object;

    aput-object p0, v9, v6

    invoke-virtual {v8, v11, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 296
    const-string v8, "buvid"

    new-array v9, v6, [Ljava/lang/Class;

    invoke-virtual {v2, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v8, v6, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 298
    const/4 v2, 0x3

    new-array v8, v2, [Ljava/lang/Class;

    aput-object v3, v8, v6

    aput-object v4, v8, v7

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x2

    aput-object v3, v8, v4

    .line 299
    invoke-virtual {v5, v8}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v6

    aput-object v1, v2, v7

    .line 300
    if-nez p0, :cond_8f

    const-string p0, ""

    :cond_8f
    aput-object p0, v2, v4

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 302
    :try_start_95
    const-string v0, "grab"

    new-array v1, v4, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v1, v6

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v7

    invoke-virtual {v5, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Object;

    aput-object p1, v1, v6

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object p1, v1, v7

    .line 303
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_b1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_95 .. :try_end_b1} :catch_b2

    .line 302
    return-object p0

    .line 304
    :catch_b2
    move-exception p0

    .line 305
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    if-nez p1, :cond_ba

    goto :goto_be

    :cond_ba
    invoke-virtual {p0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    .line 306
    :goto_be
    instance-of p1, p0, Ljava/lang/Exception;

    if-eqz p1, :cond_c5

    .line 307
    check-cast p0, Ljava/lang/Exception;

    throw p0

    .line 309
    :cond_c5
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static hasPageParam(Landroid/app/Activity;)Z
    .registers 3

    .line 316
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "input"

    invoke-static {p0, v1}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 317
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_1f

    .line 318
    check-cast p0, Ljava/lang/String;

    .line 319
    const-string v1, "?p="

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 320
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

    .line 323
    :cond_1f
    goto :goto_21

    .line 322
    :catchall_20
    move-exception p0

    .line 324
    :goto_21
    return v0
.end method

.method private static headline(Ljava/util/List;II)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;II)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 198
    const-string v1, "\u9009\u96c6 \u00b7 \u7b2c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/\u5171 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u96c6"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    const/4 v1, 0x1

    if-lt p1, v1, :cond_52

    if-gt p1, p2, :cond_52

    .line 201
    sub-int/2addr p1, v1

    :try_start_24
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "part"

    invoke-static {p0, p1}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 202
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_50

    move-object p1, p0

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_50

    .line 203
    const-string p1, " \u00b7 "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    check-cast p0, Ljava/lang/String;

    const/16 p2, 0x8

    invoke-static {p0, p2}, Lcom/novagrab/ui/PartRow;->cut(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_50
    .catchall {:try_start_24 .. :try_end_50} :catchall_51

    .line 206
    :cond_50
    goto :goto_52

    .line 205
    :catchall_51
    move-exception p0

    .line 208
    :cond_52
    :goto_52
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .line 425
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 426
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 427
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 428
    int-to-float p0, p3

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 429
    if-lez p1, :cond_15

    .line 430
    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 432
    :cond_15
    return-object v0
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 380
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/novagrab/ui/PartRow;->findField(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 381
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 382
    return-void
.end method

.method private static status(Ljava/lang/String;)V
    .registers 2

    .line 330
    sget-object v0, Lcom/novagrab/ui/PartRow;->HEAD:Landroid/widget/TextView;

    .line 331
    if-nez v0, :cond_5

    .line 332
    return-void

    .line 335
    :cond_5
    :try_start_5
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 337
    goto :goto_a

    .line 336
    :catchall_9
    move-exception p0

    .line 338
    :goto_a
    return-void
.end method

.method private static switchTo(Landroid/app/Activity;I)V
    .registers 6

    .line 214
    sget-boolean v0, Lcom/novagrab/ui/PartRow;->BUSY:Z

    if-eqz v0, :cond_a

    .line 215
    const-string p1, "\u6b63\u5728\u5207\u96c6\uff0c\u7a0d\u7b49\u4e00\u4e0b"

    invoke-static {p0, p1}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 216
    return-void

    .line 220
    :cond_a
    :try_start_a
    invoke-static {p0, p1}, Lcom/novagrab/ui/PartRow;->urlFor(Landroid/app/Activity;I)Ljava/lang/String;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_52

    .line 225
    nop

    .line 226
    const/4 v1, 0x1

    sput-boolean v1, Lcom/novagrab/ui/PartRow;->BUSY:Z

    .line 227
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b63\u5728\u5207\u5230 P"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u2026"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/ui/PartRow;->status(Ljava/lang/String;)V

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 230
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/novagrab/ui/PartRow$2;

    invoke-direct {v2, p0, v0, p1}, Lcom/novagrab/ui/PartRow$2;-><init>(Landroid/app/Activity;Ljava/lang/String;I)V

    const-string p0, "kacha-page"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 264
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 265
    return-void

    .line 221
    :catchall_52
    move-exception v0

    .line 222
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5207\u5230 P"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " \u5931\u8d25\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v0}, Lcom/novagrab/ui/PartRow;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/ui/PartRow;->status(Ljava/lang/String;)V

    .line 223
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5207\u96c6\u5931\u8d25 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v0}, Lcom/novagrab/ui/PartRow;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/novagrab/ui/PartRow;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 224
    return-void
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 342
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 344
    goto :goto_a

    .line 343
    :catchall_9
    move-exception p0

    .line 345
    :goto_a
    return-void
.end method

.method private static urlFor(Landroid/app/Activity;I)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 268
    const-string v0, "result"

    invoke-static {p0, v0}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 269
    const-string v0, "\u8fd8\u6ca1\u6709\u89c6\u9891\u4fe1\u606f"

    if-eqz p0, :cond_51

    .line 272
    const-string v1, "info"

    invoke-static {p0, v1}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 273
    if-eqz p0, :cond_4b

    .line 276
    const-string v0, "bvid"

    invoke-static {p0, v0}, Lcom/novagrab/ui/PartRow;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 277
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_43

    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_43

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.bilibili.com/video/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "?p="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 278
    :cond_43
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "\u6ca1\u6709 BV \u53f7"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 274
    :cond_4b
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 270
    :cond_51
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
