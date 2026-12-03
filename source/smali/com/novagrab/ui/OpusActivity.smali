.class public Lcom/novagrab/ui/OpusActivity;
.super Landroid/app/Activity;
.source "OpusActivity.java"


# instance fields
.field private box:Landroid/widget/LinearLayout;

.field private detail:Lcom/novagrab/core/OpusDetail;

.field private oid:Ljava/lang/String;

.field private scroll:Landroid/widget/ScrollView;

.field private seedCover:Ljava/lang/String;

.field private seedJump:Ljava/lang/String;

.field private seedLike:J

.field private seedPubdate:J

.field private seedTitle:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, ""

    .line 38
    iput-object v0, p0, Lcom/novagrab/ui/OpusActivity;->oid:Ljava/lang/String;

    .line 39
    iput-object v0, p0, Lcom/novagrab/ui/OpusActivity;->seedTitle:Ljava/lang/String;

    iput-object v0, p0, Lcom/novagrab/ui/OpusActivity;->seedCover:Ljava/lang/String;

    iput-object v0, p0, Lcom/novagrab/ui/OpusActivity;->seedJump:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 40
    iput-wide v0, p0, Lcom/novagrab/ui/OpusActivity;->seedPubdate:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/novagrab/ui/OpusActivity;->seedLike:J

    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/OpusActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/novagrab/ui/OpusActivity;->copyBody()V

    return-void
.end method

.method static synthetic access$100(Lcom/novagrab/ui/OpusActivity;)Ljava/lang/String;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/novagrab/ui/OpusActivity;->oid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Lcom/novagrab/ui/OpusActivity;Lcom/novagrab/core/OpusDetail;)Lcom/novagrab/core/OpusDetail;
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    return-object p1
.end method

