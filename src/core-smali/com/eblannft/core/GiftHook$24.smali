.class Lcom/eblannft/core/GiftHook$24;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->interceptTransfer(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$entry:Lorg/json/JSONObject;

.field final synthetic val$gid:J

.field final synthetic val$slug:Ljava/lang/String;

.field final synthetic val$toUid:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;Lorg/json/JSONObject;JLjava/lang/String;J)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1437
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$24;->this$0:Lcom/eblannft/core/GiftHook;

    iput-object p2, p0, Lcom/eblannft/core/GiftHook$24;->val$entry:Lorg/json/JSONObject;

    iput-wide p3, p0, Lcom/eblannft/core/GiftHook$24;->val$gid:J

    iput-object p5, p0, Lcom/eblannft/core/GiftHook$24;->val$slug:Ljava/lang/String;

    iput-wide p6, p0, Lcom/eblannft/core/GiftHook$24;->val$toUid:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1439
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$24;->this$0:Lcom/eblannft/core/GiftHook;

    iget-object v1, p0, Lcom/eblannft/core/GiftHook$24;->val$entry:Lorg/json/JSONObject;

    iget-wide v2, p0, Lcom/eblannft/core/GiftHook$24;->val$gid:J

    iget-object v4, p0, Lcom/eblannft/core/GiftHook$24;->val$slug:Ljava/lang/String;

    iget-wide v5, p0, Lcom/eblannft/core/GiftHook$24;->val$toUid:J

    invoke-static/range {v0 .. v6}, Lcom/eblannft/core/GiftHook;->-$$Nest$mtransferPushRemove(Lcom/eblannft/core/GiftHook;Lorg/json/JSONObject;JLjava/lang/String;J)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    return-void

    :catchall_e
    move-exception v0

    .line 1440
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$24;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "doXferBg: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method
