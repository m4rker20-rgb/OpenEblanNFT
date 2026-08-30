.class Lcom/eblannft/core/GiftReveal$10;
.super Ljava/lang/Object;
.source "GiftReveal.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/GiftReveal;->sheetFireworks(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftReveal;

.field final synthetic val$sheet:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 654
    iput-object p1, p0, Lcom/eblannft/core/GiftReveal$10;->this$0:Lcom/eblannft/core/GiftReveal;

    iput-object p2, p0, Lcom/eblannft/core/GiftReveal$10;->val$sheet:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 657
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/GiftReveal$10;->val$sheet:Ljava/lang/Object;

    const-string v1, "fireworksOverlay"

    invoke-static {v0, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 658
    iget-object v1, p0, Lcom/eblannft/core/GiftReveal$10;->this$0:Lcom/eblannft/core/GiftReveal;

    const-string v2, "start"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v0, v2, v3}, Lcom/eblannft/core/GiftReveal;->-$$Nest$minvokeFlexible(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_19

    :catchall_19
    :cond_19
    return-void
.end method
