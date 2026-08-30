.class Lcom/eblannft/core/GiftHook$30;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->makeWrapper(Ljava/lang/Object;Z)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$firstPage:Z

.field final synthetic val$original:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;ZLjava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2440
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$30;->this$0:Lcom/eblannft/core/GiftHook;

    iput-boolean p2, p0, Lcom/eblannft/core/GiftHook$30;->val$firstPage:Z

    iput-object p3, p0, Lcom/eblannft/core/GiftHook$30;->val$original:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2443
    const-string p1, "run"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3c

    if-eqz p3, :cond_3c

    array-length p1, p3

    const/4 v0, 0x2

    if-lt p1, v0, :cond_3c

    const/4 p1, 0x0

    .line 2445
    :try_start_13
    aget-object p1, p3, p1

    const/4 v0, 0x1

    aget-object v0, p3, v0

    if-nez v0, :cond_3c

    if-eqz p1, :cond_3c

    .line 2446
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$30;->this$0:Lcom/eblannft/core/GiftHook;

    iget-boolean v1, p0, Lcom/eblannft/core/GiftHook$30;->val$firstPage:Z

    invoke-static {v0, p1, v1}, Lcom/eblannft/core/GiftHook;->-$$Nest$minject(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;Z)V
    :try_end_23
    .catchall {:try_start_13 .. :try_end_23} :catchall_24

    goto :goto_3c

    :catchall_24
    move-exception p1

    .line 2447
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$30;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "wrap: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    .line 2449
    :cond_3c
    :goto_3c
    iget-object p1, p0, Lcom/eblannft/core/GiftHook$30;->this$0:Lcom/eblannft/core/GiftHook;

    iget-object v0, p0, Lcom/eblannft/core/GiftHook$30;->val$original:Ljava/lang/Object;

    invoke-static {p1, v0, p2, p3}, Lcom/eblannft/core/GiftHook;->-$$Nest$minvokeOriginal(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
