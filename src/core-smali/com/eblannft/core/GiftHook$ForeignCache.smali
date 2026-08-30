.class final Lcom/eblannft/core/GiftHook$ForeignCache;
.super Ljava/lang/Object;
.source "GiftHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/eblannft/core/GiftHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ForeignCache"
.end annotation


# instance fields
.field byB64:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field giftCount:I

.field recordVersion:J

.field sig:Ljava/lang/String;

.field wrappers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    const-string v0, ""

    iput-object v0, p0, Lcom/eblannft/core/GiftHook$ForeignCache;->sig:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 92
    iput-wide v0, p0, Lcom/eblannft/core/GiftHook$ForeignCache;->recordVersion:J

    const/4 v0, 0x0

    .line 93
    iput v0, p0, Lcom/eblannft/core/GiftHook$ForeignCache;->giftCount:I

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/GiftHook$ForeignCache;->wrappers:Ljava/util/List;

    .line 95
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/GiftHook$ForeignCache;->byB64:Ljava/util/HashMap;

    return-void
.end method

.method synthetic constructor <init>(Lcom/eblannft/core/GiftHook-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/eblannft/core/GiftHook$ForeignCache;-><init>()V

    return-void
.end method
