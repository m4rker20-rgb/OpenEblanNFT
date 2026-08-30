.class Lcom/eblannft/core/Main$5;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/Main;->switchToSlot(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/Main;

.field final synthetic val$gh:Lcom/eblannft/core/GiftHook;


# direct methods
.method constructor <init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/GiftHook;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 253
    iput-object p1, p0, Lcom/eblannft/core/Main$5;->this$0:Lcom/eblannft/core/Main;

    iput-object p2, p0, Lcom/eblannft/core/Main$5;->val$gh:Lcom/eblannft/core/GiftHook;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 253
    iget-object v0, p0, Lcom/eblannft/core/Main$5;->val$gh:Lcom/eblannft/core/GiftHook;

    invoke-virtual {v0}, Lcom/eblannft/core/GiftHook;->warmInjection()V

    return-void
.end method
