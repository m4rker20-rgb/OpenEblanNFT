.class Lcom/eblannft/core/GiftHook$20;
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

.field final synthetic val$giftB64:Ljava/lang/String;

.field final synthetic val$giftComment:Ljava/lang/String;

.field final synthetic val$recipient:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;JLjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1007
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$20;->this$0:Lcom/eblannft/core/GiftHook;

    iput-object p2, p0, Lcom/eblannft/core/GiftHook$20;->val$giftB64:Ljava/lang/String;

    iput-wide p3, p0, Lcom/eblannft/core/GiftHook$20;->val$recipient:J

    iput-object p5, p0, Lcom/eblannft/core/GiftHook$20;->val$giftComment:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 1009
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$20;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetreveal(Lcom/eblannft/core/GiftHook;)Lcom/eblannft/core/GiftReveal;

    move-result-object v1

    iget-object v2, p0, Lcom/eblannft/core/GiftHook$20;->val$giftB64:Ljava/lang/String;

    iget-wide v3, p0, Lcom/eblannft/core/GiftHook$20;->val$recipient:J

    iget-object v5, p0, Lcom/eblannft/core/GiftHook$20;->val$giftComment:Ljava/lang/String;

    const/4 v6, 0x1

    const/4 v7, 0x1

    invoke-virtual/range {v1 .. v7}, Lcom/eblannft/core/GiftReveal;->showSent(Ljava/lang/String;JLjava/lang/String;ZZ)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    return-void

    :catchall_12
    move-exception v0

    .line 1010
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$20;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sendReveal: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method
