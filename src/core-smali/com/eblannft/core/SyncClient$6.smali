.class Lcom/eblannft/core/SyncClient$6;
.super Ljava/lang/Object;
.source "SyncClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/SyncClient;->pullSelfTestAsync()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/SyncClient;


# direct methods
.method constructor <init>(Lcom/eblannft/core/SyncClient;)V
    .registers 2

    .line 527
    iput-object p1, p0, Lcom/eblannft/core/SyncClient$6;->this$0:Lcom/eblannft/core/SyncClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    const-string v0, "OK code="

    .line 529
    iget-object v1, p0, Lcom/eblannft/core/SyncClient$6;->this$0:Lcom/eblannft/core/SyncClient;

    iget-wide v2, v1, Lcom/eblannft/core/SyncClient;->pullAttempts:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/eblannft/core/SyncClient;->pullAttempts:J

    .line 530
    iget-object v1, p0, Lcom/eblannft/core/SyncClient$6;->this$0:Lcom/eblannft/core/SyncClient;

    invoke-static {v1}, Lcom/eblannft/core/SyncClient;->-$$Nest$fgetmyId(Lcom/eblannft/core/SyncClient;)J

    move-result-wide v2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, ""

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/state"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const-string v6, "GET"

    invoke-static {v1, v6, v2, v3}, Lcom/eblannft/core/SyncClient;->-$$Nest$mhttp(Lcom/eblannft/core/SyncClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 531
    aget-object v3, v1, v2

    invoke-static {v3}, Lcom/eblannft/core/SyncClient;->-$$Nest$smparseInt(Ljava/lang/String;)I

    move-result v3

    const/16 v6, 0xc8

    if-lt v3, v6, :cond_c7

    const/16 v6, 0x12c

    if-ge v3, v6, :cond_c7

    const/4 v6, 0x1

    .line 532
    aget-object v7, v1, v6

    if-eqz v7, :cond_c7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x2

    if-le v7, v8, :cond_c7

    .line 534
    :try_start_48
    new-instance v7, Lorg/json/JSONObject;

    aget-object v1, v1, v6

    invoke-direct {v7, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 535
    const-string v1, "username_state"

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 536
    iget-object v8, p0, Lcom/eblannft/core/SyncClient$6;->this$0:Lcom/eblannft/core/SyncClient;

    iget-wide v9, v8, Lcom/eblannft/core/SyncClient;->pullOk:J

    add-long/2addr v9, v4

    iput-wide v9, v8, Lcom/eblannft/core/SyncClient;->pullOk:J

    .line 537
    iget-object v8, p0, Lcom/eblannft/core/SyncClient$6;->this$0:Lcom/eblannft/core/SyncClient;

    .line 538
    invoke-static {v7}, Lcom/eblannft/core/SyncClient;->remoteGiftCount(Lorg/json/JSONObject;)I

    move-result v9

    const-string v10, "wear_active"

    .line 539
    invoke-virtual {v7, v10, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v1, :cond_73

    const-string v10, "enabled"

    .line 540
    invoke-virtual {v1, v10, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_73

    const/4 v2, 0x1

    :cond_73
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gifts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " wear="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " username="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v8, Lcom/eblannft/core/SyncClient;->lastSelfTest:Ljava/lang/String;
    :try_end_a0
    .catchall {:try_start_48 .. :try_end_a0} :catchall_a1

    return-void

    :catchall_a1
    move-exception v0

    .line 542
    iget-object v1, p0, Lcom/eblannft/core/SyncClient$6;->this$0:Lcom/eblannft/core/SyncClient;

    iget-wide v2, v1, Lcom/eblannft/core/SyncClient;->pullFail:J

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/eblannft/core/SyncClient;->pullFail:J

    iget-object v1, p0, Lcom/eblannft/core/SyncClient$6;->this$0:Lcom/eblannft/core/SyncClient;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x78

    invoke-static {v0, v2}, Lcom/eblannft/core/SyncClient;->-$$Nest$smtrunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "parse FAIL "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/SyncClient;->lastSelfTest:Ljava/lang/String;

    return-void

    .line 545
    :cond_c7
    iget-object v0, p0, Lcom/eblannft/core/SyncClient$6;->this$0:Lcom/eblannft/core/SyncClient;

    iget-wide v6, v0, Lcom/eblannft/core/SyncClient;->pullFail:J

    add-long/2addr v6, v4

    iput-wide v6, v0, Lcom/eblannft/core/SyncClient;->pullFail:J

    iget-object v0, p0, Lcom/eblannft/core/SyncClient$6;->this$0:Lcom/eblannft/core/SyncClient;

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "FAIL code="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/eblannft/core/SyncClient;->lastSelfTest:Ljava/lang/String;

    return-void
.end method
