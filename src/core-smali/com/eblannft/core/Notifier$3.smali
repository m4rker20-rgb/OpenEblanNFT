.class Lcom/eblannft/core/Notifier$3;
.super Ljava/lang/Object;
.source "Notifier.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/Notifier;->refresh()V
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

    .line 77
    iput-object p1, p0, Lcom/eblannft/core/Notifier$3;->this$0:Lcom/eblannft/core/Notifier;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 79
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/Notifier$3;->this$0:Lcom/eblannft/core/Notifier;

    invoke-static {v0}, Lcom/eblannft/core/Notifier;->-$$Nest$mdoRefresh(Lcom/eblannft/core/Notifier;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    return-void

    :catchall_6
    move-exception v0

    iget-object v1, p0, Lcom/eblannft/core/Notifier$3;->this$0:Lcom/eblannft/core/Notifier;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "refresh: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/Notifier;->lastError:Ljava/lang/String;

    return-void
.end method
