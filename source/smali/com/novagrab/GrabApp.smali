.class public Lcom/novagrab/GrabApp;
.super Landroid/app/Application;
.source "GrabApp.java"


# static fields
.field private static inst:Lcom/novagrab/GrabApp;


# instance fields
.field private final main:Landroid/os/Handler;

.field private final pool:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    invoke-static {}, Lcom/novagrab/Diag;->boot()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 11
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    const/4 v0, 0x3

    .line 14
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/novagrab/GrabApp;->pool:Ljava/util/concurrent/ExecutorService;

    .line 15
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/novagrab/GrabApp;->main:Landroid/os/Handler;

    return-void
.end method

.method public static get(Landroid/content/Context;)Lcom/novagrab/GrabApp;
    .locals 1

    .line 18
    sget-object v0, Lcom/novagrab/GrabApp;->inst:Lcom/novagrab/GrabApp;

    if-eqz v0, :cond_0

    return-object v0

    .line 19
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Lcom/novagrab/GrabApp;

    return-object p0
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/novagrab/Diag;->ctx(Landroid/content/Context;)V

    return-void
.end method

.method public bg(Ljava/lang/Runnable;)V
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/novagrab/GrabApp;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCreate()V
    .locals 1

    .line 23
    const-string v0, "-- Application.onCreate"

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 24
    sput-object p0, Lcom/novagrab/GrabApp;->inst:Lcom/novagrab/GrabApp;

    return-void
.end method

.method public ui(Ljava/lang/Runnable;)V
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/novagrab/GrabApp;->main:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
