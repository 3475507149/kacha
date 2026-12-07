.class public final Lcom/kacha/dest/Hook;
.super Ljava/lang/Object;
.source "Hook.java"


# static fields
.field private static final CARD:I = -0xe9eae2

.field private static final DIM:I = -0x565c3c

.field private static final OUTLINE:I = -0xd3d6c0

.field private static final TAG:Ljava/lang/String; = "kacha-dest"

.field private static final TEXT:I = -0x90c01


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 1

    .line 32
    :try_start_0
    invoke-static {p0}, Lcom/kacha/dest/Hook;->attach0(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 34
    goto :goto_5

    .line 33
    :catchall_4
    move-exception p0

    .line 35
    :goto_5
    return-void
.end method

.method private static attach0(Landroid/app/Activity;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    const-string v0, "savePath"

    invoke-static {p0, v0}, Lcom/kacha/dest/Hook;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 39
    instance-of v1, v0, Landroid/view/View;

    if-nez v1, :cond_b

    .line 40
    return-void

    .line 42
    :cond_b
    check-cast v0, Landroid/view/View;

    .line 43
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/ViewGroup;

    if-nez v1, :cond_16

    .line 44
    return-void

    .line 46
    :cond_16
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 48
    const-string v2, "kacha-dest"

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    .line 49
    :goto_22
    if-eqz v3, :cond_2c

    .line 50
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 51
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v3

    goto :goto_22

    .line 54
    :cond_2c
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-eqz v3, :cond_33

    .line 55
    return-void

    .line 58
    :cond_33
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    .line 59
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 61
    const/4 v2, 0x0

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 62
    const/4 v5, 0x6

    invoke-static {v3, v5}, Lcom/kacha/dest/Hook;->dp(FI)I

    move-result v5

    const/4 v6, 0x4

    invoke-static {v3, v6}, Lcom/kacha/dest/Hook;->dp(FI)I

    move-result v6

    invoke-virtual {v4, v2, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 64
    invoke-static {p0}, Lcom/kacha/dest/Saver;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 65
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_63

    const-string v5, "\u6539\u6587\u4ef6\u5939"

    goto :goto_76

    :cond_63
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u6539\u6587\u4ef6\u5939\uff1a "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_76
    new-instance v6, Lcom/kacha/dest/Hook$1;

    invoke-direct {v6, p0}, Lcom/kacha/dest/Hook$1;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v3, v5, v6}, Lcom/kacha/dest/Hook;->chip(Landroid/app/Activity;FLjava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_96

    .line 73
    new-instance v2, Lcom/kacha/dest/Hook$2;

    invoke-direct {v2, p0}, Lcom/kacha/dest/Hook$2;-><init>(Landroid/app/Activity;)V

    const-string v5, "\u6062\u590d Download/Kacha"

    invoke-static {p0, v3, v5, v2}, Lcom/kacha/dest/Hook;->chip(Landroid/app/Activity;FLjava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v4, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    :cond_96
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    .line 83
    if-ltz p0, :cond_a4

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-le p0, v0, :cond_a8

    .line 84
    :cond_a4
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    .line 86
    :cond_a8
    invoke-virtual {v1, v4, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 87
    invoke-virtual {v1}, Landroid/view/ViewGroup;->requestLayout()V

    .line 88
    return-void
.end method

.method private static chip(Landroid/app/Activity;FLjava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .registers 8

    .line 92
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 93
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    const/4 p0, 0x2

    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 95
    const p0, -0x90c01

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 96
    const/16 p0, 0xc

    invoke-static {p1, p0}, Lcom/kacha/dest/Hook;->dp(FI)I

    move-result p2

    const/4 v1, 0x6

    invoke-static {p1, v1}, Lcom/kacha/dest/Hook;->dp(FI)I

    move-result v2

    invoke-static {p1, p0}, Lcom/kacha/dest/Hook;->dp(FI)I

    move-result p0

    invoke-static {p1, v1}, Lcom/kacha/dest/Hook;->dp(FI)I

    move-result v3

    invoke-virtual {v0, p2, v2, p0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 97
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 98
    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 99
    const p2, -0xe9eae2

    invoke-virtual {p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 100
    const/16 p2, 0xa

    invoke-static {p1, p2}, Lcom/kacha/dest/Hook;->dp(FI)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 101
    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/kacha/dest/Hook;->dp(FI)I

    move-result p2

    const v2, -0xd3d6c0

    invoke-virtual {p0, p2, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 102
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 103
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p0, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 106
    invoke-static {p1, v1}, Lcom/kacha/dest/Hook;->dp(FI)I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 107
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    return-object v0
.end method

.method private static dp(FI)I
    .registers 2

    .line 112
    int-to-float p1, p1

    mul-float/2addr p0, p1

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

    .line 116
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 117
    :goto_4
    if-eqz v0, :cond_19

    .line 119
    :try_start_6
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 120
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 121
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_12
    .catch Ljava/lang/NoSuchFieldException; {:try_start_6 .. :try_end_12} :catch_13

    return-object p0

    .line 122
    :catch_13
    move-exception v1

    .line 123
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    .line 124
    goto :goto_4

    .line 126
    :cond_19
    new-instance p0, Ljava/lang/NoSuchFieldException;

    invoke-direct {p0, p1}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
