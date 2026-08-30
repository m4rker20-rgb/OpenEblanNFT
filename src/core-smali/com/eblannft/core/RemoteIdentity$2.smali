.class Lcom/eblannft/core/RemoteIdentity$2;
.super Ljava/lang/Object;
.source "RemoteIdentity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/RemoteIdentity;->scheduleAnnounce(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/RemoteIdentity;

.field final synthetic val$uid:J


# direct methods
.method constructor <init>(Lcom/eblannft/core/RemoteIdentity;J)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 201
    iput-object p1, p0, Lcom/eblannft/core/RemoteIdentity$2;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iput-wide p2, p0, Lcom/eblannft/core/RemoteIdentity$2;->val$uid:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 202
    iget-object v0, p0, Lcom/eblannft/core/RemoteIdentity$2;->this$0:Lcom/eblannft/core/RemoteIdentity;

    iget-wide v1, p0, Lcom/eblannft/core/RemoteIdentity$2;->val$uid:J

    invoke-static {v0, v1, v2}, Lcom/eblannft/core/RemoteIdentity;->-$$Nest$mannounceNow(Lcom/eblannft/core/RemoteIdentity;J)V

    return-void
.end method
