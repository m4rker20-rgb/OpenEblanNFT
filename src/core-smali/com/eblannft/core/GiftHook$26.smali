.class Lcom/eblannft/core/GiftHook$26;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->reloadProfileGifts(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$dialogId:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;J)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1895
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$26;->this$0:Lcom/eblannft/core/GiftHook;

    iput-wide p2, p0, Lcom/eblannft/core/GiftHook$26;->val$dialogId:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 1897
    const-string v0, "org.telegram.ui.Stars.StarsController"

    const-string v1, "]"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " inval["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1899
    :try_start_b
    const-string v3, "org.telegram.messenger.UserConfig"

    const-string v4, "selectedAccount"

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    .line 1900
    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    if-nez v4, :cond_3c

    .line 1901
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$26;->this$0:Lcom/eblannft/core/GiftHook;

    iget-object v3, v0, Lcom/eblannft/core/GiftHook;->lastActionStatus:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "no-cls]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/eblannft/core/GiftHook;->lastActionStatus:Ljava/lang/String;

    return-void

    .line 1902
    :cond_3c
    const-string v4, "getInstance"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v5

    .line 1903
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v8, v6, [Ljava/lang/Object;

    aput-object v3, v8, v5

    .line 1902
    invoke-static {v0, v4, v7, v8}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1904
    const-string v3, "ctrl="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v0, :cond_5a

    const/4 v5, 0x1

    :cond_5a
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    if-nez v0, :cond_7f

    .line 1905
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$26;->this$0:Lcom/eblannft/core/GiftHook;

    iget-object v3, v0, Lcom/eblannft/core/GiftHook;->lastActionStatus:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/eblannft/core/GiftHook;->lastActionStatus:Ljava/lang/String;

    return-void

    .line 1911
    :cond_7f
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "invalidateProfileGifts"

    invoke-static {v3, v4}, Lcom/eblannft/core/GiftHook;->-$$Nest$smfindSingleNumericMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v3

    if-eqz v3, :cond_96

    .line 1912
    iget-wide v4, p0, Lcom/eblannft/core/GiftHook$26;->val$dialogId:J

    invoke-static {v3, v0, v4, v5}, Lcom/eblannft/core/GiftHook;->-$$Nest$sminvokeNumeric(Ljava/lang/reflect/Method;Ljava/lang/Object;J)V

    const-string v0, " inv=ok"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9b

    .line 1913
    :cond_96
    const-string v0, " inv=miss"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1914
    :goto_9b
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$26;->this$0:Lcom/eblannft/core/GiftHook;

    iget-wide v3, v0, Lcom/eblannft/core/GiftHook;->giftsInvalidated:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v0, Lcom/eblannft/core/GiftHook;->giftsInvalidated:J
    :try_end_a4
    .catchall {:try_start_b .. :try_end_a4} :catchall_a5

    goto :goto_c2

    :catchall_a5
    move-exception v0

    .line 1915
    iget-object v3, p0, Lcom/eblannft/core/GiftHook$26;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "invalidate: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    const-string v0, " ERR"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1916
    :goto_c2
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$26;->this$0:Lcom/eblannft/core/GiftHook;

    iget-object v3, v0, Lcom/eblannft/core/GiftHook;->lastActionStatus:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/eblannft/core/GiftHook;->lastActionStatus:Ljava/lang/String;

    return-void
.end method
