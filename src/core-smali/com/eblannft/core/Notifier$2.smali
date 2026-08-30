.class Lcom/eblannft/core/Notifier$2;
.super Ljava/lang/Object;
.source "Notifier.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/Notifier;->reloadDialogs()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/Notifier;


# direct methods
.method constructor <init>(Lcom/eblannft/core/Notifier;)V
    .registers 2

    .line 61
    iput-object p1, p0, Lcom/eblannft/core/Notifier$2;->this$0:Lcom/eblannft/core/Notifier;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 64
    const-string v0, "org.telegram.messenger.NotificationCenter"

    :try_start_2
    const-string v1, "org.telegram.messenger.UserConfig"

    const-string v2, "selectedAccount"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 65
    const-string v2, "getInstance"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v3

    invoke-static {v0, v2, v5, v4}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_23

    goto :goto_33

    .line 67
    :cond_23
    const-string v2, "dialogsNeedReload"

    const/4 v4, -0x1

    invoke-static {v0, v2, v4}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_33

    .line 68
    iget-object v2, p0, Lcom/eblannft/core/Notifier$2;->this$0:Lcom/eblannft/core/Notifier;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v1, v0, v3}, Lcom/eblannft/core/Notifier;->-$$Nest$mpost(Lcom/eblannft/core/Notifier;Ljava/lang/Object;I[Ljava/lang/Object;)V
    :try_end_33
    .catchall {:try_start_2 .. :try_end_33} :catchall_34

    :cond_33
    :goto_33
    return-void

    :catchall_34
    move-exception v0

    .line 69
    iget-object v1, p0, Lcom/eblannft/core/Notifier$2;->this$0:Lcom/eblannft/core/Notifier;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "reloadDialogs: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/Notifier;->lastError:Ljava/lang/String;

    return-void
.end method
