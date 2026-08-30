.class Lcom/eblannft/core/Main$10;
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


# direct methods
.method constructor <init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/Badges;)V
    .registers 3

    .line 414
    iput-object p1, p0, Lcom/eblannft/core/Main$10;->this$0:Lcom/eblannft/core/Main;

    iput-object p2, p0, Lcom/eblannft/core/Main$10;->val$bg:Lcom/eblannft/core/Badges;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 417
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/Main$10;->val$bg:Lcom/eblannft/core/Badges;

    if-nez v0, :cond_5

    goto :goto_39

    .line 418
    :cond_5
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object v0

    .line 419
    instance-of v1, v0, Ljava/lang/Number;

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_16

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    goto :goto_17

    :cond_16
    move-wide v0, v2

    :goto_17
    cmp-long v4, v0, v2

    if-eqz v4, :cond_1c

    goto :goto_39

    .line 421
    :cond_1c
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_2d

    .line 422
    array-length v1, v0

    if-lez v1, :cond_2d

    iget-object v1, p0, Lcom/eblannft/core/Main$10;->val$bg:Lcom/eblannft/core/Badges;

    const/4 v4, 0x0

    aget-object v0, v0, v4

    invoke-virtual {v1, v0}, Lcom/eblannft/core/Badges;->iconForEntity(Ljava/lang/Object;)J

    move-result-wide v0

    goto :goto_2e

    :cond_2d
    move-wide v0, v2

    :goto_2e
    cmp-long v4, v0, v2

    if-lez v4, :cond_39

    .line 423
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V
    :try_end_39
    .catchall {:try_start_0 .. :try_end_39} :catchall_39

    :catchall_39
    :cond_39
    :goto_39
    return-void
.end method
