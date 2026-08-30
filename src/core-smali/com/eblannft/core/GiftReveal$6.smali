.class Lcom/eblannft/core/GiftReveal$6;
.super Ljava/lang/Object;
.source "GiftReveal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftReveal;->doShowSent(Ljava/lang/String;JLjava/lang/String;ZZ)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftReveal;

.field final synthetic val$acc:I

.field final synthetic val$fNavU:Z

.field final synthetic val$fPeerU:J

.field final synthetic val$gift:Ljava/lang/Object;

.field final synthetic val$outgoing:Z


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;IJZZ)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 292
    iput-object p1, p0, Lcom/eblannft/core/GiftReveal$6;->this$0:Lcom/eblannft/core/GiftReveal;

    iput-object p2, p0, Lcom/eblannft/core/GiftReveal$6;->val$gift:Ljava/lang/Object;

    iput p3, p0, Lcom/eblannft/core/GiftReveal$6;->val$acc:I

    iput-wide p4, p0, Lcom/eblannft/core/GiftReveal$6;->val$fPeerU:J

    iput-boolean p6, p0, Lcom/eblannft/core/GiftReveal$6;->val$outgoing:Z

    iput-boolean p7, p0, Lcom/eblannft/core/GiftReveal$6;->val$fNavU:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 294
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftReveal$6;->this$0:Lcom/eblannft/core/GiftReveal;

    iget-object v1, p0, Lcom/eblannft/core/GiftReveal$6;->val$gift:Ljava/lang/Object;

    iget v2, p0, Lcom/eblannft/core/GiftReveal$6;->val$acc:I

    iget-wide v3, p0, Lcom/eblannft/core/GiftReveal$6;->val$fPeerU:J

    iget-boolean v5, p0, Lcom/eblannft/core/GiftReveal$6;->val$outgoing:Z

    iget-boolean v6, p0, Lcom/eblannft/core/GiftReveal$6;->val$fNavU:Z

    invoke-static/range {v0 .. v6}, Lcom/eblannft/core/GiftReveal;->-$$Nest$mpostReveal(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;IJZZ)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return-void

    :catchall_13
    move-exception v0

    .line 295
    iget-object v1, p0, Lcom/eblannft/core/GiftReveal$6;->this$0:Lcom/eblannft/core/GiftReveal;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sentPost(unique) EXC "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-void
.end method
