.class Lcom/eblannft/core/GiftHook$23;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "GiftHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->installChatOpenHook()Ljava/lang/String;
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

    .line 1345
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$23;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1348
    :try_start_0
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    const-string v0, "getDialogId"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v2, v1}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 1349
    instance-of v0, p1, Ljava/lang/Number;

    if-nez v0, :cond_12

    return-void

    .line 1350
    :cond_12
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 1351
    iget-object p1, p0, Lcom/eblannft/core/GiftHook$23;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetreveal(Lcom/eblannft/core/GiftHook;)Lcom/eblannft/core/GiftReveal;

    move-result-object p1

    if-eqz p1, :cond_29

    iget-object p1, p0, Lcom/eblannft/core/GiftHook$23;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetreveal(Lcom/eblannft/core/GiftHook;)Lcom/eblannft/core/GiftReveal;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/eblannft/core/GiftReveal;->onChatBecameVisible(J)V

    .line 1352
    :cond_29
    iget-object p1, p0, Lcom/eblannft/core/GiftHook$23;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1, v0, v1}, Lcom/eblannft/core/GiftHook;->-$$Nest$mmaybeHideSpamBar(Lcom/eblannft/core/GiftHook;J)V
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_2f

    return-void

    :catchall_2f
    move-exception p1

    .line 1353
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$23;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "chatOpen: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method
