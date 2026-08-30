.class final Lcom/eblannft/core/Badges$Badge;
.super Ljava/lang/Object;
.source "Badges.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/eblannft/core/Badges;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Badge"
.end annotation


# instance fields
.field volatile cachedBv:Ljava/lang/Object;

.field final entityId:J

.field final icon:J

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(JJLjava/lang/String;)V
    .registers 6

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-wide p1, p0, Lcom/eblannft/core/Badges$Badge;->entityId:J

    .line 28
    iput-wide p3, p0, Lcom/eblannft/core/Badges$Badge;->icon:J

    if-nez p5, :cond_b

    .line 29
    const-string p5, ""

    :cond_b
    iput-object p5, p0, Lcom/eblannft/core/Badges$Badge;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method bv()Ljava/lang/Object;
    .registers 4

    .line 32
    iget-object v0, p0, Lcom/eblannft/core/Badges$Badge;->cachedBv:Ljava/lang/Object;

    if-nez v0, :cond_e

    .line 33
    iget-wide v0, p0, Lcom/eblannft/core/Badges$Badge;->icon:J

    iget-object v2, p0, Lcom/eblannft/core/Badges$Badge;->text:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/eblannft/core/Verification;->build(JLjava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/Badges$Badge;->cachedBv:Ljava/lang/Object;

    :cond_e
    return-object v0
.end method
