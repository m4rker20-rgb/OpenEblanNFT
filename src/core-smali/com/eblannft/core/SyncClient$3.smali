.class Lcom/eblannft/core/SyncClient$3;
.super Ljava/lang/Object;
.source "SyncClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/SyncClient;->pushNowAsync()Ljava/lang/String;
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

    .line 201
    iput-object p1, p0, Lcom/eblannft/core/SyncClient$3;->this$0:Lcom/eblannft/core/SyncClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 202
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/SyncClient$3;->this$0:Lcom/eblannft/core/SyncClient;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/eblannft/core/SyncClient;->pushOnce(Z)Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_6

    :catchall_6
    return-void
.end method
