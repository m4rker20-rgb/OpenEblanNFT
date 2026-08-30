.class Lcom/eblannft/core/GiftReveal$7;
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

.field final synthetic val$fComment:Ljava/lang/String;

.field final synthetic val$fNav:Z

.field final synthetic val$fPeer:J

.field final synthetic val$gift:Ljava/lang/Object;

.field final synthetic val$outgoing:Z


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;Ljava/lang/String;IJZZ)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 305
    iput-object p1, p0, Lcom/eblannft/core/GiftReveal$7;->this$0:Lcom/eblannft/core/GiftReveal;

    iput-object p2, p0, Lcom/eblannft/core/GiftReveal$7;->val$gift:Ljava/lang/Object;

    iput-object p3, p0, Lcom/eblannft/core/GiftReveal$7;->val$fComment:Ljava/lang/String;

    iput p4, p0, Lcom/eblannft/core/GiftReveal$7;->val$acc:I

    iput-wide p5, p0, Lcom/eblannft/core/GiftReveal$7;->val$fPeer:J

    iput-boolean p7, p0, Lcom/eblannft/core/GiftReveal$7;->val$outgoing:Z

    iput-boolean p8, p0, Lcom/eblannft/core/GiftReveal$7;->val$fNav:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 307
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftReveal$7;->this$0:Lcom/eblannft/core/GiftReveal;

    iget-object v1, p0, Lcom/eblannft/core/GiftReveal$7;->val$gift:Ljava/lang/Object;

    iget-object v2, p0, Lcom/eblannft/core/GiftReveal$7;->val$fComment:Ljava/lang/String;

    iget v3, p0, Lcom/eblannft/core/GiftReveal$7;->val$acc:I

    iget-wide v4, p0, Lcom/eblannft/core/GiftReveal$7;->val$fPeer:J

    iget-boolean v6, p0, Lcom/eblannft/core/GiftReveal$7;->val$outgoing:Z

    iget-boolean v7, p0, Lcom/eblannft/core/GiftReveal$7;->val$fNav:Z

    invoke-static/range {v0 .. v7}, Lcom/eblannft/core/GiftReveal;->-$$Nest$mpostSentReveal(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;Ljava/lang/String;IJZZ)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-void

    :catchall_15
    move-exception v0

    .line 308
    iget-object v1, p0, Lcom/eblannft/core/GiftReveal$7;->this$0:Lcom/eblannft/core/GiftReveal;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sentPost EXC "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-void
.end method
