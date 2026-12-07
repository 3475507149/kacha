.class public Lcom/novagrab/ui/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# instance fields
.field private btnParse:Landroid/widget/Button;

.field private btnRetry:Landroid/widget/Button;

.field private input:Landroid/widget/EditText;

.field private lastInput:Ljava/lang/String;

.field private parsing:Z

.field private recentBox:Landroid/widget/LinearLayout;

.field private recentEmpty:Landroid/widget/TextView;

.field private statusBox:Landroid/widget/LinearLayout;

.field private statusDetail:Landroid/widget/TextView;

.field private statusTitle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/MainActivity;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/novagrab/ui/MainActivity;->doParse()V

    return-void
.end method

.method static synthetic access$100(Lcom/novagrab/ui/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/novagrab/ui/MainActivity;->lastInput:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/novagrab/ui/MainActivity;)Landroid/widget/EditText;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/novagrab/ui/MainActivity;->input:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$300(Lcom/novagrab/ui/MainActivity;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/novagrab/ui/MainActivity;->paste()V

    return-void
.end method

.method static synthetic access$400(Lcom/novagrab/ui/MainActivity;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/novagrab/ui/MainActivity;->endParse()V

    return-void
.end method

.method static synthetic access$500(Lcom/novagrab/ui/MainActivity;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/novagrab/ui/MainActivity;->renderRecent()V

    return-void
.end method

.method static synthetic access$600(Lcom/novagrab/ui/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lcom/novagrab/ui/MainActivity;->showStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$700(Lcom/novagrab/ui/MainActivity;Lcom/novagrab/core/RecentStore$Entry;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/novagrab/ui/MainActivity;->searchByTitle(Lcom/novagrab/core/RecentStore$Entry;)V

    return-void
.end method

.method static synthetic access$800(Lcom/novagrab/ui/MainActivity;Lcom/novagrab/core/RecentStore$Entry;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/novagrab/ui/MainActivity;->confirmDelete(Lcom/novagrab/core/RecentStore$Entry;)V

    return-void
.end method

.method static synthetic access$900(Lcom/novagrab/ui/MainActivity;Lcom/novagrab/core/SearchApi$R;Lcom/novagrab/core/RecentStore$Entry;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/MainActivity;->handleSearch(Lcom/novagrab/core/SearchApi$R;Lcom/novagrab/core/RecentStore$Entry;)V

    return-void
.end method

.method private confirmDelete(Lcom/novagrab/core/RecentStore$Entry;)V
    .locals 2

    .line 327
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5220\u9664\u8fd9\u6761\u8bb0\u5f55\uff1f"

    .line 328
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 329
    invoke-virtual {p1}, Lcom/novagrab/core/RecentStore$Entry;->display()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/MainActivity$11;

    invoke-direct {v1, p0, p1}, Lcom/novagrab/ui/MainActivity$11;-><init>(Lcom/novagrab/ui/MainActivity;Lcom/novagrab/core/RecentStore$Entry;)V

    const-string p0, "\u5220\u9664"

    .line 330
    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u53d6\u6d88"

    const/4 v0, 0x0

    .line 337
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 338
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private doParse()V
    .locals 4

    .line 122
    iget-boolean v0, p0, Lcom/novagrab/ui/MainActivity;->parsing:Z

    if-eqz v0, :cond_0

    return-void

    .line 123
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 124
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 125
    sget-object v0, Lcom/novagrab/core/ErrorKind;->EMPTY_INPUT:Lcom/novagrab/core/ErrorKind;

    iget-object v0, v0, Lcom/novagrab/core/ErrorKind;->title:Ljava/lang/String;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->EMPTY_INPUT:Lcom/novagrab/core/ErrorKind;

    iget-object v1, v1, Lcom/novagrab/core/ErrorKind;->hint:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2}, Lcom/novagrab/ui/MainActivity;->showStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    .line 128
    :cond_1
    iput-object v0, p0, Lcom/novagrab/ui/MainActivity;->lastInput:Ljava/lang/String;

    const/4 v1, 0x1

    .line 129
    iput-boolean v1, p0, Lcom/novagrab/ui/MainActivity;->parsing:Z

    .line 130
    iget-object v1, p0, Lcom/novagrab/ui/MainActivity;->btnParse:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 131
    iget-object v1, p0, Lcom/novagrab/ui/MainActivity;->btnParse:Landroid/widget/Button;

    const-string v3, "\u89e3\u6790\u4e2d\u2026"

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "\u6b63\u5728\u89e3\u6790"

    const-string v3, "\u6b63\u5728\u8bc6\u522b\u94fe\u63a5\u5e76\u8bf7\u6c42\u63a5\u53e3\uff0c\u8bf7\u7a0d\u5019\u2026"

    .line 132
    invoke-direct {p0, v1, v3, v2}, Lcom/novagrab/ui/MainActivity;->showStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 134
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/MainActivity$5;

    invoke-direct {v2, p0, v0}, Lcom/novagrab/ui/MainActivity$5;-><init>(Lcom/novagrab/ui/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private endParse()V
    .locals 2

    const/4 v0, 0x0

    .line 176
    iput-boolean v0, p0, Lcom/novagrab/ui/MainActivity;->parsing:Z

    .line 177
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->btnParse:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 178
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->btnParse:Landroid/widget/Button;

    const/high16 v1, 0x7f050000

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    # 解析一结束就把「正在解析」那张卡收起来（出错时后续 showStatus 会再打开）
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->statusBox:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->statusTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_done

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_done
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->statusDetail:Landroid/widget/TextView;

    if-eqz v0, :cond_ret

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_ret
    return-void
.end method

.method private addClear()V
    .locals 11

    :try_start_ui
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->input:Landroid/widget/EditText;

    if-nez v0, :cond_a

    return-void

    :cond_a
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_b

    return-void

    :cond_b
    check-cast v1, Landroid/view/ViewGroup;

    # 密度换算：v6=34dp  v7=15dp(输入框原内边距)  v9=7dp(外边距)
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x42080000

    mul-float/2addr v3, v2

    const/high16 v4, 0x3f000000

    add-float/2addr v3, v4

    float-to-int v6, v3

    const/high16 v3, 0x41700000

    mul-float/2addr v3, v2

    add-float/2addr v3, v4

    float-to-int v7, v3

    const/high16 v3, 0x40e00000

    mul-float/2addr v3, v2

    add-float/2addr v3, v4

    float-to-int v9, v3

    add-int v8, v7, v6

    # 右边留出 ✕ 的地盘，正文不会钻到它下面
    invoke-virtual {v0, v7, v7, v8, v7}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v10, -0x2

    invoke-direct {v2, v5, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # ✕ 本体
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u2715"

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41800000

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const v2, -0x565c3c

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v2, 0x11

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v2, 0x0

    invoke-virtual {v5, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const v10, 0x800035

    invoke-direct {v2, v6, v6, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iput v9, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v9, v2, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {v4, v5, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/novagrab/ui/ClearInput;

    invoke-direct {v2, v0, v5}, Lcom/novagrab/ui/ClearInput;-><init>(Landroid/widget/EditText;Landroid/view/View;)V

    invoke-virtual {v5, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    const/16 v10, 0x8

    invoke-virtual {v5, v10}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :try_end_ui
    goto :ui_done

    :catch_ui
    move-exception v0

    :ui_done
    return-void

    .catchall {:try_start_ui .. :try_end_ui} :catch_ui

.end method

.method private handleIntent(Landroid/content/Intent;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "android.intent.action.SEND"

    .line 83
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "android.intent.extra.TEXT"

    .line 84
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string v0, "android.intent.action.VIEW"

    .line 85
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 86
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_3

    .line 88
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 89
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 90
    invoke-direct {p0}, Lcom/novagrab/ui/MainActivity;->doParse()V

    :cond_3
    return-void
.end method

.method private handleSearch(Lcom/novagrab/core/SearchApi$R;Lcom/novagrab/core/RecentStore$Entry;)V
    .locals 5

    .line 253
    iget-object v0, p1, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    sget-object v1, Lcom/novagrab/core/SearchApi$State;->OK:Lcom/novagrab/core/SearchApi$State;

    const/4 v2, 0x1

    const-string v3, "\u6ca1\u6709\u5339\u914d"

    if-eq v0, v1, :cond_2

    .line 254
    iget-object p2, p1, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    sget-object v0, Lcom/novagrab/core/SearchApi$State;->EMPTY:Lcom/novagrab/core/SearchApi$State;

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v3, "\u641c\u7d22\u6ca1\u6210\u529f"

    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 255
    invoke-virtual {p1}, Lcom/novagrab/core/SearchApi$R;->text()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p1, Lcom/novagrab/core/SearchApi$R;->note:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, ""

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n\uff08"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/novagrab/core/SearchApi$R;->note:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\uff09"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 254
    invoke-direct {p0, v3, p1, v2}, Lcom/novagrab/ui/MainActivity;->showStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    .line 258
    :cond_2
    iget-object p1, p1, Lcom/novagrab/core/SearchApi$R;->items:Ljava/util/List;

    iget-object v0, p2, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    .line 259
    invoke-static {p1, v0}, Lcom/novagrab/core/TitleMatch;->rank(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 260
    invoke-static {p1}, Lcom/novagrab/core/TitleMatch;->unique(Ljava/util/List;)Lcom/novagrab/core/TitleMatch$Scored;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 262
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "\u300c"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    iget-object v1, v1, Lcom/novagrab/core/SearchApi$Item;->title:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u300d\nUP\u4e3b "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    iget-object v1, v1, Lcom/novagrab/core/SearchApi$Item;->author:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    .line 263
    invoke-virtual {v2}, Lcom/novagrab/core/SearchApi$Item;->durationText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    invoke-virtual {v1}, Lcom/novagrab/core/SearchApi$Item;->playText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\u76f8\u4f3c\u5ea6 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, v0, Lcom/novagrab/core/TitleMatch$Scored;->score:D

    const-wide/high16 v3, 0x4059000000000000L    # 100.0

    mul-double/2addr v1, v3

    .line 264
    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "%\uff0c\u6b63\u5728\u89e3\u6790\u2026"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "\u5df2\u627e\u5230\u8fd9\u4e2a\u89c6\u9891"

    .line 262
    invoke-direct {p0, v2, p1, v1}, Lcom/novagrab/ui/MainActivity;->showStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 265
    invoke-static {p0}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object p1

    iget-object p2, p2, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/novagrab/net/Prefs;->removeRecentByTitle(Ljava/lang/String;)V

    .line 266
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity;->input:Landroid/widget/EditText;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "https://www.bilibili.com/video/"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    iget-object v0, v0, Lcom/novagrab/core/SearchApi$Item;->bvid:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 267
    invoke-direct {p0}, Lcom/novagrab/ui/MainActivity;->doParse()V

    return-void

    .line 270
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p1, "B\u7ad9 \u641c\u7d22\u8fd4\u56de\u7684\u7ed3\u679c\u91cc\u6ca1\u6709\u53ef\u7528\u7684\u89c6\u9891\u3002"

    .line 271
    invoke-direct {p0, v3, p1, v2}, Lcom/novagrab/ui/MainActivity;->showStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    .line 274
    :cond_4
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/MainActivity;->showCandidates(Ljava/util/List;Lcom/novagrab/core/RecentStore$Entry;)V

    return-void
.end method

.method private paste()V
    .locals 3

    const-string v0, "clipboard"

    .line 95
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const-string v1, "\u526a\u8d34\u677f\u662f\u7a7a\u7684"

    if-eqz v0, :cond_5

    .line 96
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    .line 100
    :cond_0
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 101
    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 105
    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 106
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 110
    :cond_2
    iget-object v1, p0, Lcom/novagrab/ui/MainActivity;->input:Landroid/widget/EditText;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object p0, p0, Lcom/novagrab/ui/MainActivity;->input:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/EditText;->setSelection(I)V

    return-void

    :cond_3
    :goto_0
    const-string v0, "\u526a\u8d34\u677f\u91cc\u6ca1\u6709\u6587\u672c"

    .line 107
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 102
    :cond_4
    :goto_1
    invoke-static {p0, v1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 97
    :cond_5
    :goto_2
    invoke-static {p0, v1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private renderRecent()V
    .locals 11

    .line 182
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->recentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 183
    invoke-static {p0}, Lcom/novagrab/net/Prefs;->get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;

    move-result-object v0

    invoke-virtual {v0}, Lcom/novagrab/net/Prefs;->recentList()Ljava/util/List;

    move-result-object v0

    .line 185
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/novagrab/core/RecentStore$Entry;

    .line 186
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 187
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41400000    # 12.0f

    .line 188
    invoke-static {p0, v6}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {p0, v8}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v6}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v8}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v7, v9, v10, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v7, 0x7f010003

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x7f010008

    .line 189
    invoke-static {p0, v9, v7, v6, v8}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 190
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x40c00000    # 6.0f

    .line 192
    invoke-static {p0, v7}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 193
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 195
    invoke-virtual {v3}, Lcom/novagrab/core/RecentStore$Entry;->display()Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41500000    # 13.0f

    const v8, 0x7f01000a

    invoke-static {p0, v6, v7, v8}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    .line 196
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 197
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 198
    invoke-virtual {v3}, Lcom/novagrab/core/RecentStore$Entry;->openable()Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, "\u70b9\u5f00\u5728\u5e94\u7528\u5185\u91cd\u65b0\u89e3\u6790"

    goto :goto_0

    :cond_1
    const-string v5, "\u70b9\u4e00\u4e0b\u7528\u6807\u9898\u53bb B\u7ad9 \u641c\u7d22\uff1b\u957f\u6309\u5220\u9664\u8fd9\u6761\u8bb0\u5f55"

    .line 201
    :goto_0
    invoke-virtual {v3}, Lcom/novagrab/core/RecentStore$Entry;->openable()Z

    move-result v7

    if-eqz v7, :cond_2

    const v7, 0x7f010004

    goto :goto_1

    :cond_2
    const v7, 0x7f01000c

    :goto_1
    const/high16 v8, 0x41300000    # 11.0f

    .line 198
    invoke-static {p0, v5, v8, v7}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v7, 0x40000000    # 2.0f

    .line 202
    invoke-static {p0, v7}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v5, v1, v7, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 203
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 205
    invoke-virtual {v3}, Lcom/novagrab/core/RecentStore$Entry;->openable()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 206
    new-instance v5, Lcom/novagrab/ui/MainActivity$6;

    invoke-direct {v5, p0, v3}, Lcom/novagrab/ui/MainActivity$6;-><init>(Lcom/novagrab/ui/MainActivity;Lcom/novagrab/core/RecentStore$Entry;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_2

    .line 214
    :cond_3
    new-instance v5, Lcom/novagrab/ui/MainActivity$7;

    invoke-direct {v5, p0, v3}, Lcom/novagrab/ui/MainActivity$7;-><init>(Lcom/novagrab/ui/MainActivity;Lcom/novagrab/core/RecentStore$Entry;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    :goto_2
    new-instance v5, Lcom/novagrab/ui/MainActivity$8;

    invoke-direct {v5, p0, v3}, Lcom/novagrab/ui/MainActivity$8;-><init>(Lcom/novagrab/ui/MainActivity;Lcom/novagrab/core/RecentStore$Entry;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 224
    iget-object v3, p0, Lcom/novagrab/ui/MainActivity;->recentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x5

    if-lt v2, v3, :cond_0

    .line 227
    :cond_4
    iget-object p0, p0, Lcom/novagrab/ui/MainActivity;->recentEmpty:Landroid/widget/TextView;

    if-nez v2, :cond_5

    goto :goto_3

    :cond_5
    const/16 v1, 0x8

    :goto_3
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private searchByTitle(Lcom/novagrab/core/RecentStore$Entry;)V
    .locals 4

    .line 232
    iget-object v0, p1, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/TitleQuery;->searchable(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "\u8fd9\u6761\u6807\u9898\u592a\u77ed\uff0c\u641c\u4e0d\u51fa\u7ed3\u679c"

    .line 233
    invoke-static {p0, p1}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 236
    :cond_0
    iget-object v0, p1, Lcom/novagrab/core/RecentStore$Entry;->title:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/TitleQuery;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 237
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u641c\u7d22\u8bcd\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\u62ff\u5230\u5019\u9009\u540e\u4f1a\u5728\u8fd9\u91cc\u5217\u51fa\uff0c\u6216\u8005\u5728\u5e94\u7528\u5185\u76f4\u63a5\u89e3\u6790\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "\u6b63\u5728\u7528\u6807\u9898\u641c\u7d22"

    invoke-direct {p0, v3, v1, v2}, Lcom/novagrab/ui/MainActivity;->showStatus(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 238
    invoke-static {p0}, Lcom/novagrab/GrabApp;->get(Landroid/content/Context;)Lcom/novagrab/GrabApp;

    move-result-object v1

    new-instance v2, Lcom/novagrab/ui/MainActivity$9;

    invoke-direct {v2, p0, v0, p1}, Lcom/novagrab/ui/MainActivity$9;-><init>(Lcom/novagrab/ui/MainActivity;Ljava/lang/String;Lcom/novagrab/core/RecentStore$Entry;)V

    invoke-virtual {v1, v2}, Lcom/novagrab/GrabApp;->bg(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showCandidates(Ljava/util/List;Lcom/novagrab/core/RecentStore$Entry;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/novagrab/core/TitleMatch$Scored;",
            ">;",
            "Lcom/novagrab/core/RecentStore$Entry;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x5

    .line 280
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 281
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 282
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 283
    invoke-static {v0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 284
    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 285
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u627e\u5230 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 286
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u4e2a\u5019\u9009\uff0c\u9009\u4e00\u4e2a"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 287
    invoke-virtual {v5, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    const-string v6, "\u53d6\u6d88"

    const/4 v7, 0x0

    .line 288
    invoke-virtual {v5, v6, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    .line 289
    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v5

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v1, :cond_2

    move-object/from16 v7, p1

    .line 291
    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/novagrab/core/TitleMatch$Scored;

    .line 292
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 293
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v10, 0x41200000    # 10.0f

    .line 294
    invoke-static {v0, v10}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v10}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v0, v4}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v9, v11, v12, v10, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v10, 0x41400000    # 12.0f

    const/high16 v11, 0x3f800000    # 1.0f

    const v12, 0x7f010008

    const v13, 0x7f010003

    .line 295
    invoke-static {v0, v12, v13, v10, v11}, Lcom/novagrab/ui/Ui;->rounded(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 296
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x40c00000    # 6.0f

    .line 298
    invoke-static {v0, v11}, Lcom/novagrab/ui/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 299
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 300
    iget-object v10, v8, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    iget-object v10, v10, Lcom/novagrab/core/SearchApi$Item;->title:Ljava/lang/String;

    const/high16 v11, 0x41500000    # 13.0f

    const v12, 0x7f01000a

    invoke-static {v0, v10, v11, v12}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v10

    .line 301
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 302
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 303
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 304
    iget-object v12, v8, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    iget-object v12, v12, Lcom/novagrab/core/SearchApi$Item;->author:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    iget-object v12, v8, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    invoke-virtual {v12}, Lcom/novagrab/core/SearchApi$Item;->durationText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    const-string v13, " \u00b7 "

    if-nez v12, :cond_0

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v8, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    invoke-virtual {v12}, Lcom/novagrab/core/SearchApi$Item;->durationText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    :cond_0
    iget-object v12, v8, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    invoke-virtual {v12}, Lcom/novagrab/core/SearchApi$Item;->playText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_1

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v8, Lcom/novagrab/core/TitleMatch$Scored;->item:Lcom/novagrab/core/SearchApi$Item;

    invoke-virtual {v12}, Lcom/novagrab/core/SearchApi$Item;->playText()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    const-string v12, " \u00b7 \u76f8\u4f3c\u5ea6 "

    .line 307
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v12, v8, Lcom/novagrab/core/TitleMatch$Scored;->score:D

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    mul-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v12, "%"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/high16 v12, 0x41300000    # 11.0f

    const v13, 0x7f01000c

    invoke-static {v0, v11, v12, v13}, Lcom/novagrab/ui/Ui;->text(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v11

    .line 309
    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 310
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 311
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 312
    new-instance v10, Lcom/novagrab/ui/MainActivity$10;

    move-object/from16 v11, p2

    invoke-direct {v10, v0, v5, v11, v8}, Lcom/novagrab/ui/MainActivity$10;-><init>(Lcom/novagrab/ui/MainActivity;Landroid/app/AlertDialog;Lcom/novagrab/core/RecentStore$Entry;Lcom/novagrab/core/TitleMatch$Scored;)V

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 321
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 323
    :cond_2
    invoke-virtual {v5}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private showStatus(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

    .line 115
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->statusBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 116
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity;->statusTitle:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity;->statusDetail:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    iget-object p0, p0, Lcom/novagrab/ui/MainActivity;->btnRetry:Landroid/widget/Button;

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {p0, v1}, Landroid/widget/Button;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 36
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string v0, "-- Main.onCreate"

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    const p1, 0x7f040003

    .line 37
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->setContentView(I)V

    const-string v0, "-- content inflated"

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    const p1, 0x7f03002d

    .line 38
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/novagrab/ui/MainActivity;->input:Landroid/widget/EditText;

    const p1, 0x7f030044

    .line 39
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/novagrab/ui/MainActivity;->statusBox:Landroid/widget/LinearLayout;

    const p1, 0x7f030046

    .line 40
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/MainActivity;->statusTitle:Landroid/widget/TextView;

    const p1, 0x7f030045

    .line 41
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/MainActivity;->statusDetail:Landroid/widget/TextView;

    const p1, 0x7f03003e

    .line 42
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/novagrab/ui/MainActivity;->recentBox:Landroid/widget/LinearLayout;

    const p1, 0x7f03003f

    .line 43
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/MainActivity;->recentEmpty:Landroid/widget/TextView;

    const p1, 0x7f030019

    .line 44
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/MainActivity;->btnParse:Landroid/widget/Button;

    const p1, 0x7f03001d

    .line 45
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/MainActivity;->btnRetry:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/novagrab/ui/MainActivity;->addClear()V

    const p1, 0x7f030006

    .line 47
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const-string v0, "B\u7ad9\uff1a\u80fd\u62ff\u5230\u6807\u9898\u3001\u4f5c\u8005\u3001\u7b80\u4ecb\u3001\u5c01\u9762\u3001\u7edf\u8ba1\u3001\u771f\u5b9e\u6e05\u6670\u5ea6\u6863\u4f4d\u3001\u5f39\u5e55\uff08\u542b\u5bfc\u51fa\uff09\u3002\u767b\u5f55\u6001\u53ef\u9009\u586b SESSDATA\uff0c\u7528\u6765\u89e3\u9501 1080P \u4ee5\u4e0a\uff1b\u4e0d\u586b\u5c31\u662f\u8bbf\u5ba2\u6863\u4f4d\u3002\n\n1080P \u4ee5\u4e0a\u4e0e\u4f1a\u5458\u5185\u5bb9\u4e0d\u505a\u7ed5\u8fc7\uff1bB\u7ad9\u7684 playurl \u4e0e\u5f39\u5e55\u63a5\u53e3\u4e0d\u662f\u9762\u5411\u7b2c\u4e09\u65b9\u5f00\u653e\u7684\u63a5\u53e3\uff0c\u63a5\u53e3\u4e00\u53d8\u5c31\u4f1a\u89e3\u6790\u5931\u8d25\uff0c\u5c4a\u65f6\u754c\u9762\u4f1a\u8bf4\u660e\u662f\u63a5\u53e3\u53d8\u52a8\u800c\u4e0d\u662f\u89c6\u9891\u4e0d\u5b58\u5728\u3002\n\n\u5206\u8fa8\u7387\uff0f\u5e27\u7387\uff0f\u7801\u7387\uff1a\u53ef\u9009\u7684\u662f\u5e73\u53f0\u7ed9\u51fa\u7684\u6863\u4f4d\u4e0e\u7f16\u7801\uff0c\u5e27\u7387\u7801\u7387\u7531\u6863\u4f4d\u51b3\u5b9a\uff0c\u754c\u9762\u53ea\u663e\u793a\u6bcf\u4e00\u6863\u7684\u771f\u5b9e\u53c2\u6570\uff0c\u4e0d\u505a\u4e09\u4e2a\u81ea\u7531\u6ed1\u6746\u3002\n\n\u53ea\u7528\u4e8e\u4e2a\u4eba\u4fdd\u5b58\u4f60\u6709\u6743\u89c2\u770b\u7684\u5185\u5bb9\uff0c\u4e0d\u63d0\u4f9b\u6574\u7ad9\u6279\u91cf\u6293\u53d6\u3002"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "-- views ok"

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    .line 54
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity;->btnParse:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/MainActivity$1;-><init>(Lcom/novagrab/ui/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    iget-object p1, p0, Lcom/novagrab/ui/MainActivity;->btnRetry:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/MainActivity$2;-><init>(Lcom/novagrab/ui/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f03001a

    .line 62
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/MainActivity$3;-><init>(Lcom/novagrab/ui/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f03001f

    .line 65
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/MainActivity$4;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/MainActivity$4;-><init>(Lcom/novagrab/ui/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f030059

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/OpenFeedback;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/OpenFeedback;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v0, "-- feedback wired"

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    .line 71
    invoke-virtual {p0}, Lcom/novagrab/ui/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "-- before handleIntent"

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/novagrab/ui/MainActivity;->handleIntent(Landroid/content/Intent;)V

    const-string v0, "-- before renderRecent"

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    .line 72
    invoke-direct {p0}, Lcom/novagrab/ui/MainActivity;->renderRecent()V

    const-string v0, "-- onCreate done"

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/novagrab/update/Updater;->check(Landroid/app/Activity;)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 76
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 77
    invoke-direct {p0, p1}, Lcom/novagrab/ui/MainActivity;->handleIntent(Landroid/content/Intent;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/novagrab/update/Updater;->onResume(Landroid/app/Activity;)V

    return-void
.end method
