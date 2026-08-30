.class Lcom/eblannft/core/GiftHook$22;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->interceptBuy(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$baseId:J

.field final synthetic val$num:J

.field final synthetic val$priceStars:J

.field final synthetic val$rawB64:Ljava/lang/String;

.field final synthetic val$realSlug:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;

.field final synthetic val$toFriend:Z

.field final synthetic val$toId:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;JJZ)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1151
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$22;->this$0:Lcom/eblannft/core/GiftHook;

    iput-object p2, p0, Lcom/eblannft/core/GiftHook$22;->val$rawB64:Ljava/lang/String;

    iput-wide p3, p0, Lcom/eblannft/core/GiftHook$22;->val$baseId:J

    iput-wide p5, p0, Lcom/eblannft/core/GiftHook$22;->val$num:J

    iput-object p7, p0, Lcom/eblannft/core/GiftHook$22;->val$realSlug:Ljava/lang/String;

    iput-object p8, p0, Lcom/eblannft/core/GiftHook$22;->val$title:Ljava/lang/String;

    iput-wide p9, p0, Lcom/eblannft/core/GiftHook$22;->val$priceStars:J

    iput-wide p11, p0, Lcom/eblannft/core/GiftHook$22;->val$toId:J

    iput-boolean p13, p0, Lcom/eblannft/core/GiftHook$22;->val$toFriend:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .line 1153
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftHook$22;->this$0:Lcom/eblannft/core/GiftHook;

    iget-object v1, p0, Lcom/eblannft/core/GiftHook$22;->val$rawB64:Ljava/lang/String;

    iget-wide v2, p0, Lcom/eblannft/core/GiftHook$22;->val$baseId:J

    iget-wide v4, p0, Lcom/eblannft/core/GiftHook$22;->val$num:J

    iget-object v6, p0, Lcom/eblannft/core/GiftHook$22;->val$realSlug:Ljava/lang/String;

    iget-object v7, p0, Lcom/eblannft/core/GiftHook$22;->val$title:Ljava/lang/String;

    iget-wide v8, p0, Lcom/eblannft/core/GiftHook$22;->val$priceStars:J

    iget-wide v10, p0, Lcom/eblannft/core/GiftHook$22;->val$toId:J

    iget-boolean v12, p0, Lcom/eblannft/core/GiftHook$22;->val$toFriend:Z

    invoke-static/range {v0 .. v12}, Lcom/eblannft/core/GiftHook;->-$$Nest$mbuyPersist(Lcom/eblannft/core/GiftHook;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;JJZ)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception v0

    .line 1154
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$22;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buyBg: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method
