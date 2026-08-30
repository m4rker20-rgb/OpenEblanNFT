.class Lcom/eblannft/core/GiftReveal$2;
.super Ljava/lang/Object;
.source "GiftReveal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftReveal;->showPurchase(Ljava/lang/String;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftReveal;

.field final synthetic val$b64:Ljava/lang/String;

.field final synthetic val$priceStars:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/eblannft/core/GiftReveal$2;->this$0:Lcom/eblannft/core/GiftReveal;

    iput-object p2, p0, Lcom/eblannft/core/GiftReveal$2;->val$b64:Ljava/lang/String;

    iput-wide p3, p0, Lcom/eblannft/core/GiftReveal$2;->val$priceStars:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 73
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftReveal$2;->this$0:Lcom/eblannft/core/GiftReveal;

    iget-object v1, p0, Lcom/eblannft/core/GiftReveal$2;->val$b64:Ljava/lang/String;

    iget-wide v2, p0, Lcom/eblannft/core/GiftReveal$2;->val$priceStars:J

    invoke-static {v0, v1, v2, v3}, Lcom/eblannft/core/GiftReveal;->-$$Nest$mdoShowPurchase(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    iget-object v0, p0, Lcom/eblannft/core/GiftReveal$2;->this$0:Lcom/eblannft/core/GiftReveal;

    iget-wide v1, v0, Lcom/eblannft/core/GiftReveal;->shown:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/eblannft/core/GiftReveal;->shown:J
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    return-void

    :catchall_16
    move-exception v0

    .line 74
    iget-object v1, p0, Lcom/eblannft/core/GiftReveal$2;->this$0:Lcom/eblannft/core/GiftReveal;

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buyEXC "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-void
.end method
