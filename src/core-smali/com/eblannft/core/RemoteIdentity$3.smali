.class Lcom/eblannft/core/RemoteIdentity$3;
.super Ljava/lang/Object;
.source "RemoteIdentity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/RemoteIdentity;->maybeInvalidateForeignGifts(JLorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/RemoteIdentity;

.field final synthetic val$uid:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/RemoteIdentity;J)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 327
    iput-object p1, p0, Lcom/eblannft/core/RemoteIdentity$3;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iput-wide p2, p0, Lcom/eblannft/core/RemoteIdentity$3;->val$uid:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 330
    :try_start_0
    const-string v0, "org.telegram.messenger.UserConfig"

    const-string v1, "selectedAccount"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 331
    const-string v1, "org.telegram.ui.Stars.StarsController"

    const-string v3, "getInstance"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    .line 332
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v0, v6, v2

    .line 331
    invoke-static {v1, v3, v5, v6}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_23

    goto :goto_78

    .line 334
    :cond_23
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v3, v1

    const/4 v5, 0x0

    :goto_2d
    if-ge v5, v3, :cond_78

    aget-object v6, v1, v5

    .line 335
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "invalidateProfileGifts"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_75

    invoke-static {v6}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v7

    if-eq v7, v4, :cond_44

    goto :goto_75

    .line 336
    :cond_44
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v1

    aget-object v1, v1, v2

    .line 337
    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v1, v3, :cond_5b

    const-class v3, Ljava/lang/Long;

    if-ne v1, v3, :cond_53

    goto :goto_5b

    .line 338
    :cond_53
    iget-wide v7, p0, Lcom/eblannft/core/RemoteIdentity$3;->val$uid:J

    long-to-int v1, v7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_61

    :cond_5b
    :goto_5b
    iget-wide v7, p0, Lcom/eblannft/core/RemoteIdentity$3;->val$uid:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    .line 339
    :goto_61
    invoke-virtual {v6, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 340
    new-array v3, v4, [Ljava/lang/Object;

    aput-object v1, v3, v2

    invoke-virtual {v6, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    iget-object v0, p0, Lcom/eblannft/core/RemoteIdentity$3;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iget-wide v1, v0, Lcom/eblannft/core/RemoteIdentity;->foreignInvalidations:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/eblannft/core/RemoteIdentity;->foreignInvalidations:J
    :try_end_74
    .catchall {:try_start_0 .. :try_end_74} :catchall_79

    return-void

    :cond_75
    :goto_75
    add-int/lit8 v5, v5, 0x1

    goto :goto_2d

    :cond_78
    :goto_78
    return-void

    :catchall_79
    move-exception v0

    .line 344
    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity$3;->this$0:Lcom/eblannft/core/RemoteIdentity;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "finval: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    return-void
.end method
