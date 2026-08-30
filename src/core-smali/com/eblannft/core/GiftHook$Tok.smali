.class final Lcom/eblannft/core/GiftHook$Tok;
.super Ljava/lang/Object;
.source "GiftHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/eblannft/core/GiftHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Tok"
.end annotation


# instance fields
.field final savedId:J

.field final slug:Ljava/lang/String;

.field final uniqueId:J


# direct methods
.method constructor <init>(JJLjava/lang/String;)V
    .registers 6

    .line 1796
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    iput-wide p3, p0, Lcom/eblannft/core/GiftHook$Tok;->uniqueId:J

    iput-object p5, p0, Lcom/eblannft/core/GiftHook$Tok;->slug:Ljava/lang/String;

    return-void
.end method
