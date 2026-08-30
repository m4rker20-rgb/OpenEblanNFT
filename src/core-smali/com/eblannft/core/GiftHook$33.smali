.class Lcom/eblannft/core/GiftHook$33;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->doResolveSender(Ljava/lang/String;)V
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

    .line 2603
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$33;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    .line 2606
    :try_start_0
    const-string p1, "run"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_82

    if-eqz p3, :cond_82

    array-length p1, p3

    const/4 p2, 0x1

    if-lt p1, p2, :cond_82

    const/4 p1, 0x0

    aget-object p3, p3, p1

    if-eqz p3, :cond_82

    .line 2607
    const-string v0, "users"

    invoke-static {p3, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    .line 2608
    instance-of v0, p3, Ljava/util/List;

    if-eqz v0, :cond_82

    move-object v0, p3

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_82

    .line 2609
    const-string v0, "org.telegram.messenger.UserConfig"

    const-string v1, "selectedAccount"

    invoke-static {v0, v1, p1}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 2610
    const-string v1, "org.telegram.messenger.MessagesController"

    const-string v2, "getInstance"

    new-array v3, p2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v4, p2, [Ljava/lang/Object;

    aput-object v0, v4, p1

    invoke-static {v1, v2, v3, v4}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_82

    .line 2611
    const-string v1, "putUsers"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/util/ArrayList;

    aput-object v4, v3, p1

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, p2

    new-instance v4, Ljava/util/ArrayList;

    check-cast p3, Ljava/util/List;

    invoke-direct {v4, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-array p3, v2, [Ljava/lang/Object;

    aput-object v4, p3, p1

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object p1, p3, p2

    invoke-static {v0, v1, v3, p3}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_69
    .catchall {:try_start_0 .. :try_end_69} :catchall_6a

    goto :goto_82

    :catchall_6a
    move-exception p1

    .line 2616
    iget-object p2, p0, Lcom/eblannft/core/GiftHook$33;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "resolveCb: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :cond_82
    :goto_82
    const/4 p1, 0x0

    return-object p1
.end method
