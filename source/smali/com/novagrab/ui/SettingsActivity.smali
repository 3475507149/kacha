.class public Lcom/novagrab/ui/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# static fields
.field private static final CLIP_SECONDS:I = 0x3c


# instance fields
.field private btnClearClip:Landroid/widget/Button;

.field private btnClearInput:Landroid/widget/Button;

.field private btnCopy:Landroid/widget/Button;

.field private btnLogin:Landroid/widget/Button;

.field private btnLogout:Landroid/widget/Button;

.field private btnSaveManual:Landroid/widget/Button;

.field private btnShow:Landroid/widget/Button;

.field private clipHint:Landroid/widget/TextView;

.field private copiedValue:Ljava/lang/String;

.field private detail:Landroid/widget/TextView;

.field private final handler:Landroid/os/Handler;

.field private leftSeconds:I

.field private logoutHint:Landroid/widget/TextView;

.field private manualBox:Landroid/widget/LinearLayout;

.field private manualHint:Landroid/widget/TextView;

.field private manualInput:Landroid/widget/EditText;

.field private manualOpen:Z

.field private manualToggle:Landroid/widget/TextView;

.field private manualVisible:Z

.field private state:Landroid/widget/TextView;

.field private final ticker:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 33
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->handler:Landroid/os/Handler;

    .line 40
    new-instance v0, Lcom/novagrab/ui/SettingsActivity$1;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/SettingsActivity$1;-><init>(Lcom/novagrab/ui/SettingsActivity;)V

    iput-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->ticker:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/SettingsActivity;)Ljava/lang/String;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->copiedValue:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/novagrab/ui/SettingsActivity;)I
    .locals 0

    .line 23
    iget p0, p0, Lcom/novagrab/ui/SettingsActivity;->leftSeconds:I

    return p0
.end method

.method static synthetic access$1000(Lcom/novagrab/ui/SettingsActivity;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->saveManual()V

    return-void
.end method

.method static synthetic access$110(Lcom/novagrab/ui/SettingsActivity;)I
    .locals 2

    .line 23
    iget v0, p0, Lcom/novagrab/ui/SettingsActivity;->leftSeconds:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Lcom/novagrab/ui/SettingsActivity;->leftSeconds:I

    return v0
.end method

.method static synthetic access$1100(Lcom/novagrab/ui/SettingsActivity;)Landroid/widget/EditText;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->manualInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/novagrab/ui/SettingsActivity;)Landroid/widget/TextView;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->manualHint:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/novagrab/ui/SettingsActivity;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->refresh()V

    return-void
.end method

.method static synthetic access$200(Lcom/novagrab/ui/SettingsActivity;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->autoClearClipboard()V

    return-void
.end method

.method static synthetic access$300(Lcom/novagrab/ui/SettingsActivity;)Landroid/widget/TextView;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->clipHint:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/novagrab/ui/SettingsActivity;)Landroid/os/Handler;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/novagrab/ui/SettingsActivity;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->confirmLogout()V

    return-void
.end method

