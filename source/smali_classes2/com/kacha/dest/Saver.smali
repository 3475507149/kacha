.class public final Lcom/kacha/dest/Saver;
.super Ljava/lang/Object;
.source "Saver.java"


# static fields
.field private static final PREFS:Ljava/lang/String; = "kacha_dest"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    return-void
.end method

.method static synthetic access$000(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    invoke-static {p0, p1, p2}, Lcom/kacha/dest/Saver;->copy(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/io/File;)V

    return-void
.end method

.method static brief(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 3

    .line 229
    if-nez p0, :cond_5

    .line 230
    const-string p0, "\u672a\u77e5\u9519\u8bef"

    return-object p0

    .line 232
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 233
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 234
    if-eqz p0, :cond_30

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_30

    .line 235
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

    .line 237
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

    const-string v0, "path"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "label"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    return-void
.end method

.method private static copy(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 161
    invoke-static {p0, p1}, Lcom/kacha/dest/Saver;->realPath(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 162
    if-eqz v0, :cond_20

    .line 163
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 165
    :try_start_b
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {v1, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_1f

    if-eqz v0, :cond_1e

    .line 166
    return-void

    .line 169
    :cond_1e
    goto :goto_20

    .line 168
    :catchall_1f
    move-exception v0

    .line 171
    :cond_20
    :goto_20
    nop

    .line 172
    nop

    .line 174
    const/4 v0, 0x0

    :try_start_23
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_5c

    .line 175
    if-eqz p0, :cond_54

    .line 178
    :try_start_29
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_52

    .line 179
    const/high16 p2, 0x100000

    :try_start_30
    new-array p2, p2, [B

    .line 181
    :goto_32
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_3d

    .line 182
    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_32

    .line 184
    :cond_3d
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_40
    .catchall {:try_start_30 .. :try_end_40} :catchall_4f

    .line 186
    nop

    .line 188
    :try_start_41
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_45

    .line 190
    goto :goto_46

    .line 189
    :catchall_45
    move-exception p1

    .line 192
    :goto_46
    if-eqz p0, :cond_4e

    .line 194
    :try_start_48
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    .line 196
    :goto_4b
    goto :goto_4e

    .line 195
    :catchall_4c
    move-exception p0

    goto :goto_4b

    .line 199
    :cond_4e
    :goto_4e
    return-void

    .line 186
    :catchall_4f
    move-exception p2

    move-object v0, p1

    goto :goto_5e

    :catchall_52
    move-exception p2

    goto :goto_5e

    .line 176
    :cond_54
    :try_start_54
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u8bfb\u4e0d\u5230\u4e0b\u8f7d\u597d\u7684\u6587\u4ef6"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5c
    .catchall {:try_start_54 .. :try_end_5c} :catchall_52

    .line 186
    :catchall_5c
    move-exception p2

    move-object p0, v0

    :goto_5e
    if-eqz v0, :cond_65

    .line 188
    :try_start_60
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_63
    .catchall {:try_start_60 .. :try_end_63} :catchall_64

    .line 190
    goto :goto_65

    .line 189
    :catchall_64
    move-exception p1

    .line 192
    :cond_65
    :goto_65
    if-eqz p0, :cond_6c

    .line 194
    :try_start_67
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_6b

    .line 196
    goto :goto_6c

    .line 195
    :catchall_6b
    move-exception p0

    .line 198
    :cond_6c
    :goto_6c
    throw p2
.end method

.method static defaultDir()Ljava/io/File;
    .registers 3

    .line 47
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/kacha/pick/Picker;->root()Ljava/io/File;

    move-result-object v1

    const-string v2, "Download/Kacha"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static donePrefix(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 66
    invoke-static {p0}, Lcom/kacha/dest/Saver;->isDefault(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 67
    const-string p0, "\u5df2\u4fdd\u5b58\u5230 Download/Kacha/"

    return-object p0

    .line 69
    :cond_9
    invoke-static {p0}, Lcom/kacha/dest/Saver;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u5b58\u5230 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_21

    goto :goto_34

    :cond_21
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/sdcard/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_34
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static isDefault(Landroid/content/Context;)Z
    .registers 2

    .line 51
    invoke-static {p0}, Lcom/kacha/dest/Saver;->path(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 52
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {}, Lcom/kacha/dest/Saver;->defaultDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p0, 0x0

    goto :goto_1c

    :cond_1b
    :goto_1b
    const/4 p0, 0x1

    :goto_1c
    return p0
.end method

.method public static label(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 39
    invoke-static {p0}, Lcom/kacha/dest/Saver;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "label"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static onDone(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;)V
    .registers 6

    .line 104
    if-eqz p1, :cond_2a

    if-eqz p2, :cond_2a

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-static {p0}, Lcom/kacha/dest/Saver;->isDefault(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_2a

    .line 107
    :cond_11
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/kacha/dest/Saver;->path(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 108
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/kacha/dest/Saver$1;

    invoke-direct {v2, v0, p2, p0, p1}, Lcom/kacha/dest/Saver$1;-><init>(Ljava/io/File;Ljava/lang/String;Landroid/app/Activity;Landroid/net/Uri;)V

    const-string p0, "kacha-dest"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 138
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 139
    return-void

    .line 105
    :cond_2a
    :goto_2a
    return-void
.end method

.method public static path(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 34
    invoke-static {p0}, Lcom/kacha/dest/Saver;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "path"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static pick(Landroid/app/Activity;)V
    .registers 1

    .line 85
    invoke-static {p0}, Lcom/kacha/pick/Picker;->open(Landroid/app/Activity;)V

    .line 86
    return-void
.end method

.method public static prefix(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    .line 57
    invoke-static {p0}, Lcom/kacha/dest/Saver;->isDefault(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 58
    const-string p0, "\u5c06\u4fdd\u5b58\u5230 Download/Kacha/"

    return-object p0

    .line 60
    :cond_9
    invoke-static {p0}, Lcom/kacha/dest/Saver;->label(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5c06\u4fdd\u5b58\u5230 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_21

    goto :goto_34

    :cond_21
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/sdcard/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_34
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static realPath(Landroid/content/ContentResolver;Landroid/net/Uri;)Ljava/lang/String;
    .registers 11

    .line 203
    nop

    .line 205
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_3
    new-array v4, v0, [Ljava/lang/String;

    const-string v0, "_data"

    const/4 v8, 0x0

    aput-object v0, v4, v8

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_2f

    .line 206
    if-eqz p0, :cond_29

    :try_start_15
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_29

    .line 207
    invoke-interface {p0, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_15 .. :try_end_1f} :catchall_27

    .line 211
    if-eqz p0, :cond_26

    .line 213
    :try_start_21
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_25

    .line 215
    goto :goto_26

    .line 214
    :catchall_25
    move-exception p0

    .line 207
    :cond_26
    :goto_26
    return-object p1

    .line 209
    :catchall_27
    move-exception p1

    goto :goto_31

    .line 211
    :cond_29
    if-eqz p0, :cond_39

    .line 213
    :try_start_2b
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    goto :goto_36

    .line 209
    :catchall_2f
    move-exception p0

    move-object p0, v1

    .line 211
    :goto_31
    if-eqz p0, :cond_39

    .line 213
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_36
    .catchall {:try_start_2b .. :try_end_36} :catchall_37

    .line 215
    :goto_36
    goto :goto_39

    .line 214
    :catchall_37
    move-exception p0

    goto :goto_36

    .line 218
    :cond_39
    :goto_39
    return-object v1
.end method

.method static refresh(Landroid/app/Activity;)V
    .registers 5

    .line 91
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "updateSavePath"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 92
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 93
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 95
    goto :goto_18

    .line 94
    :catchall_17
    move-exception v0

    .line 96
    :goto_18
    invoke-static {p0}, Lcom/kacha/dest/Hook;->attach(Landroid/app/Activity;)V

    .line 97
    return-void
.end method

.method public static setDir(Landroid/app/Activity;Ljava/io/File;)V
    .registers 6

    .line 75
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 76
    invoke-static {p1}, Lcom/kacha/pick/Picker;->disp(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 77
    const-string v1, "/sdcard/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_18

    :cond_17
    move-object v1, p1

    .line 78
    :goto_18
    invoke-static {p0}, Lcom/kacha/dest/Saver;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "path"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "label"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4ee5\u540e\u5b58\u5230 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/kacha/dest/Saver;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    .line 80
    invoke-static {p0}, Lcom/kacha/dest/Saver;->refresh(Landroid/app/Activity;)V

    .line 81
    return-void
.end method

.method static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 29
    const-string v0, "kacha_dest"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 223
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 225
    goto :goto_a

    .line 224
    :catchall_9
    move-exception p0

    .line 226
    :goto_a
    return-void
.end method

.method static unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 8

    .line 143
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 144
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_c

    .line 145
    return-object v0

    .line 147
    :cond_c
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 148
    if-lez v0, :cond_1a

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    move-object v1, p1

    .line 149
    :goto_1b
    if-lez v0, :cond_22

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_24

    :cond_22
    const-string v0, ""

    .line 150
    :goto_24
    const/4 v2, 0x1

    :goto_25
    const/16 v3, 0x3e8

    if-ge v2, v3, :cond_59

    .line 151
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 152
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_56

    .line 153
    return-object v3

    .line 150
    :cond_56
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 156
    :cond_59
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method
