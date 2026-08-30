.class Lcom/eblannft/core/SyncClient$2;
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

    .line 150
    iput-object p1, p0, Lcom/eblannft/core/SyncClient$2;->this$0:Lcom/eblannft/core/SyncClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 151
    iget-object v0, p0, Lcom/eblannft/core/SyncClient$2;->this$0:Lcom/eblannft/core/SyncClient;

    invoke-static {v0}, Lcom/eblannft/core/SyncClient;->-$$Nest$mpullLoop(Lcom/eblannft/core/SyncClient;)V

    return-void
.end method
