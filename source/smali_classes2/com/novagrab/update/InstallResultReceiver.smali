.class public Lcom/novagrab/update/InstallResultReceiver;
.super Landroid/content/BroadcastReceiver;
.source "InstallResultReceiver.java"


# static fields
.field public static final ACTION:Ljava/lang/String; = "com.novagrab.update.INSTALL_RESULT"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    const-string p0, "android.content.pm.extra.STATUS"

    const/4 v0, -0x1

    .line 14
    invoke-virtual {p2, p0, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    const-string v1, "android.content.pm.extra.STATUS_MESSAGE"

    .line 15
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    if-nez p0, :cond_0

    const-string p0, "\u66f4\u65b0\u5df2\u5b89\u88c5\uff0c\u91cd\u65b0\u6253\u5f00\u5c31\u751f\u6548"

    .line 17
    invoke-static {p1, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_0
    if-eq p0, v0, :cond_4

    if-nez p2, :cond_1

    .line 19
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u72b6\u6001 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const-string p2, "\u5df2\u53d6\u6d88\u5b89\u88c5"

    :cond_2
    const/4 v0, 0x7

    if-ne p0, v0, :cond_3

    const-string p2, "\u5b89\u88c5\u5305\u4e0e\u5f53\u524d\u7248\u672c\u7b7e\u540d\u4e0d\u4e00\u81f4\uff0c\u8bf7\u5148\u5378\u8f7d\u65e7\u7248\u518d\u88c5"

    .line 22
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u66f4\u65b0\u672a\u5b8c\u6210\uff1a"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_4
    :goto_0
    return-void
.end method
