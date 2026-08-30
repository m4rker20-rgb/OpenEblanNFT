.class Lcom/eblannft/core/GiftHook$19;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->interceptSendGift(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$fargs:[Ljava/lang/Object;

.field final synthetic val$fgift:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;[Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 996
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$19;->this$0:Lcom/eblannft/core/GiftHook;

    iput-object p2, p0, Lcom/eblannft/core/GiftHook$19;->val$fargs:[Ljava/lang/Object;

    iput-object p3, p0, Lcom/eblannft/core/GiftHook$19;->val$fgift:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 998
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$19;->val$fargs:[Ljava/lang/Object;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_30

    aget-object v3, v0, v2

    .line 999
    iget-object v4, p0, Lcom/eblannft/core/GiftHook$19;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v4, v3}, Lcom/eblannft/core/GiftHook;->-$$Nest$misCallback2(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    iget-object v0, p0, Lcom/eblannft/core/GiftHook$19;->this$0:Lcom/eblannft/core/GiftHook;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v2, 0x0

    invoke-static {v0, v3, v1, v2}, Lcom/eblannft/core/GiftHook;->-$$Nest$mrunCallback2(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_19
    if-eqz v3, :cond_2d

    .line 1000
    iget-object v4, p0, Lcom/eblannft/core/GiftHook$19;->val$fgift:Ljava/lang/Object;

    if-eq v3, v4, :cond_2d

    iget-object v4, p0, Lcom/eblannft/core/GiftHook$19;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v4, v3}, Lcom/eblannft/core/GiftHook;->-$$Nest$misCallback1(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    iget-object v0, p0, Lcom/eblannft/core/GiftHook$19;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0, v3}, Lcom/eblannft/core/GiftHook;->-$$Nest$minvokeCallbackSuccess(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;)V

    return-void

    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_30
    return-void
.end method
