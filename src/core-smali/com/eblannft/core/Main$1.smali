.class Lcom/eblannft/core/Main$1;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Lcom/eblannft/core/SyncClient$TransferSink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/eblannft/core/Main;->init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$self:Lcom/eblannft/core/Main;


# direct methods
.method constructor <init>(Lcom/eblannft/core/Main;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 98
    iput-object p1, p0, Lcom/eblannft/core/Main$1;->val$self:Lcom/eblannft/core/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 3

    .line 99
    iget-object v0, p0, Lcom/eblannft/core/Main$1;->val$self:Lcom/eblannft/core/Main;

    invoke-virtual {v0, p1}, Lcom/eblannft/core/Main;->applyTransfer(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
