.class public final Lcom/novagrab/CrashFile;
.super Ljava/lang/Object;
.source "CrashFile.java"


# static fields
.field private static final DIR:Ljava/lang/String; = "/sdcard/Download/DSH-Go"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    return-void
.end method

.method private static append(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 21
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Download/DSH-Go"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 22
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_10

    .line 23
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 25
    :cond_10
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 26
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x80000

    cmp-long p0, v2, v4

    if-lez p0, :cond_23

    .line 27
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 29
    :cond_23
    new-instance p0, Ljava/io/FileOutputStream;

    const/4 v0, 0x1

    invoke-direct {p0, v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 31
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V

    .line 32
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_59
    .catchall {:try_start_0 .. :try_end_59} :catchall_5a

    .line 34
    goto :goto_5b

    .line 33
    :catchall_5a
    move-exception p0

    .line 35
    :goto_5b
    return-void
.end method

.method public static dump(Ljava/lang/String;)V
    .registers 2

    .line 16
    const-string v0, "kacha-crash.txt"

    invoke-static {v0, p0}, Lcom/novagrab/CrashFile;->append(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    return-void
.end method

.method public static mirror(Landroid/content/Context;)V
    .registers 7

    .line 40
    :try_start_0
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string v1, "diag.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 41
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_13

    .line 42
    return-void

    .line 44
    :cond_13
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 45
    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-gtz p0, :cond_1e

    .line 46
    return-void

    .line 48
    :cond_1e
    const-wide/32 v3, 0x64000

    cmp-long p0, v1, v3

    if-lez p0, :cond_26

    move-wide v1, v3

    :cond_26
    long-to-int p0, v1

    new-array v1, p0, [B

    .line 49
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 50
    const/4 v0, 0x0

    move v3, v0

    .line 51
    :goto_30
    if-ge v3, p0, :cond_3d

    .line 52
    sub-int v4, p0, v3

    invoke-virtual {v2, v1, v3, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4

    .line 53
    if-gtz v4, :cond_3b

    .line 54
    goto :goto_3d

    .line 56
    :cond_3b
    add-int/2addr v3, v4

    .line 57
    goto :goto_30

    .line 58
    :cond_3d
    :goto_3d
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 59
    new-instance p0, Ljava/io/File;

    const-string v2, "/sdcard/Download/DSH-Go"

    invoke-direct {p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 60
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_50

    .line 61
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 63
    :cond_50
    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v4, Ljava/io/File;

    const-string v5, "kacha-diag.txt"

    invoke-direct {v4, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 64
    invoke-virtual {v2, v1, v0, v3}, Ljava/io/FileOutputStream;->write([BII)V

    .line 65
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    .line 66
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_65
    .catchall {:try_start_0 .. :try_end_65} :catchall_66

    .line 68
    goto :goto_67

    .line 67
    :catchall_66
    move-exception p0

    .line 69
    :goto_67
    return-void
.end method
