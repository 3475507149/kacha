.class final Lcom/novagrab/update/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# static fields
.field static final CARD:I = -0xe9eae2

.field static final DIM:I = -0x565c3c

.field static final ERR:I = -0xa392

.field static final FAINT:I = -0x858b6c

.field static final OK:I = -0xb52180

.field static final OUTLINE:I = -0xd3d6c0

.field static final PINK:I = -0xb273

.field static final PRIMARY:I = -0x83a301

.field static final PURPLE:I = -0x56b401

.field static final SUNKEN:I = -0xedeee7

.field static final TEXT:I = -0x90c01


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blank(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 194
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method static body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const v0, -0x565c3c

    const/4 v1, 0x0

    const/high16 v2, 0x41500000    # 13.0f

    .line 181
    invoke-static {p0, p1, v2, v0, v1}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40a00000    # 5.0f

    .line 182
    invoke-static {p0, v0}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p0, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object p1
.end method

.method static card(Landroid/app/Activity;Landroid/view/View;Z)Landroid/app/Dialog;
    .locals 2

    .line 139
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 140
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 141
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 142
    invoke-virtual {v0, p2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 143
    invoke-virtual {v0, p2}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 144
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 146
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {p2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x2

    .line 147
    invoke-virtual {p1, p2}, Landroid/view/Window;->addFlags(I)V

    const p2, 0x3f28f5c3    # 0.66f

    .line 148
    invoke-virtual {p1, p2}, Landroid/view/Window;->setDimAmount(F)V

    .line 150
    :cond_0
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    if-eqz p1, :cond_1

    .line 152
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    const p2, 0x3f666666    # 0.9f

    mul-float/2addr p0, p2

    float-to-int p0, p0

    const/4 p2, -0x2

    .line 153
    invoke-virtual {p1, p0, p2}, Landroid/view/Window;->setLayout(II)V

    const/16 p0, 0x11

    .line 154
    invoke-virtual {p1, p0}, Landroid/view/Window;->setGravity(I)V

    :cond_1
    return-object v0
.end method

.method static cardBody(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 5

    .line 160
    invoke-static {p0}, Lcom/novagrab/update/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41b00000    # 22.0f

    .line 161
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, -0xd3d6c0

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, -0xe9eae2

    const/high16 v4, 0x41c00000    # 24.0f

    .line 162
    invoke-static {v3, v4, v1, v2, p0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method static col(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 82
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    .line 83
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method static divider(Landroid/content/Context;)Landroid/view/View;
    .locals 3

    .line 107
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, 0x1affffff

    .line 108
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 109
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3f333333    # 0.7f

    .line 110
    invoke-static {p0, v2}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v2, 0x1

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 v2, -0x1

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 111
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static dp(Landroid/content/Context;F)I
    .locals 0

    .line 41
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method static ellipsize(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 188
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 189
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_1

    return-object p0

    .line 190
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2026"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static gap(Landroid/content/Context;I)Landroid/view/View;
    .locals 2

    .line 95
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 96
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p1, 0x1

    invoke-direct {v1, p1, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static ghost(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    const/high16 v0, 0x41600000    # 14.0f

    const v1, -0x565c3c

    const/4 v2, 0x0

    .line 125
    invoke-static {p0, p1, v0, v1, v2}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "sans-serif-medium"

    .line 126
    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v0, 0x11

    .line 127
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const v0, -0xd3d6c0

    const/high16 v1, 0x3fc00000    # 1.5f

    const/high16 v3, 0x42c80000    # 100.0f

    .line 128
    invoke-static {v2, v3, v0, v1, p0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method static hgap(Landroid/content/Context;I)Landroid/view/View;
    .locals 2

    .line 101
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 102
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p1, 0x1

    invoke-direct {v1, p0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method static label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const/high16 v0, 0x41300000    # 11.0f

    const v1, -0x858b6c

    const/4 v2, 0x0

    .line 75
    invoke-static {p0, p1, v0, v1, v2}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    const-string p1, "sans-serif-medium"

    .line 76
    invoke-static {p1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p1, 0x3e0f5c29    # 0.14f

    .line 77
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    return-object p0
.end method

.method static lp(IIF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 133
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method static pill(IIIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 56
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    if-nez p2, :cond_0

    .line 57
    filled-new-array {p0, p1}, [I

    move-result-object p0

    goto :goto_0

    :cond_0
    filled-new-array {p0, p1, p2}, [I

    move-result-object p0

    :goto_0
    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/4 p0, 0x0

    .line 58
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 59
    invoke-static {p4, p3}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method static primary(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    const/4 v0, -0x1

    const/4 v1, 0x1

    const/high16 v2, 0x41600000    # 14.0f

    .line 117
    invoke-static {p0, p1, v2, v0, v1}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 118
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const v0, -0xb273

    const/high16 v1, 0x42c80000    # 100.0f

    const v2, -0x83a301

    const v3, -0x56b401

    .line 119
    invoke-static {v2, v3, v0, v1, p0}, Lcom/novagrab/update/Ui;->pill(IIIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method static progress(Landroid/content/Context;)Landroid/widget/ProgressBar;
    .locals 6

    const/4 v0, 0x0

    const v1, -0xedeee7

    const/high16 v2, 0x42c80000    # 100.0f

    const/4 v3, 0x0

    .line 168
    invoke-static {v1, v2, v3, v0, p0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    const v1, -0x56b401

    const v4, -0xb273

    const v5, -0x83a301

    .line 169
    invoke-static {v5, v1, v4, v2, p0}, Lcom/novagrab/update/Ui;->pill(IIIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 170
    new-instance v2, Landroid/graphics/drawable/ClipDrawable;

    const/4 v4, 0x3

    const/4 v5, 0x1

    invoke-direct {v2, v1, v4, v5}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    .line 171
    new-instance v1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v4, 0x2

    new-array v4, v4, [Landroid/graphics/drawable/Drawable;

    aput-object v0, v4, v3

    aput-object v2, v4, v5

    invoke-direct {v1, v4}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x1020000

    .line 172
    invoke-virtual {v1, v3, v0}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    const v0, 0x102000d

    .line 173
    invoke-virtual {v1, v5, v0}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    .line 174
    new-instance v0, Landroid/widget/ProgressBar;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2, v3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 175
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 p0, 0x3e8

    .line 176
    invoke-virtual {v0, p0}, Landroid/widget/ProgressBar;->setMax(I)V

    return-object v0
.end method

.method static round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 45
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v1, 0x0

    .line 46
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 47
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 48
    invoke-static {p4, p1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_0

    const/4 p0, 0x0

    cmpl-float p0, p3, p0

    if-lez p0, :cond_0

    .line 50
    invoke-static {p4, p3}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method static row(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 88
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    .line 89
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p0, 0x10

    .line 90
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method static tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 64
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 65
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    .line 66
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 67
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x0

    .line 68
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const-string p1, "sans-serif"

    if-eqz p4, :cond_0

    const/4 p0, 0x1

    .line 69
    invoke-static {p1, p0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_0

    .line 70
    :cond_0
    invoke-static {p1, p0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :goto_0
    return-object v0
.end method
