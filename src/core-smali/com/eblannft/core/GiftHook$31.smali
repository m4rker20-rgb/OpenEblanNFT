.class Lcom/eblannft/core/GiftHook$31;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->makeForeignWrapper(Ljava/lang/Object;JZ)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$firstPage:Z

.field final synthetic val$original:Ljava/lang/Object;

.field final synthetic val$uid:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;JZLjava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2462
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$31;->this$0:Lcom/eblannft/core/GiftHook;

    iput-wide p2, p0, Lcom/eblannft/core/GiftHook$31;->val$uid:J

    iput-boolean p4, p0, Lcom/eblannft/core/GiftHook$31;->val$firstPage:Z

    iput-object p5, p0, Lcom/eblannft/core/GiftHook$31;->val$original:Ljava/lang/Object;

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

    .line 2465
    const-string p1, "run"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3e

    if-eqz p3, :cond_3e

    array-length p1, p3

    const/4 v0, 0x2

    if-lt p1, v0, :cond_3e

    const/4 p1, 0x0

    .line 2467
    :try_start_13
    aget-object p1, p3, p1

    const/4 v0, 0x1

    aget-object v0, p3, v0

    if-nez v0, :cond_3e

    if-eqz p1, :cond_3e

    .line 2468
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$31;->this$0:Lcom/eblannft/core/GiftHook;

    iget-wide v1, p0, Lcom/eblannft/core/GiftHook$31;->val$uid:J

    iget-boolean v3, p0, Lcom/eblannft/core/GiftHook$31;->val$firstPage:Z

    invoke-static {v0, p1, v1, v2, v3}, Lcom/eblannft/core/GiftHook;->-$$Nest$minjectForeign(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;JZ)V
    :try_end_25
    .catchall {:try_start_13 .. :try_end_25} :catchall_26

    goto :goto_3e

    :catchall_26
    move-exception p1

    .line 2469
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$31;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fwrap: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    .line 2471
    :cond_3e
    :goto_3e
    iget-object p1, p0, Lcom/eblannft/core/GiftHook$31;->this$0:Lcom/eblannft/core/GiftHook;

    iget-object v0, p0, Lcom/eblannft/core/GiftHook$31;->val$original:Ljava/lang/Object;

    invoke-static {p1, v0, p2, p3}, Lcom/eblannft/core/GiftHook;->-$$Nest$minvokeOriginal(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
