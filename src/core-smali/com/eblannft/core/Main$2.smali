.class Lcom/eblannft/core/Main$2;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Lcom/eblannft/core/SyncClient$RecordSink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/Main;->init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$rem0:Lcom/eblannft/core/RemoteIdentity;


# direct methods
.method constructor <init>(Lcom/eblannft/core/RemoteIdentity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 104
    iput-object p1, p0, Lcom/eblannft/core/Main$2;->val$rem0:Lcom/eblannft/core/RemoteIdentity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRecord(JLorg/json/JSONObject;)V
    .registers 5

    .line 105
    iget-object v0, p0, Lcom/eblannft/core/Main$2;->val$rem0:Lcom/eblannft/core/RemoteIdentity;

    invoke-virtual {v0, p1, p2, p3}, Lcom/eblannft/core/RemoteIdentity;->onRecordPulled(JLorg/json/JSONObject;)V

    return-void
.end method
