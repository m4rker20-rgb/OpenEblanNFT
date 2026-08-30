.class Lcom/eblannft/core/GiftReveal$9;
.super Ljava/lang/Object;
.source "GiftReveal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftReveal;->onChatBecameVisible(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftReveal;


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftReveal;)V
    .registers 2

    .line 568
    iput-object p1, p0, Lcom/eblannft/core/GiftReveal$9;->this$0:Lcom/eblannft/core/GiftReveal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 568
    iget-object v0, p0, Lcom/eblannft/core/GiftReveal$9;->this$0:Lcom/eblannft/core/GiftReveal;

    invoke-static {v0}, Lcom/eblannft/core/GiftReveal;->-$$Nest$mtriggerFireworks(Lcom/eblannft/core/GiftReveal;)V

    return-void
.end method