.method static synthetic access$600(Lcom/novagrab/ui/SettingsActivity;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->copySessdata()V

    return-void
.end method

.method static synthetic access$700(Lcom/novagrab/ui/SettingsActivity;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->clearClipboardNow()V

    return-void
.end method

.method static synthetic access$800(Lcom/novagrab/ui/SettingsActivity;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->toggleManual()V

    return-void
.end method

.method static synthetic access$900(Lcom/novagrab/ui/SettingsActivity;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->toggleVisible()V

    return-void
.end method

.method private autoClearClipboard()V
    .locals 4

    const-string v0, "clipboard"

    .line 149
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 151
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 152
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-lez v2, :cond_0

    .line 153
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 154
    iget-object v3, p0, Lcom/novagrab/ui/SettingsActivity;->copiedValue:Ljava/lang/String;

    if-eqz v3, :cond_0

    invoke-virtual {v3, v2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    .line 156
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->clearPrimaryClip()V

    :cond_1
    const/4 v0, 0x0

    .line 157
    iput-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->copiedValue:Ljava/lang/String;

    .line 158
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/novagrab/ui/SettingsActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 159
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->btnClearClip:Landroid/widget/Button;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setVisibility(I)V

    .line 160
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->clipHint:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    const-string v0, "\uff08\u6e05\u6389\u7684\u5c31\u662f\u521a\u624d\u90a3\u4efd SESSDATA\uff09\u3002"

    goto :goto_0

    :cond_2
    const-string v0, "\uff1b\u671f\u95f4\u4f60\u590d\u5236\u8fc7\u522b\u7684\u5185\u5bb9\uff0c\u90a3\u4efd\u6ca1\u52a8\u3002"

    :goto_0
    const-string v1, "60 \u79d2\u5230\u4e86\uff0c\u526a\u8d34\u677f\u5df2\u81ea\u52a8\u6e05\u7a7a"

    .line 161
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 160
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private clearClipboardNow()V
    .locals 2

    const-string v0, "clipboard"

    .line 165
    invoke-virtual {p0, v0}, Lcom/novagrab/ui/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_0

    .line 166
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->clearPrimaryClip()V

    :cond_0
    const/4 v0, 0x0

    .line 167
    iput-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->copiedValue:Ljava/lang/String;

    .line 168
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/SettingsActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 169
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->btnClearClip:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 170
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->clipHint:Landroid/widget/TextView;

    const-string v0, "\u526a\u8d34\u677f\u5df2\u6e05\u7a7a\u3002\u9700\u8981\u518d\u590d\u5236\u5c31\u70b9\u300c\u590d\u5236 SESSDATA\u300d\u3002"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private confirmLogout()V
    .locals 4

    .line 206
    invoke-static {p0}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object v0

    .line 207
    invoke-virtual {v0}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "\u5f53\u524d\u672a\u767b\u5f55"

    .line 208
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 211
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u9000\u51fa\u767b\u5f55\uff1f"

    .line 212
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u4f1a\u6e05\u6389\u672c\u673a\u4fdd\u5b58\u7684 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 213
    invoke-virtual {v0}, Lcom/novagrab/core/Creds;->maskedSessdata()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u7b49\u4e09\u6761 cookie\uff0c\u4ee5\u53ca WebView \u91cc\u7684\u767b\u5f55\u72b6\u6001\u3002\n\u6e05\u9664\u540e\u89e3\u6790\u7acb\u523b\u56de\u5230\u8bbf\u5ba2\u6863\u4f4d\uff0c\u968f\u65f6\u53ef\u4ee5\u518d\u767b\u5f55\u3002"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/SettingsActivity$10;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/SettingsActivity$10;-><init>(Lcom/novagrab/ui/SettingsActivity;)V

    const-string p0, "\u9000\u51fa\u767b\u5f55"

    .line 215
    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 222
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 223
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private copySessdata()V
    .locals 3

    .line 126
    invoke-static {p0}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object v0

    .line 127
    invoke-virtual {v0}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "\u8fd8\u6ca1\u6709\u767b\u5f55\uff0c\u6ca1\u6709\u53ef\u590d\u5236\u7684 SESSDATA"

    .line 128
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v1, "clipboard"

    .line 131
    invoke-virtual {p0, v1}, Lcom/novagrab/ui/SettingsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    if-nez v1, :cond_1

    const-string v0, "\u8fd9\u53f0\u8bbe\u5907\u6ca1\u6709\u53ef\u7528\u7684\u526a\u8d34\u677f"

    .line 133
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 136
    :cond_1
    invoke-virtual {v0}, Lcom/novagrab/core/Creds;->clipboardPayload()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->copiedValue:Ljava/lang/String;

    const-string v2, "SESSDATA"

    .line 137
    invoke-static {v2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string v0, "\u5df2\u590d\u5236\uff0c\u522b\u5916\u4f20"

    .line 138
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    const/16 v0, 0x3c

    .line 139
    iput v0, p0, Lcom/novagrab/ui/SettingsActivity;->leftSeconds:I

    .line 140
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->btnClearClip:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 141
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->clipHint:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u526a\u8d34\u677f\u91cc\u73b0\u5728\u662f\u5b8c\u6574 SESSDATA\uff0c\u522b\u5916\u4f20\u3002"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/novagrab/ui/SettingsActivity;->leftSeconds:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u79d2\u540e\u81ea\u52a8\u6e05\u7a7a\uff0c\u4e5f\u53ef\u4ee5\u70b9\u4e0a\u9762\u7684\u300c\u6e05\u7a7a\u526a\u8d34\u677f\u300d\u7acb\u523b\u6e05\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/SettingsActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 144
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->ticker:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private refresh()V
    .locals 4

    .line 227
    invoke-static {p0}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/novagrab/net/CredStore;->creds()Lcom/novagrab/core/Creds;

    move-result-object v0

    .line 228
    invoke-virtual {v0}, Lcom/novagrab/core/Creds;->hasSessdata()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 229
    iget-object v1, p0, Lcom/novagrab/ui/SettingsActivity;->state:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/novagrab/core/Creds;->hasUserId()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5df2\u767b\u5f55 \u00b7 UID "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/novagrab/core/Creds;->dedeUserId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, "\u5df2\u767b\u5f55\uff08\u624b\u586b SESSDATA\uff09"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 230
    iget-object v1, p0, Lcom/novagrab/ui/SettingsActivity;->detail:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SESSDATA "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/novagrab/core/Creds;->maskedSessdata()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    iget-object v0, v0, Lcom/novagrab/core/Creds;->biliJct:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ""

    goto :goto_1

    :cond_1
    const-string v0, " \u00b7 bili_jct \u5df2\u4fdd\u5b58"

    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u89e3\u6790\u3001\u64ad\u653e\u3001\u4e0b\u8f7d\u90fd\u4f1a\u5e26\u4e0a\u8fd9\u4efd\u51ed\u8bc1\u3002\u754c\u9762\u53ea\u663e\u793a\u63a9\u7801\uff1b\u8981\u770b\u5b8c\u6574\u503c\u53ea\u80fd\u70b9\u300c\u590d\u5236 SESSDATA\u300d\u3002"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 230
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 233
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->btnLogin:Landroid/widget/Button;

    const-string v1, "\u91cd\u65b0\u767b\u5f55"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 234
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->btnLogout:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 235
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->btnCopy:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 236
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->logoutHint:Landroid/widget/TextView;

    const-string v0, "\u9000\u51fa\u767b\u5f55\u4f1a\u540c\u65f6\u6e05\u6389\u4e09\u6761 cookie \u548c WebView \u91cc\u7559\u4e0b\u7684\u767b\u5f55\u72b6\u6001\uff1b\u4e0d\u767b\u5f55\u4e5f\u80fd\u7528\uff0c\u53ea\u662f\u62ff\u4e0d\u5230\u767b\u5f55\u540e\u624d\u7ed9\u7684\u6e05\u6670\u5ea6\u6863\u4f4d\u3002"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 238
    :cond_2
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->state:Landroid/widget/TextView;

    const-string v1, "\u672a\u767b\u5f55\uff08\u8bbf\u5ba2\u6863\u4f4d\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->detail:Landroid/widget/TextView;

    const-string v1, "\u73b0\u5728\u7528\u7684\u662f\u8bbf\u5ba2\u8eab\u4efd\uff1aB\u7ad9 \u53ea\u4e0b\u53d1\u8bbf\u5ba2\u80fd\u770b\u7684\u6863\u4f4d\uff08\u5b9e\u6d4b 480P/360P\uff0c\u5916\u52a0 720P \u5355\u6587\u4ef6\uff09\u3002\n\u767b\u5f55\u540e\u624d\u4f1a\u51fa\u73b0\u8d26\u53f7\u672c\u6765\u5c31\u80fd\u770b\u7684\u9ad8\u6e05\u6863\u4f4d\uff1b1080P \u4ee5\u4e0a\u4e0e\u4f1a\u5458\u5185\u5bb9\u4e0d\u505a\u7ed5\u8fc7\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->btnLogin:Landroid/widget/Button;

    const-string v1, "\u767b\u5f55 B\u7ad9"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 242
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->btnLogout:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 243
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->btnCopy:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 244
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->logoutHint:Landroid/widget/TextView;

    const-string v0, "\u8fd8\u6ca1\u6709\u767b\u5f55\uff0c\u6240\u4ee5\u6ca1\u6709\u53ef\u6e05\u9664\u7684\u51ed\u8bc1\u3002"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-void
.end method

.method private saveManual()V
    .locals 4

    .line 192
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->manualInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/core/Creds;->checkSessdata(Ljava/lang/String;)Lcom/novagrab/core/Creds$SessCheck;

    move-result-object v0

    .line 193
    iget-boolean v1, v0, Lcom/novagrab/core/Creds$SessCheck;->ok:Z

    if-nez v1, :cond_0

    .line 194
    iget-object p0, p0, Lcom/novagrab/ui/SettingsActivity;->manualHint:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6ca1\u6709\u4fdd\u5b58\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/novagrab/core/Creds$SessCheck;->reason:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 197
    :cond_0
    invoke-static {p0}, Lcom/novagrab/net/CredStore;->get(Landroid/content/Context;)Lcom/novagrab/net/CredStore;

    move-result-object v1

    iget-object v2, v0, Lcom/novagrab/core/Creds$SessCheck;->value:Ljava/lang/String;

    invoke-static {v2}, Lcom/novagrab/core/Creds;->manual(Ljava/lang/String;)Lcom/novagrab/core/Creds;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/novagrab/net/CredStore;->save(Lcom/novagrab/core/Creds;)V

    .line 198
    iget-object v1, p0, Lcom/novagrab/ui/SettingsActivity;->manualInput:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 199
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->refresh()V

    .line 200
    iget-object v1, p0, Lcom/novagrab/ui/SettingsActivity;->manualHint:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5df2\u4fdd\u5b58\uff08\u63a9\u7801 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lcom/novagrab/core/Creds$SessCheck;->value:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/core/Creds;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09\uff0c\u7acb\u523b\u53ef\u7528\u4e8e\u89e3\u6790\u3002\u624b\u586b\u53ea\u5e26 SESSDATA\uff0c\u539f\u6765\u7684 UID \u4e0e bili_jct \u5df2\u6e05\u7a7a\uff0c\u663e\u793a\u4e3a\u672a\u767b\u5f55 UID\uff1b\u8981\u5b8c\u6574\u767b\u5f55\u6001\u8bf7\u7528\u300c\u767b\u5f55 B\u7ad9\u300d\u3002"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v0, "\u5df2\u4fdd\u5b58\uff0c\u53ef\u4ee5\u7528\u4e8e\u89e3\u6790\u4e86"

    .line 202
    invoke-static {p0, v0}, Lcom/novagrab/ui/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private toggleManual()V
    .locals 2

    .line 176
    iget-boolean v0, p0, Lcom/novagrab/ui/SettingsActivity;->manualOpen:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/novagrab/ui/SettingsActivity;->manualOpen:Z

    .line 177
    iget-object v1, p0, Lcom/novagrab/ui/SettingsActivity;->manualBox:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 178
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->manualToggle:Landroid/widget/TextView;

    iget-boolean p0, p0, Lcom/novagrab/ui/SettingsActivity;->manualOpen:Z

    if-eqz p0, :cond_1

    const-string p0, "\u624b\u52a8\u586b\u5199 SESSDATA\uff08\u6536\u8d77\uff09"

    goto :goto_1

    :cond_1
    const-string p0, "\u624b\u52a8\u586b\u5199 SESSDATA\uff08\u70b9\u5f00\uff09"

    :goto_1
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private toggleVisible()V
    .locals 3

    .line 182
    iget-boolean v0, p0, Lcom/novagrab/ui/SettingsActivity;->manualVisible:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/novagrab/ui/SettingsActivity;->manualVisible:Z

    .line 183
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->manualInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getSelectionEnd()I

    move-result v0

    .line 184
    iget-object v1, p0, Lcom/novagrab/ui/SettingsActivity;->manualInput:Landroid/widget/EditText;

    iget-boolean v2, p0, Lcom/novagrab/ui/SettingsActivity;->manualVisible:Z

    if-eqz v2, :cond_0

    const/16 v2, 0x91

    goto :goto_0

    :cond_0
    const/16 v2, 0x81

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 187
    iget-object v1, p0, Lcom/novagrab/ui/SettingsActivity;->manualInput:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 188
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->btnShow:Landroid/widget/Button;

    iget-boolean p0, p0, Lcom/novagrab/ui/SettingsActivity;->manualVisible:Z

    if-eqz p0, :cond_1

    const-string p0, "\u9690\u85cf"

    goto :goto_1

    :cond_1
    const-string p0, "\u663e\u793a"

    :goto_1
    invoke-virtual {v0, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 119
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 120
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->refresh()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 55
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f040006

    .line 56
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->setContentView(I)V

    const p1, 0x7f030043

    .line 57
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->state:Landroid/widget/TextView;

    const p1, 0x7f030029

    .line 58
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->detail:Landroid/widget/TextView;

    const p1, 0x7f03002f

    .line 59
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->logoutHint:Landroid/widget/TextView;

    const p1, 0x7f030021

    .line 60
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->clipHint:Landroid/widget/TextView;

    const p1, 0x7f030033

    .line 61
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->manualToggle:Landroid/widget/TextView;

    const p1, 0x7f030031

    .line 62
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->manualHint:Landroid/widget/TextView;

    const p1, 0x7f030030

    .line 63
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->manualBox:Landroid/widget/LinearLayout;

    const p1, 0x7f030032

    .line 64
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->manualInput:Landroid/widget/EditText;

    const p1, 0x7f030016

    .line 65
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnLogin:Landroid/widget/Button;

    const p1, 0x7f030017

    .line 66
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnLogout:Landroid/widget/Button;

    const p1, 0x7f03000f

    .line 67
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnCopy:Landroid/widget/Button;

    const p1, 0x7f03000c

    .line 68
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnClearClip:Landroid/widget/Button;

    const p1, 0x7f030020

    .line 69
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnShow:Landroid/widget/Button;

    const p1, 0x7f03001e

    .line 70
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnSaveManual:Landroid/widget/Button;

    const p1, 0x7f03000d

    .line 71
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/SettingsActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnClearInput:Landroid/widget/Button;

    .line 73
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnLogin:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/SettingsActivity$2;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/SettingsActivity$2;-><init>(Lcom/novagrab/ui/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnLogout:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/SettingsActivity$3;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/SettingsActivity$3;-><init>(Lcom/novagrab/ui/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnCopy:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/SettingsActivity$4;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/SettingsActivity$4;-><init>(Lcom/novagrab/ui/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 84
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnClearClip:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/SettingsActivity$5;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/SettingsActivity$5;-><init>(Lcom/novagrab/ui/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->manualToggle:Landroid/widget/TextView;

    new-instance v0, Lcom/novagrab/ui/SettingsActivity$6;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/SettingsActivity$6;-><init>(Lcom/novagrab/ui/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 93
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnShow:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/SettingsActivity$7;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/SettingsActivity$7;-><init>(Lcom/novagrab/ui/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnSaveManual:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/SettingsActivity$8;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/SettingsActivity$8;-><init>(Lcom/novagrab/ui/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    iget-object p1, p0, Lcom/novagrab/ui/SettingsActivity;->btnClearInput:Landroid/widget/Button;

    new-instance v0, Lcom/novagrab/ui/SettingsActivity$9;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/SettingsActivity$9;-><init>(Lcom/novagrab/ui/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->refresh()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/novagrab/ui/SettingsActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 115
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 109
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 110
    invoke-direct {p0}, Lcom/novagrab/ui/SettingsActivity;->refresh()V

    return-void
.end method
