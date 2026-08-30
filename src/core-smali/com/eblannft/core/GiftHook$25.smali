.class Lcom/eblannft/core/GiftHook$25;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->schedulePinPersist()V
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

    .line 1852
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$25;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1855
    :goto_0
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$25;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetpinPersistLock(Lcom/eblannft/core/GiftHook;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    :try_start_7
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$25;->this$0:Lcom/eblannft/core/GiftHook;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/eblannft/core/GiftHook;->-$$Nest$fputpinPersistDirty(Lcom/eblannft/core/GiftHook;Z)V

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_7 .. :try_end_e} :catchall_4f

    .line 1857
    :try_start_e
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$25;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetstore(Lcom/eblannft/core/GiftHook;)Lcom/eblannft/core/Store;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 1858
    const-string v1, "pin"

    invoke-virtual {v0, v1}, Lcom/eblannft/core/Store;->saveRoot(Ljava/lang/String;)Ljava/lang/String;
    :try_end_1b
    .catchall {:try_start_e .. :try_end_1b} :catchall_1c

    goto :goto_34

    :catchall_1c
    move-exception v0

    .line 1859
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$25;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "pinSave: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    .line 1860
    :cond_34
    :goto_34
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$25;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetpinPersistLock(Lcom/eblannft/core/GiftHook;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 1861
    :try_start_3b
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$25;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetpinPersistDirty(Lcom/eblannft/core/GiftHook;)Z

    move-result v0

    if-eqz v0, :cond_45

    monitor-exit v1

    goto :goto_0

    .line 1862
    :cond_45
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$25;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0, v2}, Lcom/eblannft/core/GiftHook;->-$$Nest$fputpinPersistQueued(Lcom/eblannft/core/GiftHook;Z)V

    .line 1863
    monitor-exit v1

    return-void

    :catchall_4c
    move-exception v0

    .line 1864
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_3b .. :try_end_4e} :catchall_4c

    throw v0

    :catchall_4f
    move-exception v1

    .line 1855
    :try_start_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_4f

    throw v1
.end method
