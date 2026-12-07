.class public final Lcom/kacha/pick/Picker;
.super Ljava/lang/Object;
.source "Picker.java"


# static fields
.field static final CARD:I = -0xe9eae2

.field static final DIM:I = -0x565c3c

.field static final OUTLINE:I = -0xd3d6c0

.field static final PRIMARY:I = -0x83a301

.field public static final REQ_ALL:I = 0x2263

.field public static final REQ_PERM:I = 0x2262

.field static final TEXT:I = -0x90c01

.field private static cur:Landroid/app/Dialog;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    return-void
.end method

.method static allFiles()Z
    .registers 2

    .line 76
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_b

    .line 77
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_c

    return v0

    .line 80
    :cond_b
    goto :goto_d

    .line 79
    :catchall_c
    move-exception v0

    .line 81
    :goto_d
    const/4 v0, 0x0

    return v0
.end method

.method static barBtn(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 8

    .line 446
    const/16 v0, 0xd

    const v1, -0x565c3c

    const/4 v2, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lcom/kacha/pick/Picker;->tx(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 447
    const/16 v0, 0xa

    invoke-static {p0, v0}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/16 v3, 0x8

    invoke-static {p0, v3}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {p0, v0}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v5

    invoke-static {p0, v3}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-virtual {p1, v1, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 448
    const v1, -0xdde0d2

    invoke-static {p0, v0}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v0

    invoke-static {v1, v0}, Lcom/kacha/pick/Picker;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 449
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 451
    const/4 v1, 0x6

    invoke-static {p0, v1}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 452
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    const/16 p0, 0x11

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 454
    return-object p1
.end method

.method static bg(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .line 469
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 470
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 471
    int-to-float p0, p1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 472
    const/4 p0, 0x1

    const p1, -0xd3d6c0

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 473
    return-object v0
.end method

.method public static disp(Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 425
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 426
    invoke-static {}, Lcom/kacha/pick/Picker;->root()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 427
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "/sdcard"

    if-eqz v1, :cond_15

    .line 428
    return-object v2

    .line 430
    :cond_15
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 431
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 433
    :cond_35
    return-object p0
.end method

.method static dp(Landroid/app/Activity;I)I
    .registers 2

    .line 477
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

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

.method static fill(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;Ljava/lang/String;[Ljava/io/File;[I)V
    .registers 26

    .line 390
    move-object/from16 v9, p0

    move-object/from16 v10, p3

    move-object/from16 v11, p6

    invoke-virtual/range {p3 .. p3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 391
    invoke-virtual/range {p5 .. p5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 392
    const v12, -0x565c3c

    if-eqz v0, :cond_31

    .line 393
    new-instance v13, Lcom/kacha/pick/Picker$7;

    move-object v0, v13

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    invoke-direct/range {v0 .. v8}, Lcom/kacha/pick/Picker$7;-><init>(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;[I)V

    const-string v0, "\u2b06 \u4e0a\u4e00\u7ea7"

    invoke-static {v9, v0, v12, v13}, Lcom/kacha/pick/Picker;->row(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 399
    :cond_31
    const/16 v0, 0xd

    const/4 v1, 0x0

    if-nez v11, :cond_74

    .line 400
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v3, p7

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static/range {p5 .. p5}, Lcom/kacha/pick/Picker;->disp(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, -0x83a301

    invoke-static {v9, v2, v0, v3, v1}, Lcom/kacha/pick/Picker;->tx(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 401
    new-instance v0, Lcom/kacha/pick/Picker$8;

    move-object/from16 v13, p1

    invoke-direct {v0, v13, v9}, Lcom/kacha/pick/Picker$8;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    const-string v1, "\u53bb\u5f00\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\u300d"

    invoke-static {v9, v1, v3, v0}, Lcom/kacha/pick/Picker;->row(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 407
    return-void

    .line 409
    :cond_74
    move-object/from16 v13, p1

    array-length v2, v11

    if-nez v2, :cond_82

    .line 410
    const-string v2, "\u8fd9\u4e2a\u6587\u4ef6\u5939\u91cc\u6ca1\u6709\u5b50\u6587\u4ef6\u5939"

    invoke-static {v9, v2, v0, v12, v1}, Lcom/kacha/pick/Picker;->tx(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    :cond_82
    array-length v12, v11

    move v14, v1

    :goto_84
    if-ge v14, v12, :cond_c3

    aget-object v6, v11, v14

    .line 413
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\ud83d\udcc1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    new-instance v8, Lcom/kacha/pick/Picker$9;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v7, p8

    move-object v11, v8

    move-object/from16 v8, p9

    invoke-direct/range {v0 .. v8}, Lcom/kacha/pick/Picker$9;-><init>(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;[I)V

    const v0, -0x90c01

    invoke-static {v9, v15, v0, v11}, Lcom/kacha/pick/Picker;->row(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v11, p6

    goto :goto_84

    .line 419
    :cond_c3
    return-void
.end method

.method static load(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;[I)V
    .registers 20

    .line 339
    const/4 v0, 0x0

    aget v1, p7, v0

    add-int/lit8 v3, v1, 0x1

    aput v3, p7, v0

    .line 340
    aput-object p5, p6, v0

    .line 341
    invoke-static/range {p5 .. p5}, Lcom/kacha/pick/Picker;->disp(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    move-object v6, p2

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 342
    const/16 v1, 0x8

    move-object/from16 v8, p4

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 343
    invoke-virtual {p3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 344
    const/16 v1, 0xd

    const v2, -0x565c3c

    const-string v4, "\u8bfb\u53d6\u4e2d\u2026"

    move-object v5, p0

    invoke-static {p0, v4, v1, v2, v0}, Lcom/kacha/pick/Picker;->tx(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    move-object v7, p3

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 345
    new-instance v10, Ljava/lang/Thread;

    new-instance v11, Lcom/kacha/pick/Picker$6;

    move-object v0, v11

    move-object/from16 v1, p5

    move-object v2, p0

    move-object/from16 v4, p7

    move-object v5, p1

    move-object/from16 v9, p6

    invoke-direct/range {v0 .. v9}, Lcom/kacha/pick/Picker$6;-><init>(Ljava/io/File;Landroid/app/Activity;I[ILandroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;[Ljava/io/File;)V

    const-string v0, "kacha-pick"

    invoke-direct {v10, v11, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 383
    invoke-virtual {v10}, Ljava/lang/Thread;->start()V

    .line 384
    return-void
.end method

.method static locked()Ljava/lang/String;
    .registers 1

    .line 333
    const-string v0, "\u8fd9\u4e2a\u6587\u4ef6\u5939\u8981 root \u6216 Shizuku \u624d\u80fd\u5199\uff0c\u4e0b\u7248\u652f\u6301\uff1b\u5148\u9009\u522b\u7684\u76ee\u5f55"

    return-object v0
.end method

.method public static onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)Z
    .registers 4

    .line 141
    const/16 p2, 0x2263

    if-eq p1, p2, :cond_6

    .line 142
    const/4 p0, 0x0

    return p0

    .line 144
    :cond_6
    invoke-static {}, Lcom/kacha/pick/Picker;->readable()Z

    move-result p1

    if-eqz p1, :cond_10

    .line 145
    invoke-static {p0}, Lcom/kacha/pick/Picker;->show(Landroid/app/Activity;)V

    goto :goto_15

    .line 147
    :cond_10
    const-string p1, "\u8fd8\u6ca1\u62ff\u5230\u5168\u90e8\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\uff0c\u53ea\u80fd\u5b58 Download/Kacha"

    invoke-static {p0, p1}, Lcom/kacha/pick/Picker;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 149
    :goto_15
    const/4 p0, 0x1

    return p0
.end method

.method public static onPermissionResult(Landroid/app/Activity;I[I)Z
    .registers 7

    .line 100
    const/16 v0, 0x2262

    const/4 v1, 0x0

    if-eq p1, v0, :cond_6

    .line 101
    return v1

    .line 103
    :cond_6
    nop

    .line 104
    const/4 p1, 0x1

    if-eqz p2, :cond_18

    .line 105
    array-length v0, p2

    move v2, v1

    :goto_c
    if-ge v2, v0, :cond_18

    aget v3, p2, v2

    .line 106
    if-nez v3, :cond_15

    .line 107
    nop

    .line 108
    move v1, p1

    goto :goto_18

    .line 105
    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 112
    :cond_18
    :goto_18
    invoke-static {}, Lcom/kacha/pick/Picker;->readable()Z

    move-result p2

    if-eqz p2, :cond_22

    .line 113
    invoke-static {p0}, Lcom/kacha/pick/Picker;->show(Landroid/app/Activity;)V

    .line 114
    return p1

    .line 116
    :cond_22
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p2, v0, :cond_3c

    invoke-static {}, Lcom/kacha/pick/Picker;->allFiles()Z

    move-result p2

    if-nez p2, :cond_3c

    .line 117
    if-eqz v1, :cond_33

    const-string p2, "\u8fd8\u8981\u5f00\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\u300d"

    goto :goto_35

    :cond_33
    const-string p2, "\u6ca1\u6709\u5b58\u50a8\u6743\u9650\uff0c\u8bf7\u5f00\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\u300d"

    :goto_35
    invoke-static {p0, p2}, Lcom/kacha/pick/Picker;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 118
    invoke-static {p0}, Lcom/kacha/pick/Picker;->openAllFiles(Landroid/app/Activity;)V

    goto :goto_46

    .line 120
    :cond_3c
    if-eqz v1, :cond_41

    const-string p2, "\u5b58\u50a8\u6743\u9650\u6ca1\u751f\u6548\uff0c\u5148\u5b58 Download/Kacha"

    goto :goto_43

    :cond_41
    const-string p2, "\u6ca1\u7ed9\u5b58\u50a8\u6743\u9650\uff0c\u53ea\u80fd\u5b58 Download/Kacha"

    :goto_43
    invoke-static {p0, p2}, Lcom/kacha/pick/Picker;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 122
    :goto_46
    return p1
.end method

.method public static open(Landroid/app/Activity;)V
    .registers 4

    .line 86
    invoke-static {}, Lcom/kacha/pick/Picker;->readable()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 87
    invoke-static {p0}, Lcom/kacha/pick/Picker;->show(Landroid/app/Activity;)V

    .line 88
    return-void

    .line 91
    :cond_a
    const/4 v0, 0x2

    :try_start_b
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/16 v1, 0x2262

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_1c
    .catchall {:try_start_b .. :try_end_1c} :catchall_1d

    .line 96
    goto :goto_3c

    .line 94
    :catchall_1d
    move-exception v0

    .line 95
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u7533\u8bf7\u5b58\u50a8\u6743\u9650\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/kacha/pick/Picker;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 97
    :goto_3c
    return-void
.end method

.method static openAllFiles(Landroid/app/Activity;)V
    .registers 5

    .line 127
    const/16 v0, 0x2263

    :try_start_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 128
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 129
    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2a
    .catchall {:try_start_2 .. :try_end_2a} :catchall_2b

    .line 137
    goto :goto_3d

    .line 130
    :catchall_2b
    move-exception v1

    .line 132
    :try_start_2c
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_36
    .catchall {:try_start_2c .. :try_end_36} :catchall_37

    .line 136
    goto :goto_3d

    .line 134
    :catchall_37
    move-exception v0

    .line 135
    const-string v0, "\u6253\u4e0d\u5f00\u6388\u6743\u9875\uff0c\u8bf7\u5230\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u7ed9\u300c\u6240\u6709\u6587\u4ef6\u8bbf\u95ee\u6743\u9650\u300d"

    invoke-static {p0, v0}, Lcom/kacha/pick/Picker;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 138
    :goto_3d
    return-void
.end method

.method static probe(Ljava/io/File;)Ljava/lang/String;
    .registers 3

    .line 311
    if-eqz p0, :cond_38

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_38

    .line 314
    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-nez v0, :cond_12

    .line 315
    const-string p0, "\u7cfb\u7edf\u4e0d\u8ba9\u8bfb\u8fd9\u4e2a\u6587\u4ef6\u5939"

    return-object p0

    .line 317
    :cond_12
    new-instance v0, Ljava/io/File;

    const-string v1, ".kacha_probe"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 319
    :try_start_19
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_22

    .line 320
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 322
    :cond_22
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result p0

    if-nez p0, :cond_2d

    .line 323
    invoke-static {}, Lcom/kacha/pick/Picker;->locked()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 325
    :cond_2d
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_30
    .catchall {:try_start_19 .. :try_end_30} :catchall_32

    .line 326
    const/4 p0, 0x0

    return-object p0

    .line 327
    :catchall_32
    move-exception p0

    .line 328
    invoke-static {}, Lcom/kacha/pick/Picker;->locked()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 312
    :cond_38
    :goto_38
    const-string p0, "\u8fd9\u4e0d\u662f\u6587\u4ef6\u5939"

    return-object p0
.end method

.method public static readable()Z
    .registers 2

    .line 63
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Lcom/kacha/pick/Picker;->root()Ljava/io/File;

    move-result-object v1

    .line 64
    if-nez v1, :cond_8

    .line 65
    return v0

    .line 67
    :cond_8
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 68
    if-eqz v1, :cond_12

    array-length v1, v1
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_13

    if-lez v1, :cond_12

    const/4 v0, 0x1

    :cond_12
    return v0

    .line 69
    :catchall_13
    move-exception v1

    .line 70
    return v0
.end method

.method public static root()Ljava/io/File;
    .registers 2

    .line 54
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object v0

    .line 55
    :catchall_5
    move-exception v0

    .line 56
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static row(Landroid/app/Activity;Ljava/lang/String;ILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .registers 7

    .line 437
    const/16 v0, 0xf

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, p2, v1}, Lcom/kacha/pick/Picker;->tx(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 438
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 439
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 440
    const/4 p2, 0x6

    invoke-static {p0, p2}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v0

    const/16 v1, 0xb

    invoke-static {p0, v1}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {p0, p2}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result p2

    invoke-static {p0, v1}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result p0

    invoke-virtual {p1, v0, v2, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 441
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 442
    return-object p1
.end method

.method public static show(Landroid/app/Activity;)V
    .registers 23

    .line 156
    move-object/from16 v11, p0

    const-string v0, ""

    :try_start_4
    sget-object v1, Lcom/kacha/pick/Picker;->cur:Landroid/app/Dialog;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 157
    return-void

    .line 159
    :cond_f
    new-instance v12, Landroid/app/Dialog;

    invoke-direct {v12, v11}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 160
    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 162
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 163
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 164
    const/16 v3, 0x12

    invoke-static {v11, v3}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v3

    const v4, -0xe9eae2

    invoke-static {v4, v3}, Lcom/kacha/pick/Picker;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 165
    const/16 v3, 0xe

    invoke-static {v11, v3}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v4

    .line 166
    invoke-virtual {v2, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 168
    const-string v4, "\u5b58\u5230\u54ea\u4e2a\u6587\u4ef6\u5939"

    const/16 v5, 0x10

    const v6, -0x90c01

    invoke-static {v11, v4, v5, v6, v1}, Lcom/kacha/pick/Picker;->tx(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    const v4, -0x565c3c

    const/16 v7, 0xc

    const/4 v13, 0x0

    invoke-static {v11, v0, v7, v4, v13}, Lcom/kacha/pick/Picker;->tx(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v14

    .line 171
    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 172
    const/4 v8, 0x6

    invoke-static {v11, v8}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v8

    const/16 v9, 0x8

    invoke-static {v11, v9}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-virtual {v14, v13, v8, v13, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 173
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 175
    const v8, -0x83a301

    invoke-static {v11, v0, v7, v8, v13}, Lcom/kacha/pick/Picker;->tx(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 176
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 177
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 179
    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, v11}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 180
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    invoke-direct {v15, v7, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 182
    invoke-virtual {v10, v15}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 184
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 185
    invoke-virtual {v10, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 186
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 189
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 190
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 191
    new-instance v7, Landroid/widget/EditText;

    invoke-direct {v7, v11}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 192
    const-string v9, "\u65b0\u6587\u4ef6\u5939\u540d\u5b57"

    invoke-virtual {v7, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 193
    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 194
    invoke-virtual {v7, v6}, Landroid/widget/EditText;->setTextColor(I)V

    .line 195
    invoke-virtual {v7, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 196
    const/4 v4, 0x2

    const/high16 v9, 0x41600000    # 14.0f

    invoke-virtual {v7, v4, v9}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 197
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v4, v13, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 199
    invoke-virtual {v7, v4}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 201
    const-string v4, "\u5efa"

    invoke-static {v11, v4, v3, v8, v1}, Lcom/kacha/pick/Picker;->tx(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    .line 202
    const/16 v3, 0xc

    invoke-static {v11, v3}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/16 v5, 0x8

    invoke-static {v11, v5}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v11, v3}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {v11, v5}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-virtual {v9, v4, v8, v6, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 203
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 206
    new-array v8, v1, [Ljava/io/File;

    invoke-static {}, Lcom/kacha/pick/Picker;->root()Ljava/io/File;

    move-result-object v1

    aput-object v1, v8, v13

    .line 207
    filled-new-array {v13}, [I

    move-result-object v20

    .line 209
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 210
    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 211
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 212
    const/16 v3, 0xa

    invoke-static {v11, v3}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-virtual {v1, v13, v3, v13, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 213
    const-string v3, "\u4e0a\u4e00\u7ea7"

    invoke-static {v11, v3}, Lcom/kacha/pick/Picker;->barBtn(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 214
    const-string v3, "\u65b0\u5efa"

    invoke-static {v11, v3}, Lcom/kacha/pick/Picker;->barBtn(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 215
    const-string v3, "\u53d6\u6d88"

    invoke-static {v11, v3}, Lcom/kacha/pick/Picker;->barBtn(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 216
    const-string v3, "\u7528\u8fd9\u91cc"

    invoke-static {v11, v3}, Lcom/kacha/pick/Picker;->barBtn(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 217
    const v13, -0x90c01

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 218
    const/16 v13, 0xc

    invoke-static {v11, v13}, Lcom/kacha/pick/Picker;->dp(Landroid/app/Activity;I)I

    move-result v13

    move-object/from16 v16, v7

    const v7, -0x83a301

    invoke-static {v7, v13}, Lcom/kacha/pick/Picker;->bg(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 219
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 221
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 225
    invoke-virtual {v12, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 226
    invoke-virtual {v12}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 227
    if-eqz v1, :cond_16a

    .line 228
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v7, 0x0

    invoke-direct {v2, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 229
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 230
    int-to-float v2, v2

    const v7, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, v7

    float-to-int v2, v2

    const/4 v7, -0x1

    invoke-virtual {v1, v7, v2}, Landroid/view/Window;->setLayout(II)V

    .line 234
    :cond_16a
    new-instance v13, Lcom/kacha/pick/Picker$1;

    move-object v1, v13

    move-object v2, v8

    move-object v7, v3

    move-object/from16 v3, p0

    move-object v11, v4

    move-object v4, v12

    move-object/from16 v17, v9

    move-object v9, v5

    move-object v5, v14

    move-object/from16 v18, v11

    move-object v11, v6

    move-object v6, v15

    move-object/from16 v21, v7

    move-object/from16 v19, v15

    move-object/from16 v15, v16

    move-object v7, v0

    move-object/from16 v16, v8

    move-object/from16 v8, v20

    invoke-direct/range {v1 .. v8}, Lcom/kacha/pick/Picker$1;-><init>([Ljava/io/File;Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;[I)V

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 243
    new-instance v1, Lcom/kacha/pick/Picker$2;

    invoke-direct {v1, v10, v15}, Lcom/kacha/pick/Picker$2;-><init>(Landroid/widget/LinearLayout;Landroid/widget/EditText;)V

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    new-instance v11, Lcom/kacha/pick/Picker$3;

    move-object v1, v11

    move-object v2, v15

    move-object v3, v0

    move-object/from16 v4, v16

    move-object/from16 v5, p0

    move-object v6, v12

    move-object v7, v14

    move-object/from16 v8, v19

    move-object/from16 v13, v17

    move-object/from16 v9, v20

    invoke-direct/range {v1 .. v10}, Lcom/kacha/pick/Picker$3;-><init>(Landroid/widget/EditText;Landroid/widget/TextView;[Ljava/io/File;Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;[ILandroid/widget/LinearLayout;)V

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 273
    new-instance v1, Lcom/kacha/pick/Picker$4;

    invoke-direct {v1, v12}, Lcom/kacha/pick/Picker$4;-><init>(Landroid/app/Dialog;)V

    move-object/from16 v2, v18

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 279
    new-instance v7, Lcom/kacha/pick/Picker$5;

    move-object v1, v7

    move-object/from16 v2, v16

    move-object/from16 v3, p0

    move-object v4, v12

    move-object v5, v0

    move-object/from16 v6, v19

    invoke-direct/range {v1 .. v6}, Lcom/kacha/pick/Picker$5;-><init>([Ljava/io/File;Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V

    move-object/from16 v1, v21

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 301
    sput-object v12, Lcom/kacha/pick/Picker;->cur:Landroid/app/Dialog;

    .line 302
    invoke-virtual {v12}, Landroid/app/Dialog;->show()V

    .line 303
    const/4 v1, 0x0

    aget-object v6, v16, v1

    move-object/from16 v1, p0

    move-object v2, v12

    move-object v3, v14

    move-object/from16 v4, v19

    move-object v5, v0

    move-object/from16 v7, v16

    move-object/from16 v8, v20

    invoke-static/range {v1 .. v8}, Lcom/kacha/pick/Picker;->load(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/io/File;[Ljava/io/File;[I)V
    :try_end_1de
    .catchall {:try_start_4 .. :try_end_1de} :catchall_1df

    .line 306
    goto :goto_200

    .line 304
    :catchall_1df
    move-exception v0

    .line 305
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u5f00\u6587\u4ef6\u5939\u6d4f\u89c8\u5668\u5931\u8d25\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lcom/kacha/pick/Picker;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 307
    :goto_200
    return-void
.end method

.method static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 482
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 484
    goto :goto_a

    .line 483
    :catchall_9
    move-exception p0

    .line 485
    :goto_a
    return-void
.end method

.method static tx(Landroid/app/Activity;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 6

    .line 458
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 459
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 460
    const/4 p0, 0x2

    int-to-float p1, p2

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 461
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 462
    if-eqz p4, :cond_1a

    .line 463
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 465
    :cond_1a
    return-object v0
.end method
