.class Lcom/novagrab/ui/PlayerActivity$6;
.super Ljava/lang/Object;
.source "PlayerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/PlayerActivity;->probeSize()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/novagrab/ui/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/PlayerActivity;)V
    .registers 2

    .line 205
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 207
    nop

    .line 209
    const-wide/16 v0, 0x0

    :try_start_3
    iget-object v2, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v2}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v2

    if-nez v2, :cond_21

    .line 210
    iget-object v2, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    new-instance v3, Lcom/novagrab/dl/HttpSource;

    iget-object v4, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;
    invoke-static {v4}, Lcom/novagrab/ui/PlayerActivity;->access$1200(Lcom/novagrab/ui/PlayerActivity;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->headers()Ljava/util/Map;
    invoke-static {v5}, Lcom/novagrab/ui/PlayerActivity;->access$1300(Lcom/novagrab/ui/PlayerActivity;)Ljava/util/Map;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/novagrab/dl/HttpSource;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    # setter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v2, v3}, Lcom/novagrab/ui/PlayerActivity;->access$302(Lcom/novagrab/ui/PlayerActivity;Lcom/novagrab/dl/HttpSource;)Lcom/novagrab/dl/HttpSource;

    .line 212
    :cond_21
    iget-object v2, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;
    invoke-static {v2}, Lcom/novagrab/ui/PlayerActivity;->access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;

    move-result-object v2

    invoke-virtual {v2}, Lcom/novagrab/dl/HttpSource;->getSize()J

    move-result-wide v2
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_2c

    .line 215
    goto :goto_44

    .line 213
    :catchall_2c
    move-exception v2

    .line 214
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "probe \u5931\u8d25 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    invoke-static {v2}, Lcom/novagrab/ui/PlayerActivity;->access$500(Ljava/lang/String;)V

    move-wide v2, v0

    .line 216
    :goto_44
    cmp-long v0, v2, v0

    if-lez v0, :cond_70

    const-wide/32 v0, 0xa00000

    cmp-long v0, v2, v0

    if-gtz v0, :cond_70

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5c0f\u6587\u4ef6 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5b57\u8282 -> \u5148\u4e0b\u5b8c\u518d\u64ad"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$500(Ljava/lang/String;)V

    .line 218
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # invokes: Lcom/novagrab/ui/PlayerActivity;->downloadAll(J)V
    invoke-static {v0, v2, v3}, Lcom/novagrab/ui/PlayerActivity;->access$1400(Lcom/novagrab/ui/PlayerActivity;J)V

    .line 220
    :cond_70
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity$6;->this$0:Lcom/novagrab/ui/PlayerActivity;

    # getter for: Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->access$800(Lcom/novagrab/ui/PlayerActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$6$1;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$6$1;-><init>(Lcom/novagrab/ui/PlayerActivity$6;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 226
    return-void
.end method
