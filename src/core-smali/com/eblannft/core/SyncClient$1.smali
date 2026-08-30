.class Lcom/eblannft/core/SyncClient$1;
.super Ljava/lang/Object;
.source "SyncClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/SyncClient;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/SyncClient;


# direct methods
.method constructor <init>(Lcom/eblannft/core/SyncClient;)V
    .registers 2

    .line 145
    iput-object p1, p0, Lcom/eblannft/core/SyncClient$1;->this$0:Lcom/eblannft/core/SyncClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 146
    iget-object v0, p0, Lcom/eblannft/core/SyncClient$1;->this$0:Lcom/eblannft/core/SyncClient;

    invoke-static {v0}, Lcom/eblannft/core/SyncClient;->-$$Nest$mpushLoop(Lcom/eblannft/core/SyncClient;)V

    return-void
.end method
