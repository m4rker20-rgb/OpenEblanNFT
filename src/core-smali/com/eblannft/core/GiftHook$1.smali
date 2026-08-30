.class Lcom/eblannft/core/GiftHook$1;
.super Ljava/util/LinkedHashMap;
.source "GiftHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/eblannft/core/GiftHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/Long;",
        "Lcom/eblannft/core/GiftHook$ForeignCache;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/eblannft/core/GiftHook;


# direct methods
.method constructor <init>(Lcom/eblannft/core/GiftHook;IFZ)V
    .registers 5

    .line 72
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$1;->this$0:Lcom/eblannft/core/GiftHook;

    invoke-direct {p0, p2, p3, p4}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Long;",
            "Lcom/eblannft/core/GiftHook$ForeignCache;",
            ">;)Z"
        }
    .end annotation

    .line 74
    invoke-virtual {p0}, Lcom/eblannft/core/GiftHook$1;->size()I

    move-result p1

    const/16 v0, 0x60

    if-le p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method
