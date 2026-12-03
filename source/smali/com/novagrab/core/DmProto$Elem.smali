.class public final Lcom/novagrab/core/DmProto$Elem;
.super Ljava/lang/Object;
.source "DmProto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/core/DmProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Elem"
.end annotation


# instance fields
.field public color:I

.field public ctime:J

.field public fontSize:I

.field public id:J

.field public idStr:Ljava/lang/String;

.field public midHash:Ljava/lang/String;

.field public mode:I

.field public progressMs:I

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 22
    iput-object v0, p0, Lcom/novagrab/core/DmProto$Elem;->midHash:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/novagrab/core/DmProto$Elem;->text:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lcom/novagrab/core/DmProto$Elem;->idStr:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public toDanmaku()Lcom/novagrab/core/Danmaku;
    .locals 14

    .line 28
    new-instance v11, Lcom/novagrab/core/Danmaku;

    iget v0, p0, Lcom/novagrab/core/DmProto$Elem;->progressMs:I

    int-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double v4, v0, v2

    iget v6, p0, Lcom/novagrab/core/DmProto$Elem;->mode:I

    iget v7, p0, Lcom/novagrab/core/DmProto$Elem;->fontSize:I

    iget v8, p0, Lcom/novagrab/core/DmProto$Elem;->color:I

    iget-wide v9, p0, Lcom/novagrab/core/DmProto$Elem;->ctime:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/novagrab/core/DmProto$Elem;->progressMs:I

    int-to-double v12, v1

    div-double/2addr v12, v2

    invoke-virtual {v0, v12, v13}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/novagrab/core/DmProto$Elem;->mode:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/novagrab/core/DmProto$Elem;->fontSize:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/novagrab/core/DmProto$Elem;->color:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/novagrab/core/DmProto$Elem;->ctime:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ",0,"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/novagrab/core/DmProto$Elem;->midHash:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/novagrab/core/DmProto$Elem;->idStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    iget-object v13, p0, Lcom/novagrab/core/DmProto$Elem;->text:Ljava/lang/String;

    iget-object p0, p0, Lcom/novagrab/core/DmProto$Elem;->midHash:Ljava/lang/String;

    move-object v0, v11

    move-wide v1, v4

    move v3, v6

    move v4, v7

    move v5, v8

    move-wide v6, v9

    move-object v8, v12

    move-object v9, v13

    move-object v10, p0

    invoke-direct/range {v0 .. v10}, Lcom/novagrab/core/Danmaku;-><init>(DIIIJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v11
.end method
