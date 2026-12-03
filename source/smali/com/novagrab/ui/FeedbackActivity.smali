.class public Lcom/novagrab/ui/FeedbackActivity;
.super Landroid/app/Activity;
.source "FeedbackActivity.java"


# static fields
.field static final HOST:Ljava/lang/String; = "smtp.qq.com"

.field static final ID_BACK:I = 0x7f03005a

.field static final ID_CONTACT:I = 0x7f03005c

.field static final ID_COPY:I = 0x7f03005f

.field static final ID_DETAIL:I = 0x7f030061

.field static final ID_INPUT:I = 0x7f03005b

.field static final ID_KEY_BOX:I = 0x7f030063

.field static final ID_KEY_INPUT:I = 0x7f030064

.field static final ID_KEY_SAVE:I = 0x7f030065

.field static final ID_KEY_TOGGLE:I = 0x7f030062

.field static final ID_MAIL:I = 0x7f03005e

.field static final ID_SEND:I = 0x7f03005d

.field static final ID_STATE:I = 0x7f030060

.field static final ID_STATE_BOX:I = 0x7f030068

.field static final KEY_AUTH:Ljava/lang/String; = "auth"

.field static final LAYOUT:I = 0x7f040007

.field static final PORT:I = 0x1d1

.field static final PREFS:Ljava/lang/String; = "kacha_feedback"

.field static final TO:Ljava/lang/String; = "3475507149@qq.com"


# instance fields
.field private busy:Z

.field private contact:Landroid/widget/EditText;

.field private detail:Landroid/widget/TextView;

.field private input:Landroid/widget/EditText;

.field private keyBox:Landroid/widget/LinearLayout;

.field private keyInput:Landroid/widget/EditText;

.field private keyOpen:Z

.field private keyToggle:Landroid/widget/TextView;

.field private send:Landroid/widget/Button;

.field private state:Landroid/widget/TextView;

