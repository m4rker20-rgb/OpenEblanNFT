.class Lcom/eblannft/core/Main$7;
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

.field final synthetic val$nf:Lcom/eblannft/core/Notifier;

.field final synthetic val$rem:Lcom/eblannft/core/RemoteIdentity;


# direct methods
.method constructor <init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/Identity;Lcom/eblannft/core/RemoteIdentity;Lcom/eblannft/core/Badges;Lcom/eblannft/core/Notifier;)V
    .registers 6

    .line 350
    iput-object p1, p0, Lcom/eblannft/core/Main$7;->this$0:Lcom/eblannft/core/Main;

    iput-object p2, p0, Lcom/eblannft/core/Main$7;->val$id:Lcom/eblannft/core/Identity;

    iput-object p3, p0, Lcom/eblannft/core/Main$7;->val$rem:Lcom/eblannft/core/RemoteIdentity;

    iput-object p4, p0, Lcom/eblannft/core/Main$7;->val$bg:Lcom/eblannft/core/Badges;

    iput-object p5, p0, Lcom/eblannft/core/Main$7;->val$nf:Lcom/eblannft/core/Notifier;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 354
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/Main$7;->this$0:Lcom/eblannft/core/Main;

    invoke-static {v0}, Lcom/eblannft/core/Main;->-$$Nest$mensureAccount(Lcom/eblannft/core/Main;)V

    .line 355
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v0

    const-wide/16 v1, 0x0

    if-nez v0, :cond_f

    move-wide v3, v1

    goto :goto_15

    .line 359
    :cond_f
    const-string v3, "id"

    invoke-static {v0, v3}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v3

    :goto_15
    const/4 v5, 0x0

    cmp-long v6, v3, v1

    if-nez v6, :cond_35

    .line 360
    iget-object v6, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v6, :cond_35

    iget-object v6, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v6, v6

    if-lez v6, :cond_35

    iget-object v6, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object v6, v6, v5

    instance-of v6, v6, Ljava/lang/Number;

    if-eqz v6, :cond_35

    .line 362
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    aget-object p1, p1, v5

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    :cond_35
    cmp-long p1, v3, v1

    if-lez p1, :cond_4c

    .line 364
    iget-object v1, p0, Lcom/eblannft/core/Main$7;->this$0:Lcom/eblannft/core/Main;

    invoke-static {v1}, Lcom/eblannft/core/Main;->-$$Nest$fgetrealId(Lcom/eblannft/core/Main;)J

    move-result-wide v1

    cmp-long v6, v3, v1

    if-eqz v6, :cond_4c

    iget-object v1, p0, Lcom/eblannft/core/Main$7;->this$0:Lcom/eblannft/core/Main;

    invoke-static {v1, v3, v4}, Lcom/eblannft/core/Main;->-$$Nest$mfullThrottled(Lcom/eblannft/core/Main;J)Z

    move-result v1

    if-eqz v1, :cond_4c

    goto :goto_9a

    .line 365
    :cond_4c
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 366
    iget-object v6, p0, Lcom/eblannft/core/Main$7;->this$0:Lcom/eblannft/core/Main;

    invoke-static {v6}, Lcom/eblannft/core/Main;->-$$Nest$fgetrealId(Lcom/eblannft/core/Main;)J

    move-result-wide v6

    const/4 v8, 0x1

    cmp-long v9, v3, v6

    if-nez v9, :cond_5d

    const/4 v6, 0x1

    goto :goto_5e

    :cond_5d
    const/4 v6, 0x0

    :goto_5e
    if-nez v6, :cond_62

    if-nez p1, :cond_6d

    .line 367
    :cond_62
    iget-object v7, p0, Lcom/eblannft/core/Main$7;->val$id:Lcom/eblannft/core/Identity;

    if-eqz v7, :cond_6d

    invoke-virtual {v7, v0}, Lcom/eblannft/core/Identity;->applyAll(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6d

    const/4 v5, 0x1

    :cond_6d
    if-nez v6, :cond_76

    .line 368
    iget-object v6, p0, Lcom/eblannft/core/Main$7;->val$rem:Lcom/eblannft/core/RemoteIdentity;

    if-eqz v6, :cond_76

    invoke-virtual {v6, v0, v8}, Lcom/eblannft/core/RemoteIdentity;->maybeApply(Ljava/lang/Object;Z)V

    :cond_76
    if-eqz p1, :cond_8b

    .line 369
    iget-object p1, p0, Lcom/eblannft/core/Main$7;->val$bg:Lcom/eblannft/core/Badges;

    if-eqz p1, :cond_8b

    invoke-virtual {p1, v3, v4}, Lcom/eblannft/core/Badges;->hasUser(J)Z

    move-result p1

    if-eqz p1, :cond_8b

    iget-object p1, p0, Lcom/eblannft/core/Main$7;->val$bg:Lcom/eblannft/core/Badges;

    invoke-virtual {p1, v0}, Lcom/eblannft/core/Badges;->apply(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8b

    goto :goto_8c

    :cond_8b
    move v8, v5

    .line 370
    :goto_8c
    iget-object p1, p0, Lcom/eblannft/core/Main$7;->this$0:Lcom/eblannft/core/Main;

    invoke-static {p1, v1, v2}, Lcom/eblannft/core/Main;->-$$Nest$mrecordGufTiming(Lcom/eblannft/core/Main;J)V

    if-eqz v8, :cond_9a

    .line 373
    iget-object p1, p0, Lcom/eblannft/core/Main$7;->val$nf:Lcom/eblannft/core/Notifier;

    if-eqz p1, :cond_9a

    invoke-virtual {p1, v0}, Lcom/eblannft/core/Notifier;->postUserInfo(Ljava/lang/Object;)V
    :try_end_9a
    .catchall {:try_start_0 .. :try_end_9a} :catchall_9a

    :catchall_9a
    :cond_9a
    :goto_9a
    return-void
.end method
