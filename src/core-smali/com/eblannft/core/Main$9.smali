.class Lcom/eblannft/core/Main$9;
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

.field final synthetic val$sc:Lcom/eblannft/core/SyncClient;


# direct methods
.method constructor <init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/Badges;Lcom/eblannft/core/SyncClient;)V
    .registers 4

    .line 391
    iput-object p1, p0, Lcom/eblannft/core/Main$9;->this$0:Lcom/eblannft/core/Main;

    iput-object p2, p0, Lcom/eblannft/core/Main$9;->val$bg:Lcom/eblannft/core/Badges;

    iput-object p3, p0, Lcom/eblannft/core/Main$9;->val$sc:Lcom/eblannft/core/SyncClient;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 394
    :try_start_0
    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p1

    .line 395
    iget-object v0, p0, Lcom/eblannft/core/Main$9;->val$bg:Lcom/eblannft/core/Badges;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/eblannft/core/Badges;->applyChat(Ljava/lang/Object;)Z

    .line 396
    :cond_b
    iget-object v0, p0, Lcom/eblannft/core/Main$9;->this$0:Lcom/eblannft/core/Main;

    iget-object v1, p0, Lcom/eblannft/core/Main$9;->val$sc:Lcom/eblannft/core/SyncClient;

    invoke-static {v0, v1, p1}, Lcom/eblannft/core/Main;->-$$Nest$mmaybeBumpChannelGifts(Lcom/eblannft/core/Main;Lcom/eblannft/core/SyncClient;Ljava/lang/Object;)V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_12

    :catchall_12
    return-void
.end method
