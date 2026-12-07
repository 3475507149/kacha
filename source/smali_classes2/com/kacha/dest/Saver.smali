.class public final Lcom/kacha/dest/Saver;
.super Ljava/lang/Object;
.source "Saver.java"


# static fields
.field private static final PREFS:Ljava/lang/String; = "kacha_dest"

.field public static final REQ:I = 0x2261


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 21
    invoke-static {p0}, Lcom/kacha/dest/Saver;->mime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/net/Uri;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    invoke-static {p0, p1, p2}, Lcom/kacha/dest/Saver;->copy(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/net/Uri;)V

    return-void
.end method

.method static brief(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 3

    .line 233
    if-nez p0, :cond_5

    .line 234
    const-string p0, "\u672a\u77e5\u9519\u8bef"

    return-object p0

    .line 236
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 237
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 238
    if-eqz p0, :cond_30

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_30

    .line 239
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 241
    :cond_30
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 v1, 0x50

    if-le p0, v1, :cond_3d

    const/4 p0, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_3d
    return-object v0
.end method

.method public static clear(Landroid/content/Context;)V
    .registers 2

    .line 43
    invoke-static {p0}, Lcom/kacha/dest/Saver;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "tree"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "label"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    return-void
.end method

.method private static copy(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/net/Uri;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 175
    nop

    .line 176
    nop

    .line 178
    const/4 v0, 0x0

    :try_start_3
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_45

    .line 179
    if-eqz p1, :cond_3d

    .line 182
    :try_start_9
    const-string v1, "w"

    invoke-virtual {p0, p2, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v0

    .line 183
    if-eqz v0, :cond_33

    .line 186
    const/high16 p0, 0x10000

    new-array p0, p0, [B

    .line 188
    :goto_15
    invoke-virtual {p1, p0}, Ljava/io/InputStream;->read([B)I

    move-result p2

    if-lez p2, :cond_20

    .line 189
    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_15

    .line 191
    :cond_20
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_23
    .catchall {:try_start_9 .. :try_end_23} :catchall_3b

    .line 193
    if-eqz v0, :cond_2a

    .line 195
    :try_start_25
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    .line 197
    goto :goto_2a

    .line 196
    :catchall_29
    move-exception p0

    .line 199
    :cond_2a
    :goto_2a
    if-eqz p1, :cond_32

    .line 201
    :try_start_2c
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    .line 203
    :goto_2f
    goto :goto_32

    .line 202
    :catchall_30
    move-exception p0

    goto :goto_2f

    .line 206
    :cond_32
    :goto_32
    return-void

    .line 184
    :cond_33
    :try_start_33
    new-instance p0, Ljava/io/IOException;

    const-string p2, "\u5199\u4e0d\u8fdb\u76ee\u6807\u76ee\u5f55"

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 193
    :catchall_3b
    move-exception p0

    goto :goto_47

    .line 180
    :cond_3d
    new-instance p0, Ljava/io/IOException;

    const-string p2, "\u8bfb\u4e0d\u5230\u4e0b\u8f7d\u597d\u7684\u6587\u4ef6"

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_45
    .catchall {:try_start_33 .. :try_end_45} :catchall_3b

    .line 193
    :catchall_45
    move-exception p0

    move-object p1, v0

    :goto_47
    if-eqz v0, :cond_4e

    .line 195
    :try_start_49
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_4d

    .line 197
    goto :goto_4e

    .line 196
    :catchall_4d
    move-exception p2

    .line 199
    :cond_4e
    :goto_4e
    if-eqz p1, :cond_55

    .line 201
    :try_start_50
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_54

    .line 203
    goto :goto_55

    .line 202
    :catchall_54
    move-exception p1

    .line 205
    :cond_55
    :goto_55
    throw p0
.end method

.method public static donePrefix(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 54
    invoke-static {p0}, Lcom/kacha/dest/Saver;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 55
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string p0, "\u5df2\u4fdd\u5b58\u5230 Download/Kacha/"

    goto :goto_26

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u590d\u5236\u5230 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_26
    return-object p0
.end method

.method public static label(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 35
    invoke-static {p0}, Lcom/kacha/dest/Saver;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "label"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static mime(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 209
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 210
    const-string v0, ".mp3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 211
    const-string p0, "audio/mpeg"

    return-object p0

    .line 213
    :cond_f
    const-string v0, ".m4a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 214
    const-string p0, "audio/mp4"

    return-object p0

    .line 216
    :cond_1a
    const-string v0, ".flac"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 217
    const-string p0, "audio/flac"

    return-object p0

    .line 219
    :cond_25
    const-string v0, ".wav"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_30

    .line 220
    const-string p0, "audio/wav"

    return-object p0

    .line 222
    :cond_30
    const-string p0, "video/mp4"

    return-object p0
.end method

.method public static onDone(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 11

    .line 128
    invoke-static {p0}, Lcom/kacha/dest/Saver;->tree(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 129
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3d

    if-eqz p1, :cond_3d

    if-eqz p2, :cond_3d

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_3d

    .line 132
    :cond_15
    invoke-static {p0}, Lcom/kacha/dest/Saver;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 133
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3c

    const-string v0, "Download/Kacha"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_3c

    .line 137
    :cond_28
    new-instance v6, Ljava/lang/Thread;

    new-instance v7, Lcom/kacha/dest/Saver$1;

    move-object v0, v7

    move-object v2, p0

    move-object v3, p2

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/kacha/dest/Saver$1;-><init>(Ljava/lang/String;Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V

    const-string p0, "kacha-dest"

    invoke-direct {v6, v7, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 171
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 172
    return-void

    .line 135
    :cond_3c
    :goto_3c
    return-void

    .line 130
    :cond_3d
    :goto_3d
    return-void
.end method

.method public static onResult(Landroid/app/Activity;IILandroid/content/Intent;)Z
    .registers 6

    .line 73
    const/16 v0, 0x2261

    if-eq p1, v0, :cond_6

    .line 74
    const/4 p0, 0x0

    return p0

    .line 76
    :cond_6
    const/4 p1, -0x1

    const/4 v0, 0x1

    if-ne p2, p1, :cond_60

    if-eqz p3, :cond_60

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_13

    goto :goto_60

    .line 79
    :cond_13
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 81
    :try_start_17
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const/4 p3, 0x3

    invoke-virtual {p2, p1, p3}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_1f
    .catchall {:try_start_17 .. :try_end_1f} :catchall_20

    .line 86
    goto :goto_21

    .line 84
    :catchall_20
    move-exception p2

    .line 87
    :goto_21
    invoke-static {p1}, Lcom/kacha/dest/Saver;->pathLabel(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    .line 88
    invoke-static {p0}, Lcom/kacha/dest/Saver;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v1, "tree"

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "label"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 89
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u4ee5\u540e\u5b58\u5230 "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/kacha/dest/Saver;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 90
    invoke-static {p0}, Lcom/kacha/dest/Saver;->refresh(Landroid/app/Activity;)V

    .line 91
    return v0

    .line 77
    :cond_60
    :goto_60
    return v0
.end method

.method static pathLabel(Landroid/net/Uri;)Ljava/lang/String;
    .registers 4

    .line 108
    const-string v0, "\u9009\u4e2d\u7684\u6587\u4ef6\u5939"

    :try_start_2
    invoke-static {p0}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    .line 109
    if-nez p0, :cond_9

    .line 110
    return-object v0

    .line 112
    :cond_9
    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 113
    if-ltz v1, :cond_18

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_19

    :cond_18
    move-object v1, p0

    .line 114
    :goto_19
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 115
    const-string v1, "primary"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_29

    const-string p0, "\u5185\u90e8\u5b58\u50a8"
    :try_end_29
    .catchall {:try_start_2 .. :try_end_29} :catchall_2b

    :cond_29
    return-object p0

    .line 117
    :cond_2a
    return-object v1

    .line 118
    :catchall_2b
    move-exception p0

    .line 119
    return-object v0
.end method

.method public static pick(Landroid/app/Activity;)V
    .registers 4

    .line 61
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 62
    const/16 v1, 0x43

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 65
    const/16 v1, 0x2261

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    .line 68
    goto :goto_2d

    .line 66
    :catchall_12
    move-exception v0

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6253\u4e0d\u5f00\u6587\u4ef6\u7ba1\u7406\u5668\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/kacha/dest/Saver;->brief(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/kacha/dest/Saver;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 69
    :goto_2d
    return-void
.end method

.method public static prefix(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 48
    invoke-static {p0}, Lcom/kacha/dest/Saver;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 49
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string p0, "\u5c06\u4fdd\u5b58\u5230 Download/Kacha/"

    goto :goto_26

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5c06\u4fdd\u5b58\u5230 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_26
    return-object p0
.end method

.method static refresh(Landroid/app/Activity;)V
    .registers 5

    .line 97
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "updateSavePath"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 98
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 99
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 101
    goto :goto_18

    .line 100
    :catchall_17
    move-exception v0

    .line 102
    :goto_18
    invoke-static {p0}, Lcom/kacha/dest/Hook;->attach(Landroid/app/Activity;)V

    .line 103
    return-void
.end method

.method static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 30
    const-string v0, "kacha_dest"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 227
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 229
    goto :goto_a

    .line 228
    :catchall_9
    move-exception p0

    .line 230
    :goto_a
    return-void
.end method

.method public static tree(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 39
    invoke-static {p0}, Lcom/kacha/dest/Saver;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "tree"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
