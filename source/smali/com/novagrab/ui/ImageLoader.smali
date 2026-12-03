.class public final Lcom/novagrab/ui/ImageLoader;
.super Ljava/lang/Object;
.source "ImageLoader.java"


# static fields
.field private static final CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final POOL:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x4

    .line 22
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/novagrab/ui/ImageLoader;->POOL:Ljava/util/concurrent/ExecutorService;

    .line 23
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/novagrab/ui/ImageLoader;->MAIN:Landroid/os/Handler;

    .line 24
    new-instance v0, Lcom/novagrab/ui/ImageLoader$1;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x30

    invoke-direct {v0, v3, v1, v2}, Lcom/novagrab/ui/ImageLoader$1;-><init>(IFZ)V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/novagrab/ui/ImageLoader;->CACHE:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/util/Map;
    .locals 1

    .line 20
    sget-object v0, Lcom/novagrab/ui/ImageLoader;->CACHE:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$100()Landroid/os/Handler;
    .locals 1

    .line 20
    sget-object v0, Lcom/novagrab/ui/ImageLoader;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static fetch(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 3

    :try_start_0
    invoke-static {p0, p1}, Lcom/novagrab/ui/ImageLoader;->sized(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    move-object v1, p0

    :goto_0
    invoke-static {v1, p1}, Lcom/novagrab/ui/ImageLoader;->fetchOne(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_1

    if-eq v1, p0, :cond_1

    invoke-static {p0, p1}, Lcom/novagrab/ui/ImageLoader;->fetchOne(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static fetchBytes(Ljava/lang/String;)[B
    .locals 4

    const/4 v0, 0x0

    .line 75
    :try_start_0
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 76
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Referer"

    const-string v3, "https://www.bilibili.com/"

    .line 77
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    new-instance v2, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v2}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    invoke-virtual {v2, p0, v1}, Lcom/novagrab/net/AndroidHttp;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Lcom/novagrab/core/HttpResp;->ok()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/novagrab/core/HttpResp;->bytes:[B
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object v0
.end method

.method private static fetchOne(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 6

    const/4 v0, 0x0

    const-string v1, "img"

    invoke-static {v1, p0}, Lcom/novagrab/ui/ImageLoader;->lg(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    :try_start_0
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 56
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Referer"

    const-string v3, "https://www.bilibili.com/"

    .line 57
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    new-instance v2, Lcom/novagrab/net/AndroidHttp;

    invoke-direct {v2}, Lcom/novagrab/net/AndroidHttp;-><init>()V

    invoke-virtual {v2, p0, v1}, Lcom/novagrab/net/AndroidHttp;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0

    const-string v1, "img"

    iget v2, p0, Lcom/novagrab/core/HttpResp;->code:I

    invoke-static {v1, v2}, Lcom/novagrab/ui/ImageLoader;->lgI(Ljava/lang/String;I)V

    .line 59
    invoke-virtual {p0}, Lcom/novagrab/core/HttpResp;->ok()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/novagrab/core/HttpResp;->bytes:[B

    array-length v1, v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 60
    :cond_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 61
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 62
    iget-object v3, p0, Lcom/novagrab/core/HttpResp;->bytes:[B

    iget-object v4, p0, Lcom/novagrab/core/HttpResp;->bytes:[B

    array-length v4, v4

    const/4 v5, 0x0

    invoke-static {v3, v5, v4, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 64
    :goto_0
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v3, v2

    mul-int/lit8 v4, p1, 0x2

    if-le v3, v4, :cond_1

    const/16 v3, 0x8

    if-ge v2, v3, :cond_1

    mul-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 65
    :cond_1
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 66
    iput v2, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 67
    iget-object v1, p0, Lcom/novagrab/core/HttpResp;->bytes:[B

    iget-object p0, p0, Lcom/novagrab/core/HttpResp;->bytes:[B

    array-length p0, p0

    invoke-static {v1, v5, p0, p1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p0, :cond_2

    const-string v1, "img decode null"

    invoke-static {v1}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    :cond_2
    return-object p0

    :catch_0
    :cond_3
    :goto_1
    return-object v0
.end method

.method private static lg(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    return-void
.end method

.method private static lgI(Ljava/lang/String;I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " http "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    return-void
.end method

.method public static load(Landroid/widget/ImageView;Ljava/lang/String;I)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_3

    .line 35
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 36
    :cond_1
    sget-object v0, Lcom/novagrab/ui/ImageLoader;->CACHE:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 37
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    .line 38
    :cond_2
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 39
    sget-object v0, Lcom/novagrab/ui/ImageLoader;->POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/novagrab/ui/ImageLoader$2;

    invoke-direct {v1, p1, p2, p0}, Lcom/novagrab/ui/ImageLoader$2;-><init>(Ljava/lang/String;ILandroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_3
    :goto_0
    const/4 p1, 0x0

    .line 35
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static sized(Ljava/lang/String;I)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "@"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "hdslb.com"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "biliimg.com"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    mul-int/lit8 v1, p1, 0x3

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "w_"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "h_1c.webp"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method
