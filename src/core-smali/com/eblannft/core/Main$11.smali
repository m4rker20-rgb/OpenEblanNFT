.class Lcom/eblannft/core/Main$11;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/Main;->installProfileHook()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/Main;

.field final synthetic val$paCls:Ljava/lang/Class;

.field final synthetic val$self:Lcom/eblannft/core/Main;


# direct methods
.method constructor <init>(Lcom/eblannft/core/Main;Ljava/lang/Class;Lcom/eblannft/core/Main;)V
    .registers 4

    .line 484
    iput-object p1, p0, Lcom/eblannft/core/Main$11;->this$0:Lcom/eblannft/core/Main;

    iput-object p2, p0, Lcom/eblannft/core/Main$11;->val$paCls:Ljava/lang/Class;

    iput-object p3, p0, Lcom/eblannft/core/Main$11;->val$self:Lcom/eblannft/core/Main;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected afterHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 487
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/Main$11;->val$paCls:Ljava/lang/Class;

    iget-object v1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/eblannft/core/Main$11;->val$self:Lcom/eblannft/core/Main;

    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/eblannft/core/Main;->-$$Nest$monProfileResume(Lcom/eblannft/core/Main;Ljava/lang/Object;)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_11

    :catchall_11
    :cond_11
    return-void
.end method
