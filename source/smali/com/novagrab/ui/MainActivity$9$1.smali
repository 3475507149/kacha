.class Lcom/novagrab/ui/MainActivity$9$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/novagrab/ui/MainActivity$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/novagrab/ui/MainActivity$9;

.field final synthetic val$r:Lcom/novagrab/core/SearchApi$R;


# direct methods
.method constructor <init>(Lcom/novagrab/ui/MainActivity$9;Lcom/novagrab/core/SearchApi$R;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/novagrab/ui/MainActivity$9$1;->this$1:Lcom/novagrab/ui/MainActivity$9;

    iput-object p2, p0, Lcom/novagrab/ui/MainActivity$9$1;->val$r:Lcom/novagrab/core/SearchApi$R;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 245
    iget-object v0, p0, Lcom/novagrab/ui/MainActivity$9$1;->this$1:Lcom/novagrab/ui/MainActivity$9;

    iget-object v0, v0, Lcom/novagrab/ui/MainActivity$9;->this$0:Lcom/novagrab/ui/MainActivity;

    iget-object v1, p0, Lcom/novagrab/ui/MainActivity$9$1;->val$r:Lcom/novagrab/core/SearchApi$R;

    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$9$1;->this$1:Lcom/novagrab/ui/MainActivity$9;

    iget-object p0, p0, Lcom/novagrab/ui/MainActivity$9;->val$e:Lcom/novagrab/core/RecentStore$Entry;

    invoke-static {v0, v1, p0}, Lcom/novagrab/ui/MainActivity;->access$900(Lcom/novagrab/ui/MainActivity;Lcom/novagrab/core/SearchApi$R;Lcom/novagrab/core/RecentStore$Entry;)V

    return-void
.end method
