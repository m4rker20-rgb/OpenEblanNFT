.class Lcom/eblannft/core/GiftHook$6;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->applyChannelResale(Ljava/lang/Object;Ljava/util/List;JJ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$fEntry:Lorg/json/JSONObject;

.field final synthetic val$nanoton:J

.field final synthetic val$signedId:J

.field final synthetic val$stars:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;JLorg/json/JSONObject;JJ)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 452
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$6;->this$0:Lcom/eblannft/core/GiftHook;

    iput-wide p2, p0, Lcom/eblannft/core/GiftHook$6;->val$signedId:J

    iput-object p4, p0, Lcom/eblannft/core/GiftHook$6;->val$fEntry:Lorg/json/JSONObject;

    iput-wide p5, p0, Lcom/eblannft/core/GiftHook$6;->val$stars:J

    iput-wide p7, p0, Lcom/eblannft/core/GiftHook$6;->val$nanoton:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    const-string v0, "chResale[signed="

    .line 455
    :try_start_2
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$6;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v1}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetsync(Lcom/eblannft/core/GiftHook;)Lcom/eblannft/core/SyncClient;

    move-result-object v1

    iget-wide v2, p0, Lcom/eblannft/core/GiftHook$6;->val$signedId:J

    iget-object v4, p0, Lcom/eblannft/core/GiftHook$6;->val$fEntry:Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/eblannft/core/SyncClient;->mergeRemoteGift(JLjava/lang/String;)Z

    move-result v1

    .line 456
    iget-object v2, p0, Lcom/eblannft/core/GiftHook$6;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v2}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetforeignCache(Lcom/eblannft/core/GiftHook;)Ljava/util/LinkedHashMap;

    move-result-object v2

    monitor-enter v2
    :try_end_1b
    .catchall {:try_start_2 .. :try_end_1b} :catchall_71

    .line 457
    :try_start_1b
    iget-object v3, p0, Lcom/eblannft/core/GiftHook$6;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v3}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetforeignCache(Lcom/eblannft/core/GiftHook;)Ljava/util/LinkedHashMap;

    move-result-object v3

    iget-wide v4, p0, Lcom/eblannft/core/GiftHook$6;->val$signedId:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    monitor-exit v2
    :try_end_2b
    .catchall {:try_start_1b .. :try_end_2b} :catchall_6e

    .line 459
    :try_start_2b
    iget-object v2, p0, Lcom/eblannft/core/GiftHook$6;->this$0:Lcom/eblannft/core/GiftHook;

    iget-wide v3, p0, Lcom/eblannft/core/GiftHook$6;->val$signedId:J

    invoke-static {v2, v3, v4}, Lcom/eblannft/core/GiftHook;->-$$Nest$mreloadProfileGifts(Lcom/eblannft/core/GiftHook;J)V

    .line 460
    iget-object v2, p0, Lcom/eblannft/core/GiftHook$6;->this$0:Lcom/eblannft/core/GiftHook;

    iget-wide v3, p0, Lcom/eblannft/core/GiftHook$6;->val$signedId:J

    iget-wide v5, p0, Lcom/eblannft/core/GiftHook$6;->val$stars:J

    iget-wide v7, p0, Lcom/eblannft/core/GiftHook$6;->val$nanoton:J

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " stars="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " nton="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " merge="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/eblannft/core/GiftHook;->lastResellDiag:Ljava/lang/String;
    :try_end_6d
    .catchall {:try_start_2b .. :try_end_6d} :catchall_71

    return-void

    :catchall_6e
    move-exception v0

    .line 458
    :try_start_6f
    monitor-exit v2
    :try_end_70
    .catchall {:try_start_6f .. :try_end_70} :catchall_6e

    :try_start_70
    throw v0
    :try_end_71
    .catchall {:try_start_70 .. :try_end_71} :catchall_71

    :catchall_71
    move-exception v0

    .line 461
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$6;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "chResellBg: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method