.method static synthetic access$300(Lcom/novagrab/ui/OpusActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/novagrab/ui/OpusActivity;->render()V

    return-void
.end method

.method static synthetic access$400(Lcom/novagrab/ui/OpusActivity;Ljava/lang/String;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/novagrab/ui/OpusActivity;->showBig(Ljava/lang/String;)V

    return-void
.end method

.method private appendNote(Ljava/lang/String;)V
    .locals 2

    .line 171
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 172
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41300000    # 11.0f

    .line 173
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 174
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 175
    invoke-virtual {p0}, Lcom/novagrab/ui/OpusActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f01000c

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41200000    # 10.0f

    .line 176
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 177
    iget-object p0, p0, Lcom/novagrab/ui/OpusActivity;->box:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private copyBody()V
    .locals 3

    .line 192
    iget-object v0, p0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/novagrab/core/OpusDetail;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v0, v0, Lcom/novagrab/core/OpusDetail;->text:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/OpusActivity;->seedTitle:Ljava/lang/String;

    :goto_0
    if-eqz v0, :cond_3

    .line 193
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "clipboard"

    .line 194
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/OpusActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    if-nez v1, :cond_2

    const-string v0, "\u8fd9\u53f0\u8bbe\u5907\u6ca1\u6709\u53ef\u7528\u7684\u526a\u8d34\u677f"

    .line 195
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_2
    const-string v2, "\u5494\u5693"

    .line 196
    invoke-static {v2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string v0, "\u6b63\u6587\u5df2\u590d\u5236"

    .line 197
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_3
    :goto_1
    const-string v0, "\u8fd9\u6761\u52a8\u6001\u6ca1\u6709\u6b63\u6587\u53ef\u590d\u5236"

    .line 193
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private load()V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/novagrab/ui/OpusActivity;->oid:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/OpusActivity$3;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/OpusActivity$3;-><init>(Lcom/novagrab/ui/OpusActivity;)V

    invoke-virtual {v0, v1}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    :goto_0
    const-string v0, "\u8be6\u60c5\u63a5\u53e3\u672a\u67e5\uff1a\u8fd9\u6761\u52a8\u6001\u6ca1\u7ed9 opus id\uff0c\u4e0a\u9762\u7684\u5185\u5bb9\u5168\u90e8\u6765\u81ea\u5217\u8868\u6570\u636e\u3002"

    .line 73
    invoke-direct {p0, v0}, Lcom/novagrab/ui/OpusActivity;->appendNote(Ljava/lang/String;)V

    return-void
.end method

.method private render()V
    .locals 17

    move-object/from16 v0, p0

    .line 93
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 96
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 97
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 98
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 99
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 100
    sget-object v4, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const v4, 0x7f010008

    const v5, 0x7f010003

    const/high16 v6, 0x41a00000    # 20.0f

    const/high16 v7, 0x3f800000    # 1.0f

    .line 101
    invoke-static {v0, v4, v5, v6, v7}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 102
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42200000    # 40.0f

    invoke-static {v0, v8}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v8}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v6, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    iget-object v6, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    const-string v8, ""

    if-eqz v6, :cond_0

    iget-object v6, v6, Lcom/novagrab/core/OpusDetail;->authorFace:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_0

    iget-object v6, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v6, v6, Lcom/novagrab/core/OpusDetail;->authorFace:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v6, v8

    .line 104
    :goto_0
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-static {v6}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/high16 v9, 0x42f00000    # 120.0f

    invoke-static {v0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v3, v6, v9}, Lcom/novagrab/ui/ImageLoader;->load(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 105
    :cond_1
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 106
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x41200000    # 10.0f

    .line 107
    invoke-static {v0, v9}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v3, v9, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 109
    iget-object v10, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    if-eqz v10, :cond_2

    iget-object v10, v10, Lcom/novagrab/core/OpusDetail;->author:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_2

    iget-object v10, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v10, v10, Lcom/novagrab/core/OpusDetail;->author:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-string v10, "\u52a8\u6001"

    :goto_1
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x41600000    # 14.0f

    .line 110
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 111
    invoke-virtual/range {p0 .. p0}, Lcom/novagrab/ui/OpusActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v12, 0x7f01000a

    invoke-virtual {v11, v12}, Landroid/content/res/Resources;->getColor(I)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 112
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 113
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    .line 114
    iget-object v14, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    const-wide/16 v15, 0x0

    if-eqz v14, :cond_3

    iget-wide v4, v14, Lcom/novagrab/core/OpusDetail;->pubdate:J

    cmp-long v4, v4, v15

    if-lez v4, :cond_3

    iget-object v4, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-wide v4, v4, Lcom/novagrab/core/OpusDetail;->pubdate:J

    goto :goto_2

    :cond_3
    iget-wide v4, v0, Lcom/novagrab/ui/OpusActivity;->seedPubdate:J

    :goto_2
    cmp-long v14, v4, v15

    if-lez v14, :cond_4

    .line 115
    invoke-static {v4, v5}, Lcom/novagrab/core/Formats;->date(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    :cond_4
    iget-object v4, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lcom/novagrab/core/OpusDetail;->statText()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_5
    iget-wide v4, v0, Lcom/novagrab/ui/OpusActivity;->seedLike:J

    cmp-long v4, v4, v15

    if-ltz v4, :cond_6

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v14, v0, Lcom/novagrab/ui/OpusActivity;->seedLike:J

    invoke-static {v14, v15}, Lcom/novagrab/core/Formats;->count(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u8d5e"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 117
    :cond_6
    :goto_3
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_7

    const-string v4, " \u00b7 "

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    :cond_8
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41300000    # 11.0f

    .line 119
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 120
    invoke-virtual/range {p0 .. p0}, Lcom/novagrab/ui/OpusActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f01000c

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 121
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v2, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    iget-object v3, v0, Lcom/novagrab/ui/OpusActivity;->box:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    if-eqz v1, :cond_9

    iget-object v1, v1, Lcom/novagrab/core/OpusDetail;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v1, v1, Lcom/novagrab/core/OpusDetail;->text:Ljava/lang/String;

    goto :goto_4

    :cond_9
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->seedTitle:Ljava/lang/String;

    .line 128
    :goto_4
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v1, :cond_a

    .line 129
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b

    :cond_a
    const-string v1, "\uff08\u8fd9\u6761\u52a8\u6001\u6ca1\u6709\u6b63\u6587\uff09"

    :cond_b
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41700000    # 15.0f

    .line 130
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v1, 0x40a00000    # 5.0f

    .line 131
    invoke-static {v0, v1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v3, v1, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 132
    invoke-virtual/range {p0 .. p0}, Lcom/novagrab/ui/OpusActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v12}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 133
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 134
    invoke-static {v0, v10}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v2, v1, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 135
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    if-eqz v1, :cond_c

    iget-object v1, v1, Lcom/novagrab/core/OpusDetail;->pics:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c

    .line 139
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v1, v1, Lcom/novagrab/core/OpusDetail;->pics:Ljava/util/List;

    goto :goto_5

    .line 140
    :cond_c
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->seedCover:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    goto :goto_5

    :cond_d
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->seedCover:Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 141
    :goto_5
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 142
    invoke-static {v2}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 143
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 144
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 145
    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const/high16 v4, 0x41400000    # 12.0f

    const v9, 0x7f010008

    const v10, 0x7f010003

    .line 146
    invoke-static {v0, v9, v10, v4, v7}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 147
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 149
    invoke-static {v0, v11}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 150
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v4, Lcom/novagrab/ui/OpusActivity$4;

    invoke-direct {v4, v0, v2}, Lcom/novagrab/ui/OpusActivity$4;-><init>(Lcom/novagrab/ui/OpusActivity;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    iget-object v4, v0, Lcom/novagrab/ui/OpusActivity;->box:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v4, 0x44610000    # 900.0f

    .line 155
    invoke-static {v0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v3, v2, v4}, Lcom/novagrab/ui/ImageLoader;->load(Landroid/widget/ImageView;Ljava/lang/String;I)V

    goto :goto_6

    .line 159
    :cond_e
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    if-nez v1, :cond_f

    const-string v1, "\u6b63\u5728\u8865\u5168\u6b63\u6587\u4e0e\u56fe\u7247\u2026\uff08\u5148\u7528\u5217\u8868\u91cc\u7684\u5185\u5bb9\u663e\u793a\uff09"

    .line 160
    invoke-direct {v0, v1}, Lcom/novagrab/ui/OpusActivity;->appendNote(Ljava/lang/String;)V

    goto :goto_7

    .line 161
    :cond_f
    iget-object v1, v1, Lcom/novagrab/core/OpusDetail;->state:Lcom/novagrab/core/TabState;

    sget-object v2, Lcom/novagrab/core/TabState;->OK:Lcom/novagrab/core/TabState;

    if-eq v1, v2, :cond_10

    .line 162
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8be6\u60c5\u63a5\u53e3\u6ca1\u901a\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v2, v2, Lcom/novagrab/core/OpusDetail;->state:Lcom/novagrab/core/TabState;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "HTTP "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget v4, v4, Lcom/novagrab/core/OpusDetail;->http:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v4, v4, Lcom/novagrab/core/OpusDetail;->note:Ljava/lang/String;

    const-string v5, "dynamic"

    invoke-virtual {v2, v5, v3, v4}, Lcom/novagrab/core/TabState;->text(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\u4e0a\u9762\u7684\u6b63\u6587\u6765\u81ea\u5217\u8868\u6570\u636e\uff0c\u4e0d\u662f\u6211\u7f16\u7684\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/novagrab/ui/OpusActivity;->appendNote(Ljava/lang/String;)V

    goto :goto_7

    .line 164
    :cond_10
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v1, v1, Lcom/novagrab/core/OpusDetail;->note:Ljava/lang/String;

    if-eqz v1, :cond_11

    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v1, v1, Lcom/novagrab/core/OpusDetail;->note:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    .line 165
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v1, v1, Lcom/novagrab/core/OpusDetail;->note:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/novagrab/ui/OpusActivity;->appendNote(Ljava/lang/String;)V

    .line 167
    :cond_11
    :goto_7
    iget-object v1, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    if-eqz v1, :cond_12

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u63a5\u53e3\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget-object v2, v2, Lcom/novagrab/core/OpusDetail;->url:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2192 HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/novagrab/ui/OpusActivity;->detail:Lcom/novagrab/core/OpusDetail;

    iget v2, v2, Lcom/novagrab/core/OpusDetail;->http:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/novagrab/ui/OpusActivity;->appendNote(Ljava/lang/String;)V

    :cond_12
    return-void
.end method

.method private showBig(Ljava/lang/String;)V
    .locals 2

    .line 181
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 182
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 183
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v1, 0x44af0000    # 1400.0f

    .line 184
    invoke-static {p0, v1}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v0, p1, v1}, Lcom/novagrab/ui/ImageLoader;->load(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 185
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 186
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u5173\u95ed"

    const/4 v0, 0x0

    .line 187
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 188
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 44
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f040004

    .line 45
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/OpusActivity;->setContentView(I)V

    const p1, 0x7f030036

    .line 47
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/OpusActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/novagrab/ui/OpusActivity;->box:Landroid/widget/LinearLayout;

    const p1, 0x7f030037

    .line 48
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/OpusActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/novagrab/ui/OpusActivity;->scroll:Landroid/widget/ScrollView;

    const p1, 0x7f030008

    .line 49
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/OpusActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    const v0, 0x7f03000f

    .line 50
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/OpusActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 52
    invoke-virtual {p0}, Lcom/novagrab/ui/OpusActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "oid"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/novagrab/ui/OpusActivity;->oid:Ljava/lang/String;

    .line 53
    invoke-virtual {p0}, Lcom/novagrab/ui/OpusActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "seedTitle"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/novagrab/ui/OpusActivity;->seedTitle:Ljava/lang/String;

    .line 54
    invoke-virtual {p0}, Lcom/novagrab/ui/OpusActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "seedCover"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/novagrab/ui/OpusActivity;->seedCover:Ljava/lang/String;

    .line 55
    invoke-virtual {p0}, Lcom/novagrab/ui/OpusActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "seedJump"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/novagrab/ui/Ui;->or(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/novagrab/ui/OpusActivity;->seedJump:Ljava/lang/String;

    .line 56
    invoke-virtual {p0}, Lcom/novagrab/ui/OpusActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "seedPubdate"

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/novagrab/ui/OpusActivity;->seedPubdate:J

    .line 57
    invoke-virtual {p0}, Lcom/novagrab/ui/OpusActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "seedLike"

    const-wide/16 v3, -0x1

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/novagrab/ui/OpusActivity;->seedLike:J

    .line 59
    new-instance v1, Lcom/novagrab/ui/OpusActivity$1;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/OpusActivity$1;-><init>(Lcom/novagrab/ui/OpusActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    new-instance p1, Lcom/novagrab/ui/OpusActivity$2;

    invoke-direct {p1, p0}, Lcom/novagrab/ui/OpusActivity$2;-><init>(Lcom/novagrab/ui/OpusActivity;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    invoke-direct {p0}, Lcom/novagrab/ui/OpusActivity;->render()V

    .line 67
    invoke-direct {p0}, Lcom/novagrab/ui/OpusActivity;->load()V

    return-void
.end method
