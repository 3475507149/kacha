.class Lcom/novagrab/ui/MainActivity$5$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/MainActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/MainActivity$5;

.field final synthetic val$e:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/MainActivity$5;Ljava/lang/Exception;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 163
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$5$3;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iput-object p2, p0, Lcom/novagrab/ui/MainActivity$5$3;->val$e:Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 165
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$5$3;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iget-object v0, v0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    invoke-static {v0}, Lcom/novagrab/ui/MainActivity;->access$400(Lcom/novagrab/ui/MainActivity;)V

    .line 166
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$5$3;->this$1:Lcom/novagrab/ui/MainActivity$5;

    iget-object v0, v0, Lcom/novagrab/ui/MainActivity$5;->this$0:Lcom/novagrab/ui/MainActivity;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->UNKNOWN:Lcom/novagrab/core/ErrorKind;

    iget-object v1, v1, Lcom/novagrab/core/ErrorKind;->title:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/novagrab/ui/MainActivity$5$3;->val$e:Ljava/lang/Exception;

    .line 167
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$5$3;->val$e:Ljava/lang/Exception;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x1

    .line 166
    invoke-static {v0, v1, p0, v2}, Lcom/novagrab/ui/MainActivity;->access$600(Lcom/novagrab/ui/MainActivity;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method