.field private stateBox:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/FeedbackActivity;Z)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->toggleKey(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/novagrab/ui/FeedbackActivity;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/novagrab/ui/FeedbackActivity;->saveKey()V

    return-void
.end method

.method static synthetic access$1000(Lcom/novagrab/ui/FeedbackActivity;)Landroid/widget/Button;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/novagrab/ui/FeedbackActivity;->send:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$200(Lcom/novagrab/ui/FeedbackActivity;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/novagrab/ui/FeedbackActivity;->systemMail()V

    return-void
.end method

.method static synthetic access$300(Lcom/novagrab/ui/FeedbackActivity;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/novagrab/ui/FeedbackActivity;->systemMailChooser()V

    return-void
.end method

.method static synthetic access$400(Lcom/novagrab/ui/FeedbackActivity;)Landroid/widget/EditText;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/novagrab/ui/FeedbackActivity;->input:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$500(Lcom/novagrab/ui/FeedbackActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/FeedbackActivity;->hint(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/novagrab/ui/FeedbackActivity;)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/novagrab/ui/FeedbackActivity;->number()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/novagrab/ui/FeedbackActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->buildBody(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/novagrab/ui/FeedbackActivity;Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->copy(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$902(Lcom/novagrab/ui/FeedbackActivity;Z)Z
    .locals 0

    .line 28
    iput-boolean p1, p0, Lcom/novagrab/ui/FeedbackActivity;->busy:Z

    return p1
.end method

.method private auth()Ljava/lang/String;
    .locals 3

    .line 119
    const-string v0, "kacha_feedback"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/novagrab/ui/FeedbackActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 120
    const-string v1, "auth"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 121
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    :goto_0
    return-object v2
.end method

.method private buildBody(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 236
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 237
    iget-object v1, p0, Lcom/novagrab/ui/FeedbackActivity;->contact:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 238
    nop

    .line 240
    :try_start_0
    invoke-virtual {p0}, Lcom/novagrab/ui/FeedbackActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Lcom/novagrab/ui/FeedbackActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    .line 241
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v2, v2, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 242
    goto :goto_0

    :catch_0
    move-exception v2

    const-string v2, "?"

    .line 243
    :goto_0
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyy-MM-dd HH:mm:ss"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 244
    const-string v4, "Asia/Shanghai"

    invoke-static {v4}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 245
    new-instance v4, Ljava/lang/StringBuilder;

    const/16 v5, 0x200

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 246
    const-string v5, "\u53cd\u9988\u7f16\u53f7\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v5, 0xa

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 247
    const-string p1, "\u63d0\u4ea4\u65f6\u95f4\uff1a"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "\uff08\u5317\u4eac\u65f6\u95f4\uff09\n"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    const-string p1, "\u673a\u578b\uff1a"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v3, 0x20

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 249
    const-string p1, "\u7cfb\u7edf\uff1aAndroid "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " / SDK "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 250
    const-string p1, "\u5e94\u7528\uff1aKacha "

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 251
    const-string p1, "\u8054\u7cfb\u65b9\u5f0f\uff1a"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    const-string v1, "\u672a\u586b"

    :cond_0
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 252
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 253
    const-string p1, "\u2014\u2014\u2014\u2014 \u5185\u5bb9 \u2014\u2014\u2014\u2014\n"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 254
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 255
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private buildSubject(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Kacha \u53cd\u9988 \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private copy(Ljava/lang/String;)V
    .locals 5

    .line 211
    :try_start_0
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/novagrab/ui/FeedbackActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 212
    invoke-direct {p0}, Lcom/novagrab/ui/FeedbackActivity;->number()Ljava/lang/String;

    move-result-object v1

    .line 213
    const-string v2, "Kacha \u53cd\u9988"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6536\u4ef6\u4eba\uff1a3475507149@qq.com\n\u4e3b\u9898\uff1aKacha \u53cd\u9988 \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 214
    const-string p1, "\u5df2\u590d\u5236"

    const-string v0, "\u5df2\u653e\u8fdb\u526a\u8d34\u677f\uff0c\u7c98\u5230\u90ae\u4ef6\u6216\u804a\u5929\u7a97\u53e3\u91cc\u5c31\u884c\u3002"

    invoke-direct {p0, p1, v0}, Lcom/novagrab/ui/FeedbackActivity;->hint(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 217
    goto :goto_0

    .line 215
    :catch_0
    move-exception p1

    .line 216
    const-string p1, "\u590d\u5236\u5931\u8d25"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 218
    :goto_0
    return-void
.end method

.method private hint(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->stateBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 222
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->state:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 223
    iget-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->detail:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    return-void
.end method

.method private number()Ljava/lang/String;
    .locals 4

    .line 227
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/16 v2, 0x24

    invoke-static {v0, v1, v2}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FB-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x6

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private onSend()V
    .locals 8

    .line 139
    iget-boolean v0, p0, Lcom/novagrab/ui/FeedbackActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 140
    :cond_0
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    .line 142
    const-string v0, "\u8fd8\u6ca1\u5199\u5185\u5bb9"

    const-string v1, "\u5199\u4e0b\u60f3\u8981\u7684\u529f\u80fd\u6216\u9047\u5230\u7684\u95ee\u9898\uff0c\u8d8a\u5177\u4f53\u8d8a\u597d\uff08\u54ea\u4e00\u9875\u3001\u4ec0\u4e48\u64cd\u4f5c\u3001\u770b\u5230\u4ec0\u4e48\u63d0\u793a\uff09\u3002"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/ui/FeedbackActivity;->hint(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    return-void

    .line 145
    :cond_1
    invoke-direct {p0}, Lcom/novagrab/ui/FeedbackActivity;->auth()Ljava/lang/String;

    move-result-object v4

    .line 146
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_2

    .line 147
    const-string v0, "\u8fd8\u5dee\u4e00\u6b65\uff1a\u90ae\u4ef6\u6388\u6743\u7801"

    const-string v2, "\u81ea\u52a8\u53d1\u9001\u8981\u7528 3475507149@qq.com \u7684 SMTP \u6388\u6743\u7801\uff08\u4e0d\u662f\u767b\u5f55\u5bc6\u7801\uff09\uff0c\u586b\u4e00\u6b21\u5c31\u884c\u3002\u4e0d\u60f3\u586b\u4e5f\u53ef\u4ee5\u70b9\u300c\u7528\u7cfb\u7edf\u90ae\u4ef6\u53d1\u9001\u300d\uff0c\u4ea4\u7ed9\u624b\u673a\u4e0a\u7684\u90ae\u4ef6 App\u3002"

    invoke-direct {p0, v0, v2}, Lcom/novagrab/ui/FeedbackActivity;->hint(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    invoke-direct {p0, v1}, Lcom/novagrab/ui/FeedbackActivity;->toggleKey(Z)V

    .line 151
    return-void

    .line 153
    :cond_2
    iput-boolean v1, p0, Lcom/novagrab/ui/FeedbackActivity;->busy:Z

    .line 154
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->send:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 155
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->send:Landroid/widget/Button;

    const-string v1, "\u6b63\u5728\u53d1\u9001\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 156
    invoke-direct {p0}, Lcom/novagrab/ui/FeedbackActivity;->number()Ljava/lang/String;

    move-result-object v7

    .line 157
    invoke-direct {p0, v7}, Lcom/novagrab/ui/FeedbackActivity;->buildBody(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 158
    invoke-direct {p0, v7}, Lcom/novagrab/ui/FeedbackActivity;->buildSubject(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "fb send len="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    .line 161
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/novagrab/ui/FeedbackActivity$7;

    move-object v2, v1

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/novagrab/ui/FeedbackActivity$7;-><init>(Lcom/novagrab/ui/FeedbackActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 180
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 181
    return-void
.end method

.method private saveKey()V
    .locals 5

    .line 125
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, " "

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 126
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x8

    if-ge v1, v3, :cond_0

    .line 127
    const-string v0, "\u6388\u6743\u7801\u770b\u8d77\u6765\u4e0d\u5bf9"

    const-string v1, "QQ \u90ae\u7bb1\u7ed9\u7684\u6388\u6743\u7801\u662f\u5341\u591a\u4f4d\u5b57\u6bcd\uff0c\u522b\u586b\u767b\u5f55\u5bc6\u7801\u3002\u586b\u9519\u4e86\u4f1a\u4e00\u76f4\u63d0\u793a\u767b\u5f55\u5931\u8d25\u3002"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/ui/FeedbackActivity;->hint(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    return-void

    .line 130
    :cond_0
    const-string v1, "kacha_feedback"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3}, Lcom/novagrab/ui/FeedbackActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v4, "auth"

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 131
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->keyInput:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 132
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->keyToggle:Landroid/widget/TextView;

    const-string v1, "\u90ae\u4ef6\u6388\u6743\u7801 \u00b7 \u5df2\u4fdd\u5b58\uff08\u70b9\u5f00\u53ef\u6362\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 133
    invoke-direct {p0, v3}, Lcom/novagrab/ui/FeedbackActivity;->toggleKey(Z)V

    .line 134
    const-string v0, "\u6388\u6743\u7801\u5df2\u4fdd\u5b58"

    const-string v1, "\u4e4b\u540e\u70b9\u300c\u53d1\u9001\u53cd\u9988\u300d\u5c31\u4f1a\u76f4\u63a5\u5bc4\u51fa\uff0c\u4e0d\u518d\u9700\u8981\u8fd9\u4e00\u6b65\u3002"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/ui/FeedbackActivity;->hint(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    const-string v0, "fb key saved"

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    .line 136
    return-void
.end method

.method private systemMail()V
    .locals 4

    invoke-direct {p0}, Lcom/novagrab/ui/FeedbackActivity;->number()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/novagrab/ui/FeedbackActivity;->buildSubject(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/novagrab/ui/FeedbackActivity;->buildBody(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_0

    const-string v0, "\u8fd8\u6ca1\u5199\u5185\u5bb9"

    const-string v1, "\u5199\u4e0b\u60f3\u8981\u7684\u529f\u80fd\u6216\u9047\u5230\u7684\u95ee\u9898\uff0c\u9009\u5b8c\u90ae\u4ef6\u5e94\u7528\u540e\u4f1a\u76f4\u63a5\u5e26\u4e0a\u3002"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/ui/FeedbackActivity;->hint(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v3, "3475507149@qq.com"

    invoke-static {p0, v3, v1, v2}, Lcom/novagrab/update/MailPicker;->pick(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private systemMailChooser()V
    .locals 4

    invoke-direct {p0}, Lcom/novagrab/ui/FeedbackActivity;->number()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/novagrab/ui/FeedbackActivity;->buildSubject(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/novagrab/ui/FeedbackActivity;->buildBody(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "3475507149@qq.com"

    invoke-static {p0, v3, v1, v2}, Lcom/novagrab/update/MailPicker;->chooser(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private toggleKey(Z)V
    .locals 2

    .line 113
    iput-boolean p1, p0, Lcom/novagrab/ui/FeedbackActivity;->keyOpen:Z

    .line 114
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->keyBox:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 115
    iget-object v0, p0, Lcom/novagrab/ui/FeedbackActivity;->keyToggle:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const-string p1, "\u90ae\u4ef6\u6388\u6743\u7801\uff08\u70b9\u8fd9\u91cc\u6536\u8d77\uff09"

    goto :goto_1

    :cond_1
    const-string p1, "\u90ae\u4ef6\u6388\u6743\u7801\uff08\u70b9\u5f00\uff09"

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 65
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 66
    const p1, 0x7f040007

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->setContentView(I)V

    .line 67
    const-string p1, "fb open"

    invoke-static {p1}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    .line 69
    const p1, 0x7f03005b

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->input:Landroid/widget/EditText;

    .line 70
    const p1, 0x7f03005c

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->contact:Landroid/widget/EditText;

    .line 71
    const p1, 0x7f030064

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->keyInput:Landroid/widget/EditText;

    .line 72
    const p1, 0x7f030060

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->state:Landroid/widget/TextView;

    .line 73
    const p1, 0x7f030061

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->detail:Landroid/widget/TextView;

    .line 74
    const p1, 0x7f030062

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->keyToggle:Landroid/widget/TextView;

    .line 75
    const p1, 0x7f030068

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->stateBox:Landroid/widget/LinearLayout;

    .line 76
    const p1, 0x7f030063

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->keyBox:Landroid/widget/LinearLayout;

    .line 77
    const p1, 0x7f03005d

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->send:Landroid/widget/Button;

    .line 79
    invoke-direct {p0}, Lcom/novagrab/ui/FeedbackActivity;->auth()Ljava/lang/String;

    move-result-object p1

    .line 80
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 81
    iget-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->keyToggle:Landroid/widget/TextView;

    const-string v0, "\u90ae\u4ef6\u6388\u6743\u7801 \u00b7 \u5df2\u4fdd\u5b58\uff08\u70b9\u5f00\u53ef\u6362\uff09"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 84
    :cond_0
    const p1, 0x7f03005a

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/FeedbackActivity$1;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/FeedbackActivity$1;-><init>(Lcom/novagrab/ui/FeedbackActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    iget-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->keyToggle:Landroid/widget/TextView;

    new-instance v0, Lcom/novagrab/ui/FeedbackActivity$2;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/FeedbackActivity$2;-><init>(Lcom/novagrab/ui/FeedbackActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    const p1, 0x7f030065

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/FeedbackActivity$3;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/FeedbackActivity$3;-><init>(Lcom/novagrab/ui/FeedbackActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    iget-object p1, p0, Lcom/novagrab/ui/FeedbackActivity;->send:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/FeedbackActivity$4;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/FeedbackActivity$4;-><init>(Lcom/novagrab/ui/FeedbackActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    const p1, 0x7f03005e

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/FeedbackActivity$5;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/FeedbackActivity$5;-><init>(Lcom/novagrab/ui/FeedbackActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    const p1, 0x7f03005f

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/FeedbackActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/FeedbackActivity$6;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/FeedbackActivity$6;-><init>(Lcom/novagrab/ui/FeedbackActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {p0}, Lcom/novagrab/ui/FbClean;->apply(Landroid/app/Activity;)V

    .line 110
    return-void
.end method
