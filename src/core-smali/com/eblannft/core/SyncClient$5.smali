.class Lcom/eblannft/core/SyncClient$5;
.super Ljava/lang/Object;
.source "SyncClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/SyncClient;->pushTransferAsync(JLjava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/SyncClient;

.field final synthetic val$receiverUid:J

.field final synthetic val$transferJson:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/eblannft/core/SyncClient;JLjava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 444
    iput-object p1, p0, Lcom/eblannft/core/SyncClient$5;->this$0:Lcom/eblannft/core/SyncClient;

    iput-wide p2, p0, Lcom/eblannft/core/SyncClient$5;->val$receiverUid:J

    iput-object p4, p0, Lcom/eblannft/core/SyncClient$5;->val$transferJson:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    const-string v0, "push FAIL code="

    const-string v1, "push OK -> "

    const-string v2, ""

    const-wide/16 v3, 0x1

    .line 447
    :try_start_8
    iget-object v5, p0, Lcom/eblannft/core/SyncClient$5;->this$0:Lcom/eblannft/core/SyncClient;

    const-string v6, "PUT"

    iget-wide v7, p0, Lcom/eblannft/core/SyncClient$5;->val$receiverUid:J

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v7, p0, Lcom/eblannft/core/SyncClient$5;->val$transferJson:Ljava/lang/String;

    invoke-static {v5, v6, v2, v7}, Lcom/eblannft/core/SyncClient;->-$$Nest$mhttp(Lcom/eblannft/core/SyncClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    .line 448
    aget-object v6, v2, v5

    invoke-static {v6}, Lcom/eblannft/core/SyncClient;->-$$Nest$smparseInt(Ljava/lang/String;)I

    move-result v6

    const/16 v7, 0xc8

    const/4 v8, 0x1

    if-lt v6, v7, :cond_58

    const/16 v7, 0x12c

    if-ge v6, v7, :cond_58

    .line 449
    aget-object v6, v2, v8

    if-eqz v6, :cond_58

    const-string v7, "\"ok\""

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_58

    .line 450
    iget-object v0, p0, Lcom/eblannft/core/SyncClient$5;->this$0:Lcom/eblannft/core/SyncClient;

    iget-wide v5, v0, Lcom/eblannft/core/SyncClient;->xferPushOk:J

    add-long/2addr v5, v3

    iput-wide v5, v0, Lcom/eblannft/core/SyncClient;->xferPushOk:J

    iget-object v0, p0, Lcom/eblannft/core/SyncClient$5;->this$0:Lcom/eblannft/core/SyncClient;

    iget-wide v5, p0, Lcom/eblannft/core/SyncClient$5;->val$receiverUid:J

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    return-void

    .line 451
    :cond_58
    iget-object v1, p0, Lcom/eblannft/core/SyncClient$5;->this$0:Lcom/eblannft/core/SyncClient;

    iget-wide v6, v1, Lcom/eblannft/core/SyncClient;->xferPushFail:J

    add-long/2addr v6, v3

    iput-wide v6, v1, Lcom/eblannft/core/SyncClient;->xferPushFail:J

    iget-object v1, p0, Lcom/eblannft/core/SyncClient$5;->this$0:Lcom/eblannft/core/SyncClient;

    aget-object v5, v2, v5

    aget-object v2, v2, v8

    const/16 v6, 0x78

    invoke-static {v2, v6}, Lcom/eblannft/core/SyncClient;->-$$Nest$smtrunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;
    :try_end_84
    .catchall {:try_start_8 .. :try_end_84} :catchall_85

    return-void

    :catchall_85
    move-exception v0

    .line 452
    iget-object v1, p0, Lcom/eblannft/core/SyncClient$5;->this$0:Lcom/eblannft/core/SyncClient;

    iget-wide v5, v1, Lcom/eblannft/core/SyncClient;->xferPushFail:J

    add-long/2addr v5, v3

    iput-wide v5, v1, Lcom/eblannft/core/SyncClient;->xferPushFail:J

    iget-object v1, p0, Lcom/eblannft/core/SyncClient$5;->this$0:Lcom/eblannft/core/SyncClient;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "xferpush: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    return-void
.end method
