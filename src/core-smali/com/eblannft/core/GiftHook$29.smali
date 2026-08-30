.class Lcom/eblannft/core/GiftHook$29;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->makeFakeResponseWrapper(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$original:Ljava/lang/Object;

.field final synthetic val$responseCls:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2404
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$29;->this$0:Lcom/eblannft/core/GiftHook;

    iput-object p2, p0, Lcom/eblannft/core/GiftHook$29;->val$responseCls:Ljava/lang/String;

    iput-object p3, p0, Lcom/eblannft/core/GiftHook$29;->val$original:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2407
    const-string p1, "run"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4f

    if-eqz p3, :cond_4f

    array-length p1, p3

    const/4 v0, 0x2

    if-lt p1, v0, :cond_4f

    const/4 p1, 0x1

    aget-object v0, p3, p1

    if-eqz v0, :cond_4f

    .line 2409
    :try_start_17
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$29;->val$responseCls:Ljava/lang/String;

    invoke-static {v0}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_25

    .line 2410
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$29;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$mnewBoolTrue(Lcom/eblannft/core/GiftHook;)Ljava/lang/Object;

    move-result-object v0

    :cond_25
    if-eqz v0, :cond_4f

    const/4 v1, 0x0

    .line 2411
    aput-object v0, p3, v1

    const/4 v0, 0x0

    aput-object v0, p3, p1

    iget-object p1, p0, Lcom/eblannft/core/GiftHook$29;->this$0:Lcom/eblannft/core/GiftHook;

    iget-wide v0, p1, Lcom/eblannft/core/GiftHook;->actionFaked:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p1, Lcom/eblannft/core/GiftHook;->actionFaked:J
    :try_end_36
    .catchall {:try_start_17 .. :try_end_36} :catchall_37

    goto :goto_4f

    :catchall_37
    move-exception p1

    .line 2412
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$29;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fakewrap2: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    .line 2414
    :cond_4f
    :goto_4f
    iget-object p1, p0, Lcom/eblannft/core/GiftHook$29;->this$0:Lcom/eblannft/core/GiftHook;

    iget-object v0, p0, Lcom/eblannft/core/GiftHook$29;->val$original:Ljava/lang/Object;

    invoke-static {p1, v0, p2, p3}, Lcom/eblannft/core/GiftHook;->-$$Nest$minvokeOriginal(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
