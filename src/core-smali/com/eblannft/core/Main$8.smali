.class Lcom/eblannft/core/Main$8;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/Main;->installHooks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/Main;

.field final synthetic val$bg:Lcom/eblannft/core/Badges;


# direct methods
.method constructor <init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/Badges;)V
    .registers 3

    .line 384
    iput-object p1, p0, Lcom/eblannft/core/Main$8;->this$0:Lcom/eblannft/core/Main;

    iput-object p2, p0, Lcom/eblannft/core/Main$8;->val$bg:Lcom/eblannft/core/Badges;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 386
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/Main$8;->val$bg:Lcom/eblannft/core/Badges;

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->getResult()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/eblannft/core/Badges;->applyChat(Ljava/lang/Object;)Z
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_b

    :catchall_b
    :cond_b
    return-void
.end method
