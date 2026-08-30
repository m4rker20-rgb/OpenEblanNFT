.class Lcom/eblannft/core/GiftHook$32;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->resolveSender(JLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$fUname:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2587
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$32;->this$0:Lcom/eblannft/core/GiftHook;

    iput-object p2, p0, Lcom/eblannft/core/GiftHook$32;->val$fUname:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2588
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$32;->this$0:Lcom/eblannft/core/GiftHook;

    iget-object v1, p0, Lcom/eblannft/core/GiftHook$32;->val$fUname:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/eblannft/core/GiftHook;->-$$Nest$mdoResolveSender(Lcom/eblannft/core/GiftHook;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    return-void

    :catchall_8
    move-exception v0

    iget-object v1, p0, Lcom/eblannft/core/GiftHook$32;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "resolve: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method
