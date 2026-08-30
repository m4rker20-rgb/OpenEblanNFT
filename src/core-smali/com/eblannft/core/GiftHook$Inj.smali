.class final Lcom/eblannft/core/GiftHook$Inj;
.super Ljava/lang/Object;
.source "GiftHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/eblannft/core/GiftHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Inj"
.end annotation


# instance fields
.field final entry:Lorg/json/JSONObject;

.field final giftId:J

.field final inner:Ljava/lang/Object;

.field final unique:Z

.field final wrapper:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Ljava/lang/Object;Ljava/lang/Object;JZ)V
    .registers 7

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 159
    iput-object p1, p0, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    iput-object p3, p0, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    iput-wide p4, p0, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    iput-boolean p6, p0, Lcom/eblannft/core/GiftHook$Inj;->unique:Z

    return-void
.end method
