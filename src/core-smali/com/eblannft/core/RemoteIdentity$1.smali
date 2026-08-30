.class Lcom/eblannft/core/RemoteIdentity$1;
.super Ljava/lang/Object;
.source "RemoteIdentity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/RemoteIdentity;->onRecordPulled(JLorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/RemoteIdentity;

.field final synthetic val$rec:Lorg/json/JSONObject;

.field final synthetic val$uid:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/RemoteIdentity;Lorg/json/JSONObject;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 130
    iput-object p1, p0, Lcom/eblannft/core/RemoteIdentity$1;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iput-object p2, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$rec:Lorg/json/JSONObject;

    iput-wide p3, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$uid:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 133
    :try_start_0
    const-string v0, "org.telegram.messenger.UserConfig"

    const-string v1, "selectedAccount"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 134
    const-string v1, "org.telegram.messenger.MessagesController"

    const-string v3, "getInstance"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v0, v6, v2

    invoke-static {v1, v3, v5, v6}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_79

    .line 138
    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$rec:Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/eblannft/core/RemoteIdentity;->hasUserIdentity(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_49

    .line 139
    const-string v1, "getUser"

    new-array v3, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v2

    iget-wide v5, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$uid:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v5, v6, v2

    invoke-static {v0, v1, v3, v6}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_49

    .line 140
    iget-object v3, p0, Lcom/eblannft/core/RemoteIdentity$1;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iget-object v5, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$rec:Lorg/json/JSONObject;

    invoke-static {v3, v1, v5}, Lcom/eblannft/core/RemoteIdentity;->-$$Nest$mapplyRecordToObj(Lcom/eblannft/core/RemoteIdentity;Ljava/lang/Object;Lorg/json/JSONObject;)Z

    .line 142
    :cond_49
    const-string v1, "getUserFull"

    new-array v3, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v2

    iget-wide v5, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$uid:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v5, v4, v2

    invoke-static {v0, v1, v3, v4}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_79

    .line 144
    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity$1;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iget-object v3, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$rec:Lorg/json/JSONObject;

    invoke-static {v1, v0, v3}, Lcom/eblannft/core/RemoteIdentity;->-$$Nest$mapplyRecordToObj(Lcom/eblannft/core/RemoteIdentity;Ljava/lang/Object;Lorg/json/JSONObject;)Z

    .line 145
    const-string v1, "user"

    invoke-static {v0, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_79

    if-eq v1, v0, :cond_79

    .line 146
    iget-object v0, p0, Lcom/eblannft/core/RemoteIdentity$1;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iget-object v3, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$rec:Lorg/json/JSONObject;

    invoke-static {v0, v1, v3}, Lcom/eblannft/core/RemoteIdentity;->-$$Nest$mapplyRecordToObj(Lcom/eblannft/core/RemoteIdentity;Ljava/lang/Object;Lorg/json/JSONObject;)Z

    .line 149
    :cond_79
    iget-object v0, p0, Lcom/eblannft/core/RemoteIdentity$1;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iget-wide v3, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$uid:J

    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$rec:Lorg/json/JSONObject;

    invoke-static {v0, v3, v4, v1}, Lcom/eblannft/core/RemoteIdentity;->-$$Nest$mmaybeInvalidateForeignGifts(Lcom/eblannft/core/RemoteIdentity;JLorg/json/JSONObject;)V

    .line 154
    iget-object v0, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$rec:Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/eblannft/core/RemoteIdentity;->hasUserIdentity(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_b9

    .line 156
    iget-object v0, p0, Lcom/eblannft/core/RemoteIdentity$1;->this$0:Lcom/eblannft/core/RemoteIdentity;

    invoke-static {v0}, Lcom/eblannft/core/RemoteIdentity;->-$$Nest$fgetannounceSig(Lcom/eblannft/core/RemoteIdentity;)Ljava/util/HashMap;

    move-result-object v0

    monitor-enter v0
    :try_end_91
    .catchall {:try_start_0 .. :try_end_91} :catchall_c3

    :try_start_91
    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$rec:Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/eblannft/core/RemoteIdentity;->-$$Nest$smidentitySig(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/eblannft/core/RemoteIdentity$1;->this$0:Lcom/eblannft/core/RemoteIdentity;

    invoke-static {v3}, Lcom/eblannft/core/RemoteIdentity;->-$$Nest$fgetannounceSig(Lcom/eblannft/core/RemoteIdentity;)Ljava/util/HashMap;

    move-result-object v3

    iget-wide v4, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$uid:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    monitor-exit v0
    :try_end_ac
    .catchall {:try_start_91 .. :try_end_ac} :catchall_b6

    if-nez v1, :cond_b9

    .line 157
    :try_start_ae
    iget-object v0, p0, Lcom/eblannft/core/RemoteIdentity$1;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iget-wide v3, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$uid:J

    invoke-static {v0, v3, v4}, Lcom/eblannft/core/RemoteIdentity;->-$$Nest$mannounceNow(Lcom/eblannft/core/RemoteIdentity;J)V
    :try_end_b5
    .catchall {:try_start_ae .. :try_end_b5} :catchall_c3

    goto :goto_b9

    :catchall_b6
    move-exception v1

    .line 156
    :try_start_b7
    monitor-exit v0
    :try_end_b8
    .catchall {:try_start_b7 .. :try_end_b8} :catchall_b6

    :try_start_b8
    throw v1

    .line 159
    :cond_b9
    :goto_b9
    iget-object v0, p0, Lcom/eblannft/core/RemoteIdentity$1;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iget-wide v3, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$uid:J

    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity$1;->val$rec:Lorg/json/JSONObject;

    invoke-static {v0, v3, v4, v1, v2}, Lcom/eblannft/core/RemoteIdentity;->-$$Nest$mmaybeAnnounce(Lcom/eblannft/core/RemoteIdentity;JLorg/json/JSONObject;Z)V
    :try_end_c2
    .catchall {:try_start_b8 .. :try_end_c2} :catchall_c3

    return-void

    :catchall_c3
    move-exception v0

    .line 160
    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity$1;->this$0:Lcom/eblannft/core/RemoteIdentity;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onRecord: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    return-void
.end method
