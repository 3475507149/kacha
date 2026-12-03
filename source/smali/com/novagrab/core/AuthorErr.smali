.class public final Lcom/novagrab/core/AuthorErr;
.super Ljava/lang/Object;
.source "AuthorErr.java"


# static fields
.field public static final MID_MISSING:Ljava/lang/String; = "\u6ca1\u80fd\u4ece\u89e3\u6790\u7ed3\u679c\u91cc\u53d6\u5230\u4f5c\u8005 UID"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static explain(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    .line 10
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\uff08"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\uff09"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-nez p0, :cond_2

    .line 11
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u672a\u77e5\u5931\u8d25"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 12
    :cond_2
    sget-object v1, Lcom/novagrab/core/AuthorErr$1;->$SwitchMap$com$novagrab$core$ErrorKind:[I

    invoke-virtual {p0}, Lcom/novagrab/core/ErrorKind;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 35
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/novagrab/core/ErrorKind;->title:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 33
    :pswitch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u63a5\u53e3\u7ed3\u6784\u53d8\u4e86"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u7a7a\u95f4\u63a5\u53e3\u5b57\u6bb5\u548c\u89e3\u6790\u5668\u9884\u671f\u4e0d\u7b26\uff0c\u9700\u8981\u66f4\u65b0\u89e3\u6790\u903b\u8f91\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 31
    :pswitch_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u88ab\u62d2\u7edd\uff1aHTTP 403"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u591a\u534a\u662f\u9632\u76d7\u94fe\u6216\u98ce\u63a7\uff0c\u6362\u7f51\u7edc\u6216\u7a0d\u540e\u91cd\u8bd5\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 29
    :pswitch_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u63a5\u53e3\u8bf4\u6ca1\u6709\u8fd9\u4e2a\u4f5c\u8005"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\nUID \u53ef\u80fd\u88ab\u6ce8\u9500\u6216\u586b\u9519\uff0c\u53ef\u7528\u4e0a\u9762\u7684\u8bca\u65ad\u884c\u6838\u5bf9\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 27
    :pswitch_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u9700\u8981\u767b\u5f55\u6001"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u5230\u8bbe\u7f6e\u91cc\u767b\u5f55 B\u7ad9 \u540e\u91cd\u8bd5\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_4
    const-string p0, "412"

    .line 18
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "\u88ab\u98ce\u63a7\u62e6\u622a\uff1aHTTP 412\n\u8fd9\u662f B\u7ad9 \u5bf9\u7a7a\u95f4\u63a5\u53e3\u7684\u62e6\u622a\uff0c\u4e0d\u662f\u4f5c\u8005\u4e0d\u5b58\u5728\uff0c\u4e5f\u4e0d\u662f\u94fe\u63a5\u9519\u4e86\u3002\u5df2\u767b\u5f55\u72b6\u6001\u4e0b\u91cd\u8bd5\u901a\u5e38\u80fd\u8fc7\u3002"

    return-object p0

    :cond_3
    const-string p0, "-352"

    .line 22
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "\u98ce\u63a7\u6821\u9a8c\u5931\u8d25\uff1acode -352\n\u63a5\u53e3\u8981\u6c42\u66f4\u5b8c\u6574\u7684\u6d4f\u89c8\u5668\u6307\u7eb9\uff0c\u767b\u5f55\u540e\u91cd\u8bd5\u901a\u5e38\u80fd\u8fc7\u3002"

    return-object p0

    .line 25
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u88ab\u98ce\u63a7\u62e6\u622a"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u8fd9\u4e0d\u662f\u4f5c\u8005\u4e0d\u5b58\u5728\uff1b\u767b\u5f55\u540e\u518d\u8bd5\uff0c\u6216\u7528\u4e0b\u9762\u7684\u6d4f\u89c8\u5668\u5165\u53e3\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 16
    :pswitch_5
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u8bf7\u6c42\u8d85\u65f6"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u670d\u52a1\u5668\u6ca1\u5728\u65f6\u9650\u5185\u56de\u5e94\uff0c\u7a0d\u540e\u91cd\u8bd5\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 14
    :pswitch_6
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u7f51\u7edc\u5931\u8d25"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n\u8fde\u4e0d\u4e0a B\u7ad9 \u7684\u7a7a\u95f4\u63a5\u53e3\uff0c\u68c0\u67e5\u7f51\u7edc\u540e\u91cd\u8bd5\u3002"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
