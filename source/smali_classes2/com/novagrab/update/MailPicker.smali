.class public final Lcom/novagrab/update/MailPicker;
.super Ljava/lang/Object;
.source "MailPicker.java"


# static fields
.field private static final KNOWN:[[Ljava/lang/String;

.field private static final dlgHolder:[Landroid/app/Dialog;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const-string v0, "com.tencent.androidqqmail"

    const-string v1, "QQ \u90ae\u7bb1"

    .line 30
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.netease.mail"

    const-string v2, "\u7f51\u6613\u90ae\u7bb1\u5927\u5e08"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google.android.gm"

    const-string v3, "Gmail"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.microsoft.office.outlook"

    const-string v4, "Outlook"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/novagrab/update/MailPicker;->KNOWN:[[Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/app/Dialog;

    .line 171
    sput-object v0, Lcom/novagrab/update/MailPicker;->dlgHolder:[Landroid/app/Dialog;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Landroid/app/Dialog;
    .locals 1

    .line 27
    sget-object v0, Lcom/novagrab/update/MailPicker;->dlgHolder:[Landroid/app/Dialog;

    return-object v0
.end method

.method static synthetic access$100(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-static {p0, p1, p2, p3, p4}, Lcom/novagrab/update/MailPicker;->launch(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-static {p0, p1}, Lcom/novagrab/update/MailPicker;->store(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static chooser(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    .line 160
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 161
    :cond_0
    invoke-static {p1, p2, p3}, Lcom/novagrab/update/MailPicker;->mailto(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    :try_start_0
    const-string p2, "\u9009\u62e9\u90ae\u4ef6\u5e94\u7528"

    .line 163
    invoke-static {p1, p2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const-string p1, "\u6ca1\u6709\u80fd\u53d1\u90ae\u4ef6\u7684\u5e94\u7528"

    const/4 p2, 0x0

    .line 165
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    return-void
.end method

.method private static installed(Landroid/app/Activity;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 174
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 176
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 177
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SENDTO"

    const-string v4, "mailto:"

    .line 178
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v3, 0x0

    .line 177
    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 179
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 180
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v3, :cond_1

    goto :goto_0

    .line 181
    :cond_1
    iget-object v3, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 182
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 183
    :cond_2
    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_3
    return-object v0
.end method

.method private static launch(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 203
    invoke-static {p2, p3, p4}, Lcom/novagrab/update/MailPicker;->mailto(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 204
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 206
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 211
    :catchall_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "message/rfc822"

    .line 212
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 213
    invoke-static {p2}, Lcom/novagrab/update/Ui;->blank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    const-string v1, "android.intent.extra.EMAIL"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.intent.extra.SUBJECT"

    .line 214
    invoke-static {p3}, Lcom/novagrab/update/Ui;->blank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "android.intent.extra.TEXT"

    .line 215
    invoke-static {p4}, Lcom/novagrab/update/Ui;->blank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 216
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 218
    :try_start_1
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_1
    const-string p1, "\u6253\u4e0d\u5f00\u8fd9\u4e2a\u5e94\u7528\uff0c\u6362\u4e2a\u8bd5\u8bd5"

    const/4 p2, 0x0

    .line 223
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static mailto(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mailto:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 192
    invoke-static {p0}, Lcom/novagrab/update/Ui;->blank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?subject="

    .line 193
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/novagrab/update/Ui;->blank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&body="

    .line 194
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/novagrab/update/Ui;->blank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    new-instance v1, Landroid/content/Intent;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v2, "android.intent.action.SENDTO"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 196
    invoke-static {p0}, Lcom/novagrab/update/Ui;->blank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.intent.extra.EMAIL"

    invoke-virtual {v1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "android.intent.extra.SUBJECT"

    .line 197
    invoke-static {p1}, Lcom/novagrab/update/Ui;->blank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "android.intent.extra.TEXT"

    .line 198
    invoke-static {p2}, Lcom/novagrab/update/Ui;->blank(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v1
.end method

.method public static pick(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 23

    move-object/from16 v6, p0

    if-eqz v6, :cond_9

    .line 44
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    .line 46
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/novagrab/update/Ui;->cardBody(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v7

    const/high16 v0, 0x41900000    # 18.0f

    const v1, -0x90c01

    const-string v2, "\u9009\u4e00\u4e2a\u90ae\u4ef6\u5e94\u7528"

    const/4 v8, 0x1

    .line 48
    invoke-static {v6, v2, v0, v1, v8}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v9, -0x1

    const/4 v10, -0x2

    const/4 v11, 0x0

    .line 49
    invoke-static {v9, v10, v11}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u6536\u4ef6\u4eba\u3001\u6807\u9898\u548c\u5185\u5bb9\u90fd\u586b\u597d\u4e86\uff0c\u70b9\u5f00\u53ea\u8981\u6309\u53d1\u9001\u3002"

    .line 52
    invoke-static {v6, v0}, Lcom/novagrab/update/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 53
    invoke-static {v9, v10, v11}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/high16 v2, 0x40c00000    # 6.0f

    .line 55
    invoke-static {v6, v2}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 56
    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 58
    invoke-static/range {p0 .. p0}, Lcom/novagrab/update/MailPicker;->installed(Landroid/app/Activity;)Ljava/util/Map;

    move-result-object v12

    .line 60
    invoke-static/range {p0 .. p0}, Lcom/novagrab/update/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v13

    const/high16 v14, 0x40800000    # 4.0f

    .line 61
    invoke-static {v6, v14}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const/4 v15, 0x0

    invoke-virtual {v13, v15, v0, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 63
    invoke-interface {v12}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const/high16 v0, 0x41580000    # 13.5f

    const v1, -0xa392

    const-string v2, "\u8fd9\u53f0\u624b\u673a\u4e0a\u6ca1\u627e\u5230\u80fd\u53d1\u90ae\u4ef6\u7684\u5e94\u7528"

    .line 64
    invoke-static {v6, v2, v0, v1, v8}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 65
    invoke-static {v9, v10, v11}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/high16 v2, 0x41600000    # 14.0f

    .line 67
    invoke-static {v6, v2}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 68
    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u5148\u88c5\u4e00\u4e2a\u90ae\u7bb1 App\uff0c\u6216\u8005\u5728\u4e0b\u9762\u76f4\u63a5\u4e0b\u8f7d QQ \u90ae\u7bb1\u3002"

    .line 69
    invoke-static {v6, v0}, Lcom/novagrab/update/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 70
    invoke-static {v9, v10, v11}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/high16 v2, 0x40a00000    # 5.0f

    .line 72
    invoke-static {v6, v2}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 73
    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    :cond_1
    invoke-interface {v12}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    move/from16 v17, v15

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 78
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    .line 79
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 80
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    .line 83
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    const/4 v0, 0x0

    :goto_1
    move-object/from16 v19, v0

    const-string v20, "\u5df2\u5b89\u88c5"

    const v21, -0xb52180

    .line 86
    new-instance v22, Lcom/novagrab/update/MailPicker$1;

    move-object/from16 v0, v22

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/novagrab/update/MailPicker$1;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move-object/from16 v2, v18

    move-object/from16 v3, v20

    move/from16 v4, v21

    move-object/from16 v5, v22

    invoke-static/range {v0 .. v5}, Lcom/novagrab/update/MailPicker;->row(Landroid/app/Activity;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v17, v17, 0x1

    goto :goto_0

    .line 95
    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 96
    sget-object v1, Lcom/novagrab/update/MailPicker;->KNOWN:[[Ljava/lang/String;

    array-length v2, v1

    move v3, v15

    :goto_2
    if-ge v3, v2, :cond_4

    aget-object v4, v1, v3

    .line 97
    aget-object v5, v4, v15

    invoke-interface {v12, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 100
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/high16 v5, 0x41200000    # 10.0f

    const v4, -0x858b6c

    if-nez v1, :cond_7

    .line 101
    invoke-interface {v12}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "\u53ef\u4ee5\u88c5\u8fd9\u4e9b"

    goto :goto_3

    :cond_5
    const-string v1, "\u6ca1\u88c5\u7684\uff0c\u70b9\u4e86\u53bb\u5e94\u7528\u5546\u5e97\u4e0b\u8f7d"

    :goto_3
    const/high16 v2, 0x41380000    # 11.5f

    invoke-static {v6, v1, v2, v4, v15}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x41400000    # 12.0f

    .line 103
    invoke-static {v6, v2}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-interface {v12}, Ljava/util/Map;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_6

    move v12, v5

    goto :goto_4

    :cond_6
    const/high16 v12, 0x41800000    # 16.0f

    :goto_4
    invoke-static {v6, v12}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v6, v14}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v12, v15, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 104
    invoke-static {v9, v10, v11}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v13, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 108
    aget-object v1, v0, v15

    const/4 v2, 0x0

    .line 109
    aget-object v3, v0, v8

    const-string v12, "\u672a\u5b89\u88c5 \u00b7 \u53bb\u4e0b\u8f7d"

    const v18, -0x83a301

    new-instance v0, Lcom/novagrab/update/MailPicker$2;

    invoke-direct {v0, v6, v1}, Lcom/novagrab/update/MailPicker$2;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    move-object/from16 v19, v0

    move-object/from16 v0, p0

    move-object v1, v2

    move-object v2, v3

    const/high16 v8, 0x41800000    # 16.0f

    move-object v3, v12

    move v12, v4

    move/from16 v4, v18

    move v14, v5

    move-object/from16 v5, v19

    invoke-static/range {v0 .. v5}, Lcom/novagrab/update/MailPicker;->row(Landroid/app/Activity;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v17, v17, 0x1

    move v4, v12

    move v5, v14

    const/4 v8, 0x1

    const/high16 v14, 0x40800000    # 4.0f

    goto :goto_5

    :cond_7
    move v12, v4

    move v14, v5

    const/high16 v8, 0x41800000    # 16.0f

    if-lez v17, :cond_8

    .line 120
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 121
    invoke-virtual {v0, v15}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 122
    invoke-virtual {v0, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 123
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    const/high16 v2, 0x42780000    # 62.0f

    .line 124
    invoke-static {v6, v2}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    mul-int v2, v2, v17

    .line 126
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 125
    invoke-static {v9, v1, v11}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 127
    invoke-static {v6, v14}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 128
    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    const-string v0, "\u7528\u7cfb\u7edf\u9009\u62e9\u5668\u6253\u5f00"

    .line 131
    invoke-static {v6, v0}, Lcom/novagrab/update/Ui;->ghost(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x42380000    # 46.0f

    .line 133
    invoke-static {v6, v1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 132
    invoke-static {v9, v1, v11}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 134
    invoke-static {v6, v8}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 135
    new-instance v2, Lcom/novagrab/update/MailPicker$3;

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct {v2, v6, v3, v4, v5}, Lcom/novagrab/update/MailPicker$3;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "\u53d6\u6d88"

    const/high16 v1, 0x41500000    # 13.0f

    .line 143
    invoke-static {v6, v0, v1, v12, v15}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    .line 144
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x42200000    # 40.0f

    .line 146
    invoke-static {v6, v1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 145
    invoke-static {v9, v1, v11}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/high16 v2, 0x40800000    # 4.0f

    .line 147
    invoke-static {v6, v2}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 148
    new-instance v2, Lcom/novagrab/update/MailPicker$4;

    invoke-direct {v2}, Lcom/novagrab/update/MailPicker$4;-><init>()V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    sget-object v0, Lcom/novagrab/update/MailPicker;->dlgHolder:[Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-static {v6, v7, v1}, Lcom/novagrab/update/Ui;->card(Landroid/app/Activity;Landroid/view/View;Z)Landroid/app/Dialog;

    move-result-object v1

    aput-object v1, v0, v15

    :cond_9
    :goto_6
    return-void
.end method

.method private static row(Landroid/app/Activity;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/view/View;
    .locals 10

    .line 245
    invoke-static {p0}, Lcom/novagrab/update/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 246
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    new-instance v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v2, 0x10100a7

    .line 249
    filled-new-array {v2}, [I

    move-result-object v2

    const v4, 0x1fffffff

    const/high16 v5, 0x41600000    # 14.0f

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v4, v5, v6, v7, p0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v2, v6, [I

    .line 250
    invoke-static {v6, v5, v6, v7, p0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 251
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 252
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v5, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v1, 0x42280000    # 42.0f

    .line 254
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v4, 0x41400000    # 12.0f

    const v5, -0x90c01

    const/4 v7, 0x1

    if-eqz p1, :cond_0

    .line 256
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 257
    invoke-virtual {v8, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 258
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v8, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 259
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 260
    invoke-virtual {v0, v8, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 262
    :cond_0
    invoke-virtual {p2, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {p0, p1, v8, v5, v7}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v8, 0x11

    .line 263
    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setGravity(I)V

    const v8, 0x1affffff

    const v9, -0xd3d6c0

    .line 264
    invoke-static {v8, v4, v9, v2, p0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {p1, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 265
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 266
    invoke-virtual {v0, p1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    :goto_0
    invoke-static {p0}, Lcom/novagrab/update/Ui;->col(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 270
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 272
    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v2, 0x41680000    # 14.5f

    .line 273
    invoke-static {p0, p2, v2, v5, v7}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p2, 0x41380000    # 11.5f

    .line 274
    invoke-static {p0, p3, p2, p4, v6}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 278
    new-instance p0, Lcom/novagrab/update/MailPicker$5;

    invoke-direct {p0, p5}, Lcom/novagrab/update/MailPicker$5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private static store(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 5

    const-string v0, "android.intent.action.VIEW"

    const-string v1, "https://sj.qq.com/appdetail/"

    const-string v2, "market://details?id="

    .line 228
    :try_start_0
    new-instance v3, Landroid/content/Intent;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v3, v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 229
    invoke-virtual {p0, v3}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 235
    :catch_0
    :catchall_0
    :try_start_1
    new-instance v2, Landroid/content/Intent;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 236
    invoke-virtual {p0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    .line 240
    :catchall_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u6ca1\u627e\u5230\u5e94\u7528\u5546\u5e97\uff0c\u53bb\u6d4f\u89c8\u5668\u641c\u300c"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u300d"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
