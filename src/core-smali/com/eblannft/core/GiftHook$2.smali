.class Lcom/eblannft/core/GiftHook$2;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "GiftHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->install()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$di:I


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;I)V
    .registers 3

    .line 239
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$2;->this$0:Lcom/eblannft/core/GiftHook;

    iput p2, p0, Lcom/eblannft/core/GiftHook$2;->val$di:I

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 242
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$2;->this$0:Lcom/eblannft/core/GiftHook;

    iget v1, p0, Lcom/eblannft/core/GiftHook$2;->val$di:I

    invoke-static {v0, p1, v1}, Lcom/eblannft/core/GiftHook;->-$$Nest$monSend(Lcom/eblannft/core/GiftHook;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;I)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    return-void

    :catchall_8
    move-exception p1

    iget-object v0, p0, Lcom/eblannft/core/GiftHook$2;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "before: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method
