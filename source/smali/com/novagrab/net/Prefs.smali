.class public final Lcom/novagrab/net/Prefs;
.super Ljava/lang/Object;
.source "Prefs.java"


# static fields
.field private static final FILE:Ljava/lang/String; = "novagrab"

.field private static final K_BUVID:Ljava/lang/String; = "buvid3"

.field private static final K_RECENT:Ljava/lang/String; = "recent"

.field private static inst:Lcom/novagrab/net/Prefs;


# instance fields
.field private final sp:Landroid/content/SharedPreferences;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "novagrab"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/net/Prefs;->sp:Landroid/content/SharedPreferences;

    return-void
.end method

.method public static declared-synchronized get(Landroid/content/Context;)Lcom/novagrab/net/Prefs;
    .locals 2

    const-class v0, Lcom/novagrab/net/Prefs;

    monitor-enter v0

    .line 23
    :try_start_0
    sget-object v1, Lcom/novagrab/net/Prefs;->inst:Lcom/novagrab/net/Prefs;

    if-nez v1, :cond_0

    new-instance v1, Lcom/novagrab/net/Prefs;

    invoke-direct {v1, p0}, Lcom/novagrab/net/Prefs;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/novagrab/net/Prefs;->inst:Lcom/novagrab/net/Prefs;

    .line 24
    :cond_0
    sget-object p0, Lcom/novagrab/net/Prefs;->inst:Lcom/novagrab/net/Prefs;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public buvid()Ljava/lang/String;
    .locals 3

    .line 29
    iget-object v0, p0, Lcom/novagrab/net/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, ""

    const-string v2, "buvid3"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 30
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 31
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "12345infoc"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 32
    iget-object p0, p0, Lcom/novagrab/net/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_1
    return-object v0
.end method

.method public clearRecent()V
    .locals 1

    .line 74
    iget-object p0, p0, Lcom/novagrab/net/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "recent"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public pushRecent(Ljava/lang/String;)V
    .locals 8

    if-eqz p1, :cond_5

    .line 52
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_3

    .line 53
    :cond_0
    invoke-virtual {p0}, Lcom/novagrab/net/Prefs;->recent()Ljava/lang/String;

    move-result-object v0

    .line 54
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    const-string v3, "\n"

    .line 55
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 58
    array-length v2, v0

    const/4 v4, 0x1

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_4

    aget-object v6, v0, v5

    .line 59
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_3

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_1
    const/16 v7, 0x8

    if-lt v4, v7, :cond_2

    goto :goto_2

    .line 61
    :cond_2
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 64
    :cond_4
    :goto_2
    iget-object p0, p0, Lcom/novagrab/net/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "recent"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5
    :goto_3
    return-void
.end method

.method public pushRecent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 45
    invoke-virtual {p0}, Lcom/novagrab/net/Prefs;->recentList()Ljava/util/List;

    move-result-object v0

    .line 46
    new-instance v1, Lcom/novagrab/core/RecentStore$Entry;

    invoke-direct {v1, p1, p2, p3}, Lcom/novagrab/core/RecentStore$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/novagrab/core/RecentStore;->push(Ljava/util/List;Lcom/novagrab/core/RecentStore$Entry;)Ljava/util/List;

    move-result-object p1

    .line 48
    iget-object p0, p0, Lcom/novagrab/net/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p2, "recent"

    invoke-static {p1}, Lcom/novagrab/core/RecentStore;->encode(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public recent()Ljava/lang/String;
    .locals 2

    .line 37
    iget-object p0, p0, Lcom/novagrab/net/Prefs;->sp:Landroid/content/SharedPreferences;

    const-string v0, "recent"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public recentList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/novagrab/core/RecentStore$Entry;",
            ">;"
        }
    .end annotation

    .line 40
    invoke-virtual {p0}, Lcom/novagrab/net/Prefs;->recent()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/RecentStore;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public removeRecentByTitle(Ljava/lang/String;)V
    .locals 1

    .line 70
    invoke-virtual {p0}, Lcom/novagrab/net/Prefs;->recentList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/novagrab/core/RecentStore;->removeByTitle(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 71
    iget-object p0, p0, Lcom/novagrab/net/Prefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "recent"

    invoke-static {p1}, Lcom/novagrab/core/RecentStore;->encode(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
