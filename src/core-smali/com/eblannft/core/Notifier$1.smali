.class Lcom/eblannft/core/Notifier$1;
.super Ljava/lang/Object;
.source "Notifier.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/Notifier;->postUserInfo(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/Notifier;

.field final synthetic val$userFull:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/eblannft/core/Notifier;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lcom/eblannft/core/Notifier$1;->this$0:Lcom/eblannft/core/Notifier;

    iput-object p2, p0, Lcom/eblannft/core/Notifier$1;->val$userFull:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 42
    const-string v0, "org.telegram.messenger.MessagesController"

    const-string v1, "org.telegram.messenger.NotificationCenter"

    :try_start_4
    const-string v2, "org.telegram.messenger.UserConfig"

    const-string v3, "selectedAccount"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    .line 43
    const-string v3, "getInstance"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v7, v5, [Ljava/lang/Object;

    aput-object v2, v7, v4

    invoke-static {v1, v3, v6, v7}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_25

    return-void

    .line 45
    :cond_25
    const-string v3, "UPDATE_MASK_EMOJI_STATUS"

    const/high16 v6, 0x80000

    invoke-static {v0, v3, v6}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    const-string v6, "UPDATE_MASK_NAME"

    const/4 v7, 0x2

    invoke-static {v0, v6, v7}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    or-int/2addr v0, v3

    .line 46
    iget-object v3, p0, Lcom/eblannft/core/Notifier$1;->this$0:Lcom/eblannft/core/Notifier;

    const-string v6, "updateInterfaces"

    invoke-static {v1, v6, v4}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v8, v5, [Ljava/lang/Object;

    aput-object v0, v8, v4

    invoke-static {v3, v2, v6, v8}, Lcom/eblannft/core/Notifier;->-$$Nest$mpost(Lcom/eblannft/core/Notifier;Ljava/lang/Object;I[Ljava/lang/Object;)V

    .line 47
    const-string v0, "userInfoDidLoad"

    invoke-static {v1, v0, v4}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_65

    .line 48
    iget-object v1, p0, Lcom/eblannft/core/Notifier$1;->this$0:Lcom/eblannft/core/Notifier;

    invoke-static {v1}, Lcom/eblannft/core/Notifier;->-$$Nest$fgetmyId(Lcom/eblannft/core/Notifier;)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-object v6, p0, Lcom/eblannft/core/Notifier$1;->val$userFull:Ljava/lang/Object;

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v3, v7, v4

    aput-object v6, v7, v5

    invoke-static {v1, v2, v0, v7}, Lcom/eblannft/core/Notifier;->-$$Nest$mpost(Lcom/eblannft/core/Notifier;Ljava/lang/Object;I[Ljava/lang/Object;)V

    .line 49
    :cond_65
    iget-object v0, p0, Lcom/eblannft/core/Notifier$1;->this$0:Lcom/eblannft/core/Notifier;

    iget-wide v1, v0, Lcom/eblannft/core/Notifier;->posts:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/eblannft/core/Notifier;->posts:J
    :try_end_6e
    .catchall {:try_start_4 .. :try_end_6e} :catchall_6f

    return-void

    :catchall_6f
    move-exception v0

    .line 50
    iget-object v1, p0, Lcom/eblannft/core/Notifier$1;->this$0:Lcom/eblannft/core/Notifier;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "postUserInfo: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/Notifier;->lastError:Ljava/lang/String;

    return-void
.end method
