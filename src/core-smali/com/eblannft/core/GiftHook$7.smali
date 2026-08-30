.class Lcom/eblannft/core/GiftHook$7;
.super Ljava/lang/Object;
.source "GiftHook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftHook;->applyResaleUpdate(Lcom/eblannft/core/GiftHook$Inj;JJ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;

.field final synthetic val$nanoton:J

.field final synthetic val$stars:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;JJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 514
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$7;->this$0:Lcom/eblannft/core/GiftHook;

    iput-wide p2, p0, Lcom/eblannft/core/GiftHook$7;->val$stars:J

    iput-wide p4, p0, Lcom/eblannft/core/GiftHook$7;->val$nanoton:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    const-string v0, "resale[stars="

    .line 517
    :try_start_2
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$7;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v1}, Lcom/eblannft/core/GiftHook;->-$$Nest$fgetstore(Lcom/eblannft/core/GiftHook;)Lcom/eblannft/core/Store;

    move-result-object v1

    const-string v2, "resale"

    invoke-virtual {v1, v2}, Lcom/eblannft/core/Store;->saveRoot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 518
    iget-object v2, p0, Lcom/eblannft/core/GiftHook$7;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-virtual {v2}, Lcom/eblannft/core/GiftHook;->reloadSelfGifts()V

    .line 519
    iget-object v2, p0, Lcom/eblannft/core/GiftHook$7;->this$0:Lcom/eblannft/core/GiftHook;

    iget-wide v3, p0, Lcom/eblannft/core/GiftHook$7;->val$stars:J

    iget-wide v5, p0, Lcom/eblannft/core/GiftHook$7;->val$nanoton:J

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " nton="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/eblannft/core/GiftHook;->lastResellDiag:Ljava/lang/String;
    :try_end_42
    .catchall {:try_start_2 .. :try_end_42} :catchall_43

    return-void

    :catchall_43
    move-exception v0

    .line 520
    iget-object v1, p0, Lcom/eblannft/core/GiftHook$7;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "resellBg: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method
