.class Lcom/eblannft/core/Main$6;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/Main;->installHooks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/Main;

.field final synthetic val$bg:Lcom/eblannft/core/Badges;

.field final synthetic val$id:Lcom/eblannft/core/Identity;

.field final synthetic val$rem:Lcom/eblannft/core/RemoteIdentity;

.field final synthetic val$sc:Lcom/eblannft/core/SyncClient;


# direct methods
.method constructor <init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/Badges;Lcom/eblannft/core/SyncClient;Lcom/eblannft/core/Identity;Lcom/eblannft/core/RemoteIdentity;)V
    .registers 6

    .line 309
    iput-object p1, p0, Lcom/eblannft/core/Main$6;->this$0:Lcom/eblannft/core/Main;

    iput-object p2, p0, Lcom/eblannft/core/Main$6;->val$bg:Lcom/eblannft/core/Badges;

    iput-object p3, p0, Lcom/eblannft/core/Main$6;->val$sc:Lcom/eblannft/core/SyncClient;

    iput-object p4, p0, Lcom/eblannft/core/Main$6;->val$id:Lcom/eblannft/core/Identity;

    iput-object p5, p0, Lcom/eblannft/core/Main$6;->val$rem:Lcom/eblannft/core/RemoteIdentity;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 315
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/Main$6;->this$0:Lcom/eblannft/core/Main;

    invoke-static {v0}, Lcom/eblannft/core/Main;->-$$Nest$mensureAccount(Lcom/eblannft/core/Main;)V

    .line 316
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p1

    const-wide/16 v0, 0x0

    if-nez p1, :cond_f

    move-wide v2, v0

    goto :goto_15

    .line 321
    :cond_f
    const-string v2, "id"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    :goto_15
    const/4 v4, 0x1

    const/4 v5, 0x0

    cmp-long v6, v2, v0

    if-eqz v6, :cond_27

    .line 322
    iget-object v0, p0, Lcom/eblannft/core/Main$6;->this$0:Lcom/eblannft/core/Main;

    invoke-static {v0}, Lcom/eblannft/core/Main;->-$$Nest$fgetrealId(Lcom/eblannft/core/Main;)J

    move-result-wide v0

    cmp-long v7, v2, v0

    if-nez v7, :cond_27

    const/4 v0, 0x1

    goto :goto_28

    :cond_27
    const/4 v0, 0x0

    :goto_28
    if-eqz v6, :cond_35

    .line 323
    iget-object v1, p0, Lcom/eblannft/core/Main$6;->val$bg:Lcom/eblannft/core/Badges;

    if-eqz v1, :cond_35

    invoke-virtual {v1, v2, v3}, Lcom/eblannft/core/Badges;->hasUser(J)Z

    move-result v1

    if-eqz v1, :cond_35

    goto :goto_36

    :cond_35
    const/4 v4, 0x0

    :goto_36
    if-nez v0, :cond_43

    if-eqz v6, :cond_43

    .line 324
    iget-object v1, p0, Lcom/eblannft/core/Main$6;->val$sc:Lcom/eblannft/core/SyncClient;

    if-eqz v1, :cond_43

    .line 325
    invoke-virtual {v1, v2, v3}, Lcom/eblannft/core/SyncClient;->getCachedRecord(J)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_44

    :cond_43
    const/4 v1, 0x0

    .line 328
    :goto_44
    invoke-static {v1}, Lcom/eblannft/core/RemoteIdentity;->hasUserIdentity(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v0, :cond_4f

    if-nez v4, :cond_4f

    if-nez v1, :cond_4f

    goto :goto_87

    :cond_4f
    if-lez v6, :cond_64

    .line 336
    iget-object v6, p0, Lcom/eblannft/core/Main$6;->this$0:Lcom/eblannft/core/Main;

    invoke-static {v6}, Lcom/eblannft/core/Main;->-$$Nest$fgetrealId(Lcom/eblannft/core/Main;)J

    move-result-wide v6

    cmp-long v8, v2, v6

    if-eqz v8, :cond_64

    iget-object v6, p0, Lcom/eblannft/core/Main$6;->this$0:Lcom/eblannft/core/Main;

    invoke-static {v6, v2, v3}, Lcom/eblannft/core/Main;->-$$Nest$mhotThrottled(Lcom/eblannft/core/Main;J)Z

    move-result v2

    if-eqz v2, :cond_64

    goto :goto_87

    .line 337
    :cond_64
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    if-eqz v0, :cond_72

    .line 339
    iget-object v0, p0, Lcom/eblannft/core/Main$6;->val$id:Lcom/eblannft/core/Identity;

    if-eqz v0, :cond_7b

    invoke-virtual {v0, p1}, Lcom/eblannft/core/Identity;->applyAll(Ljava/lang/Object;)Z

    goto :goto_7b

    :cond_72
    if-eqz v1, :cond_7b

    .line 340
    iget-object v0, p0, Lcom/eblannft/core/Main$6;->val$rem:Lcom/eblannft/core/RemoteIdentity;

    if-eqz v0, :cond_7b

    .line 341
    invoke-virtual {v0, p1, v5}, Lcom/eblannft/core/RemoteIdentity;->maybeApply(Ljava/lang/Object;Z)V

    :cond_7b
    :goto_7b
    if-eqz v4, :cond_82

    .line 343
    iget-object v0, p0, Lcom/eblannft/core/Main$6;->val$bg:Lcom/eblannft/core/Badges;

    invoke-virtual {v0, p1}, Lcom/eblannft/core/Badges;->apply(Ljava/lang/Object;)Z

    .line 344
    :cond_82
    iget-object p1, p0, Lcom/eblannft/core/Main$6;->this$0:Lcom/eblannft/core/Main;

    invoke-static {p1, v2, v3}, Lcom/eblannft/core/Main;->-$$Nest$mrecordGuTiming(Lcom/eblannft/core/Main;J)V
    :try_end_87
    .catchall {:try_start_0 .. :try_end_87} :catchall_87

    :catchall_87
    :goto_87
    return-void
.end method
