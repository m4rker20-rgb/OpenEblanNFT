.class Lcom/eblannft/core/GiftReveal$1;
.super Ljava/lang/Object;
.source "GiftReveal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftReveal;->show(Ljava/lang/String;JLjava/lang/String;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftReveal;

.field final synthetic val$b64:Ljava/lang/String;

.field final synthetic val$navigate:Z

.field final synthetic val$outgoing:Z

.field final synthetic val$peerId:J

.field final synthetic val$peerName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;JLjava/lang/String;ZZ)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/eblannft/core/GiftReveal$1;->this$0:Lcom/eblannft/core/GiftReveal;

    iput-object p2, p0, Lcom/eblannft/core/GiftReveal$1;->val$b64:Ljava/lang/String;

    iput-wide p3, p0, Lcom/eblannft/core/GiftReveal$1;->val$peerId:J

    iput-object p5, p0, Lcom/eblannft/core/GiftReveal$1;->val$peerName:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/eblannft/core/GiftReveal$1;->val$outgoing:Z

    iput-boolean p7, p0, Lcom/eblannft/core/GiftReveal$1;->val$navigate:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 49
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftReveal$1;->this$0:Lcom/eblannft/core/GiftReveal;

    iget-object v1, p0, Lcom/eblannft/core/GiftReveal$1;->val$b64:Ljava/lang/String;

    iget-wide v2, p0, Lcom/eblannft/core/GiftReveal$1;->val$peerId:J

    iget-object v4, p0, Lcom/eblannft/core/GiftReveal$1;->val$peerName:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/eblannft/core/GiftReveal$1;->val$outgoing:Z

    iget-boolean v6, p0, Lcom/eblannft/core/GiftReveal$1;->val$navigate:Z

    invoke-static/range {v0 .. v6}, Lcom/eblannft/core/GiftReveal;->-$$Nest$mdoShow(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;JLjava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    iget-object v0, p0, Lcom/eblannft/core/GiftReveal$1;->this$0:Lcom/eblannft/core/GiftReveal;

    iget-wide v1, v0, Lcom/eblannft/core/GiftReveal;->shown:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/eblannft/core/GiftReveal;->shown:J
    :try_end_1b
    .catchall {:try_start_0 .. :try_end_1b} :catchall_1c

    return-void

    :catchall_1c
    move-exception v0

    .line 50
    iget-object v1, p0, Lcom/eblannft/core/GiftReveal$1;->this$0:Lcom/eblannft/core/GiftReveal;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "EXC "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-void
.end method
