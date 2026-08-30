.class Lcom/eblannft/core/GiftHook$27;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->scheduleForeignPrepare(JLorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$rec:Lorg/json/JSONObject;

.field final synthetic val$uid:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;JLorg/json/JSONObject;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2173
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$27;->this$0:Lcom/eblannft/core/GiftHook;

    iput-wide p2, p0, Lcom/eblannft/core/GiftHook$27;->val$uid:J

    iput-object p4, p0, Lcom/eblannft/core/GiftHook$27;->val$rec:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "foreignWarm: "

    .line 2176
    :try_start_2
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$27;->this$0:Lcom/eblannft/core/GiftHook;

    iget-wide v2, p0, Lcom/eblannft/core/GiftHook$27;->val$uid:J

    iget-object v4, p0, Lcom/eblannft/core/GiftHook$27;->val$rec:Lorg/json/JSONObject;

    invoke-static {v1, v2, v3, v4}, Lcom/eblannft/core/GiftHook;->-$$Nest$mforeignWrappersFor(Lcom/eblannft/core/GiftHook;JLorg/json/JSONObject;)Ljava/util/List;

    .line 2179
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$27;->this$0:Lcom/eblannft/core/GiftHook;

    iget-wide v2, p0, Lcom/eblannft/core/GiftHook$27;->val$uid:J

    invoke-static {v1, v2, v3}, Lcom/eblannft/core/GiftHook;->-$$Nest$mreloadProfileGifts(Lcom/eblannft/core/GiftHook;J)V
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_2d

    .line 2183
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$27;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetforeignCache(Lcom/eblannft/core/GiftHook;)Ljava/util/LinkedHashMap;

    move-result-object v1

    monitor-enter v1

    :try_start_19
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$27;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetforeignPrepareInFlight(Lcom/eblannft/core/GiftHook;)Ljava/util/HashSet;

    move-result-object v0

    iget-wide v2, p0, Lcom/eblannft/core/GiftHook$27;->val$uid:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    monitor-exit v1

    return-void

    :catchall_2a
    move-exception v0

    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_19 .. :try_end_2c} :catchall_2a

    throw v0

    :catchall_2d
    move-exception v1

    .line 2181
    :try_start_2e
    iget-object v2, p0, Lcom/eblannft/core/GiftHook$27;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;
    :try_end_43
    .catchall {:try_start_2e .. :try_end_43} :catchall_5e

    .line 2183
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$27;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetforeignCache(Lcom/eblannft/core/GiftHook;)Ljava/util/LinkedHashMap;

    move-result-object v0

    monitor-enter v0

    :try_start_4a
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$27;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v1}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetforeignPrepareInFlight(Lcom/eblannft/core/GiftHook;)Ljava/util/HashSet;

    move-result-object v1

    iget-wide v2, p0, Lcom/eblannft/core/GiftHook$27;->val$uid:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_5b
    move-exception v1

    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_4a .. :try_end_5d} :catchall_5b

    throw v1

    :catchall_5e
    move-exception v0

    iget-object v1, p0, Lcom/eblannft/core/GiftHook$27;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v1}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetforeignCache(Lcom/eblannft/core/GiftHook;)Ljava/util/LinkedHashMap;

    move-result-object v1

    monitor-enter v1

    :try_start_66
    iget-object v2, p0, Lcom/eblannft/core/GiftHook$27;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v2}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetforeignPrepareInFlight(Lcom/eblannft/core/GiftHook;)Ljava/util/HashSet;

    move-result-object v2

    iget-wide v3, p0, Lcom/eblannft/core/GiftHook$27;->val$uid:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_76
    .catchall {:try_start_66 .. :try_end_76} :catchall_77

    .line 2184
    throw v0

    :catchall_77
    move-exception v0

    .line 2183
    :try_start_78
    monitor-exit v1
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_77

    throw v0
.end method
