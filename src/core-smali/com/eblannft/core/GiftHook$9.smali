.class Lcom/eblannft/core/GiftHook$9;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "GiftHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->installBalanceGuardHook()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;)V
    .registers 2

    .line 578
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$9;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 581
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$9;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$mresaleBuyGuardActive(Lcom/eblannft/core/GiftHook;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/eblannft/core/GiftHook$9;->this$0:Lcom/eblannft/core/GiftHook;

    iget-wide v0, p1, Lcom/eblannft/core/GiftHook;->balGuardHits:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p1, Lcom/eblannft/core/GiftHook;->balGuardHits:J
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    :cond_16
    return-void

    :catchall_17
    move-exception p1

    .line 582
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$9;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "balguard: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method
