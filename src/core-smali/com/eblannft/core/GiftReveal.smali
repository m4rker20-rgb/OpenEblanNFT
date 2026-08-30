.class final Lcom/eblannft/core/GiftReveal;
.super Ljava/lang/Object;
.source "GiftReveal.java"


# static fields
.field private static final AU:Ljava/lang/String; = "org.telegram.messenger.AndroidUtilities"

.field private static final FLAG_FROM_ID:I = 0x100

.field private static final FLAG_OUT:I = 0x2

.field private static final FLAG_RESALE_AMOUNT:I = 0x100

.field private static final LA:Ljava/lang/String; = "org.telegram.ui.LaunchActivity"

.field private static final MC:Ljava/lang/String; = "org.telegram.messenger.MessagesController"

.field private static final MO:Ljava/lang/String; = "org.telegram.messenger.MessageObject"

.field private static final MS:Ljava/lang/String; = "org.telegram.messenger.MessagesStorage"

.field private static final NO_MATCH:Ljava/lang/Object;

.field private static final TL_ACTION:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_messageActionStarGiftUnique"

.field private static final TL_ACTION_SENT:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_messageActionStarGift"

.field private static final TL_MSG_SERVICE:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_messageService"

.field private static final TL_PEER_USER:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_peerUser"

.field private static final TL_STARS_AMOUNT:Ljava/lang/String; = "org.telegram.tgnet.tl.TL_stars$TL_starsAmount"

.field private static final TL_TWE:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_textWithEntities"

.field private static final UC:Ljava/lang/String; = "org.telegram.messenger.UserConfig"


# instance fields
.field volatile lastResult:Ljava/lang/String;

.field private final pendingConfetti:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field volatile shown:J


# direct methods
.method static bridge synthetic -$$Nest$mdoShow(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;JLjava/lang/String;ZZ)Ljava/lang/String;
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/eblannft/core/GiftReveal;->doShow(Ljava/lang/String;JLjava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdoShowBoughtFor(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;JJZ)Ljava/lang/String;
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/eblannft/core/GiftReveal;->doShowBoughtFor(Ljava/lang/String;JJZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdoShowPurchase(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;J)Ljava/lang/String;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/eblannft/core/GiftReveal;->doShowPurchase(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdoShowSent(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;JLjava/lang/String;ZZ)Ljava/lang/String;
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/eblannft/core/GiftReveal;->doShowSent(Ljava/lang/String;JLjava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minvokeFlexible(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpostPurchaseCard(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;IJJ)Ljava/lang/String;
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/eblannft/core/GiftReveal;->postPurchaseCard(Ljava/lang/Object;IJJ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpostReveal(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;IJZZ)Ljava/lang/String;
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/eblannft/core/GiftReveal;->postReveal(Ljava/lang/Object;IJZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpostSentReveal(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;Ljava/lang/String;IJZZ)Ljava/lang/String;
    .registers 8

    invoke-direct/range {p0 .. p7}, Lcom/eblannft/core/GiftReveal;->postSentReveal(Ljava/lang/Object;Ljava/lang/String;IJZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mtriggerFireworks(Lcom/eblannft/core/GiftReveal;)V
    .registers 1

    invoke-direct {p0}, Lcom/eblannft/core/GiftReveal;->triggerFireworks()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 736
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/eblannft/core/GiftReveal;->NO_MATCH:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .registers 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 34
    iput-wide v0, p0, Lcom/eblannft/core/GiftReveal;->shown:J

    .line 35
    const-string v0, "(none)"

    iput-object v0, p0, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    .line 556
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 557
    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/GiftReveal;->pendingConfetti:Ljava/util/Set;

    return-void
.end method

.method private armConfetti(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_f

    .line 559
    iget-object v0, p0, Lcom/eblannft/core/GiftReveal;->pendingConfetti:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_f
    return-void
.end method

.method private buildPeerUser(J)Ljava/lang/Object;
    .registers 5

    .line 690
    const-string v0, "org.telegram.tgnet.TLRPC$TL_peerUser"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 691
    const-string v1, "user_id"

    invoke-static {v0, v1, p1, p2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    :cond_d
    return-object v0
.end method

.method private buildTextWithEntities(Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x0

    .line 378
    :try_start_1
    const-string v1, "org.telegram.tgnet.TLRPC$TL_textWithEntities"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_a

    return-object v0

    .line 380
    :cond_a
    const-string v2, "text"

    invoke-static {v1, v2, p1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1a

    .line 381
    :try_start_f
    const-string p1, "entities"

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1, p1, v0}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_19

    :catchall_19
    return-object v1

    :catchall_1a
    return-object v0
.end method

.method private bumpDialogs(I)V
    .registers 8

    .line 716
    const-string v0, "org.telegram.messenger.NotificationCenter"

    :try_start_2
    const-string v1, "getInstance"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 717
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v4, v2, [Ljava/lang/Object;

    aput-object p1, v4, v5

    .line 716
    invoke-static {v0, v1, v3, v4}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 718
    const-string v1, "dialogsNeedReload"

    const/4 v3, -0x1

    invoke-static {v0, v1, v3}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-eqz p1, :cond_35

    if-ltz v0, :cond_35

    .line 719
    const-string v1, "postNotificationName"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v3, v5, [Ljava/lang/Object;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v5

    aput-object v3, v4, v2

    invoke-direct {p0, p1, v1, v4}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catchall {:try_start_2 .. :try_end_35} :catchall_35

    :catchall_35
    :cond_35
    return-void
.end method

.method private clientUserId(I)J
    .registers 8

    .line 615
    :try_start_0
    const-string v0, "org.telegram.messenger.UserConfig"

    const-string v1, "getInstance"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v5

    invoke-static {v0, v1, v3, v2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 616
    const-string v0, "getClientUserId"

    new-array v1, v5, [Ljava/lang/Class;

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {p1, v0, v1, v2}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 617
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_2d

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2d

    return-wide v0

    :catchall_2d
    :cond_2d
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static coerce([Ljava/lang/Class;[Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")[",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 755
    array-length v0, p1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 756
    :goto_5
    array-length v3, p0

    if-ge v2, v3, :cond_94

    .line 757
    aget-object v3, p0, v2

    .line 758
    aget-object v4, p1, v2

    const/4 v5, 0x0

    if-nez v4, :cond_13

    .line 759
    aput-object v5, v0, v2

    goto/16 :goto_8f

    .line 760
    :cond_13
    invoke-virtual {v3, v4}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1d

    aput-object v4, v0, v2

    goto/16 :goto_8f

    .line 761
    :cond_1d
    instance-of v6, v4, Ljava/lang/Number;

    if-eqz v6, :cond_69

    .line 762
    check-cast v4, Ljava/lang/Number;

    .line 763
    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v3, v6, :cond_5e

    const-class v6, Ljava/lang/Long;

    if-ne v3, v6, :cond_2c

    goto :goto_5e

    .line 764
    :cond_2c
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v3, v6, :cond_53

    const-class v6, Ljava/lang/Integer;

    if-ne v3, v6, :cond_35

    goto :goto_53

    .line 765
    :cond_35
    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v3, v6, :cond_3f

    const-class v6, Ljava/lang/Boolean;

    if-ne v3, v6, :cond_3e

    goto :goto_3f

    :cond_3e
    return-object v5

    :cond_3f
    :goto_3f
    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-eqz v7, :cond_4b

    const/4 v3, 0x1

    goto :goto_4c

    :cond_4b
    const/4 v3, 0x0

    :goto_4c
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v0, v2

    goto :goto_8f

    .line 764
    :cond_53
    :goto_53
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    goto :goto_8f

    .line 763
    :cond_5e
    :goto_5e
    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v0, v2

    goto :goto_8f

    .line 767
    :cond_69
    instance-of v6, v4, Ljava/lang/Boolean;

    if-eqz v6, :cond_93

    .line 768
    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v3, v6, :cond_8d

    const-class v6, Ljava/lang/Boolean;

    if-ne v3, v6, :cond_76

    goto :goto_8d

    .line 769
    :cond_76
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v3, v6, :cond_80

    const-class v6, Ljava/lang/Integer;

    if-ne v3, v6, :cond_7f

    goto :goto_80

    :cond_7f
    return-object v5

    :cond_80
    :goto_80
    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    goto :goto_8f

    .line 768
    :cond_8d
    :goto_8d
    aput-object v4, v0, v2

    :goto_8f
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_5

    :cond_93
    return-object v5

    :cond_94
    return-object v0
.end method

.method private currentTime(I)I
    .registers 8

    .line 681
    :try_start_0
    const-string v0, "org.telegram.tgnet.ConnectionsManager"

    const-string v1, "getInstance"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 682
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v5

    .line 681
    invoke-static {v0, v1, v3, v2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 683
    const-string v0, "getCurrentTime"

    new-array v1, v5, [Ljava/lang/Class;

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {p1, v0, v1, v2}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 684
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_2d

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2d

    return p1

    .line 686
    :catchall_2d
    :cond_2d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int p1, v0

    return p1
.end method

.method private doShow(Ljava/lang/String;JLjava/lang/String;ZZ)Ljava/lang/String;
    .registers 15

    if-eqz p1, :cond_5c

    .line 388
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    const/16 v0, 0x10

    if-ge p4, v0, :cond_b

    goto :goto_5c

    .line 389
    :cond_b
    invoke-static {p1}, Lcom/eblannft/core/GiftCodec;->deserialize(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_23

    .line 390
    sget-object p1, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "codec: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 391
    :cond_23
    const-string p4, "gift"

    invoke-static {p1, p4}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2e

    .line 392
    const-string p1, "no-gift"

    return-object p1

    .line 393
    :cond_2e
    const-string p1, "selectedAccount"

    const/4 p4, 0x0

    const-string v0, "org.telegram.messenger.UserConfig"

    invoke-static {v0, p1, p4}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v3

    .line 398
    new-instance v0, Lcom/eblannft/core/GiftReveal$8;

    move-object v1, p0

    move-wide v4, p2

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/eblannft/core/GiftReveal$8;-><init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;IJZZ)V

    if-eqz v7, :cond_56

    .line 408
    invoke-direct {p0, v4, v5, v0}, Lcom/eblannft/core/GiftReveal;->navigateAndThen(JLjava/lang/Runnable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "nav="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 412
    :cond_56
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 413
    iget-object p1, v1, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-object p1

    :cond_5c
    :goto_5c
    move-object v1, p0

    .line 388
    const-string p1, "no-b64"

    return-object p1
.end method

.method private doShowBoughtFor(Ljava/lang/String;JJZ)Ljava/lang/String;
    .registers 16

    if-eqz p1, :cond_5b

    .line 171
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_b

    goto :goto_5b

    .line 172
    :cond_b
    invoke-static {p1}, Lcom/eblannft/core/GiftCodec;->deserialize(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_23

    .line 173
    sget-object p1, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "buyFor codec: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 174
    :cond_23
    const-string v0, "gift"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_2e

    .line 175
    const-string p1, "buyFor no-gift"

    return-object p1

    .line 176
    :cond_2e
    const-string p1, "selectedAccount"

    const/4 v0, 0x0

    const-string v1, "org.telegram.messenger.UserConfig"

    invoke-static {v1, p1, v0}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    .line 177
    new-instance v1, Lcom/eblannft/core/GiftReveal$4;

    move-object v2, p0

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v1 .. v8}, Lcom/eblannft/core/GiftReveal$4;-><init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;IJJ)V

    if-eqz p6, :cond_55

    .line 183
    invoke-direct {p0, v5, v6, v1}, Lcom/eblannft/core/GiftReveal;->navigateAndThen(JLjava/lang/Runnable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "nav="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 184
    :cond_55
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 185
    iget-object p1, v2, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-object p1

    :cond_5b
    :goto_5b
    move-object v2, p0

    .line 171
    const-string p1, "buyFor no-b64"

    return-object p1
.end method

.method private doShowPurchase(Ljava/lang/String;J)Ljava/lang/String;
    .registers 22

    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    if-eqz p1, :cond_1cf

    .line 85
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x10

    if-ge v3, v4, :cond_10

    goto/16 :goto_1cf

    .line 86
    :cond_10
    invoke-static/range {p1 .. p1}, Lcom/eblannft/core/GiftCodec;->deserialize(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_28

    .line 87
    sget-object v1, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buy codec: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 88
    :cond_28
    const-string v4, "gift"

    invoke-static {v3, v4}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_33

    .line 89
    const-string v1, "buy no-gift"

    return-object v1

    .line 90
    :cond_33
    const-string v5, "org.telegram.messenger.UserConfig"

    const-string v6, "selectedAccount"

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v5

    .line 91
    invoke-direct {v0, v5}, Lcom/eblannft/core/GiftReveal;->clientUserId(I)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v6, v8, v10

    if-gtz v6, :cond_49

    .line 92
    const-string v1, "buy no-self"

    return-object v1

    .line 94
    :cond_49
    const-string v6, "org.telegram.tgnet.TLRPC$TL_messageActionStarGiftUnique"

    invoke-static {v6}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_54

    .line 95
    const-string v1, "buy no-action-cls"

    return-object v1

    .line 96
    :cond_54
    invoke-static {v6, v4, v3}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 97
    const-string v3, "upgrade"

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v6, v3, v4}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 98
    const-string v3, "transferred"

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v6, v3, v4}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 99
    const-string v3, "saved"

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v6, v3, v4}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 100
    const-string v3, "refunded"

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v6, v3, v4}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 101
    const-string v3, "flags"

    invoke-static {v6, v3}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v12

    cmp-long v4, v1, v10

    if-lez v4, :cond_9a

    .line 103
    const-string v4, "org.telegram.tgnet.tl.TL_stars$TL_starsAmount"

    invoke-static {v4}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_95

    .line 105
    const-string v14, "amount"

    invoke-static {v4, v14, v1, v2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 106
    const-string v14, "resale_amount"

    invoke-static {v6, v14, v4}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_95

    const-wide/16 v14, 0x100

    or-long/2addr v12, v14

    .line 108
    :cond_95
    const-string v4, "resale_stars"

    invoke-static {v6, v4, v1, v2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 110
    :cond_9a
    invoke-static {v6, v3, v12, v13}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 112
    const-string v4, "org.telegram.tgnet.TLRPC$TL_messageService"

    invoke-static {v4}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_a8

    .line 113
    const-string v1, "buy no-msg-cls"

    return-object v1

    .line 114
    :cond_a8
    invoke-direct {v0, v5}, Lcom/eblannft/core/GiftReveal;->newMessageId(I)I

    move-result v12

    .line 115
    invoke-direct {v0, v8, v9}, Lcom/eblannft/core/GiftReveal;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object v13

    .line 116
    const-string v14, "id"

    int-to-long v10, v12

    invoke-static {v4, v14, v10, v11}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 117
    const-string v10, "peer_id"

    invoke-static {v4, v10, v13}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 118
    const-string v10, "dialog_id"

    invoke-static {v4, v10, v8, v9}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 119
    invoke-direct {v0, v5}, Lcom/eblannft/core/GiftReveal;->currentTime(I)I

    move-result v10

    int-to-long v10, v10

    const-string v14, "date"

    invoke-static {v4, v14, v10, v11}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 120
    const-string v10, "action"

    invoke-static {v4, v10, v6}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 121
    const-string v6, "out"

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v4, v6, v10}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 122
    const-string v6, "unread"

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v4, v6, v10}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    const-wide/16 v10, 0x102

    .line 123
    invoke-static {v4, v3, v10, v11}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 124
    const-string v3, "from_id"

    invoke-static {v4, v3, v13}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 125
    const-string v3, "send_state"

    const-wide/16 v10, 0x0

    invoke-static {v4, v3, v10, v11}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 126
    const-string v3, "media_unread"

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v4, v3, v6}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 128
    invoke-direct {v0, v5, v4}, Lcom/eblannft/core/GiftReveal;->newMessageObject(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_fe

    .line 129
    const-string v1, "buy no-MO"

    return-object v1

    .line 130
    :cond_fe
    :try_start_fe
    const-string v6, "setType"

    new-array v10, v7, [Ljava/lang/Class;

    new-array v11, v7, [Ljava/lang/Object;

    invoke-static {v3, v6, v10, v11}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_107
    .catchall {:try_start_fe .. :try_end_107} :catchall_108

    goto :goto_109

    :catchall_108
    nop

    .line 132
    :goto_109
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x1

    .line 135
    new-array v10, v3, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-array v13, v3, [Ljava/lang/Object;

    aput-object v11, v13, v7

    const-string v11, "org.telegram.messenger.MessagesStorage"

    const-string v14, "getInstance"

    invoke-static {v11, v14, v10, v13}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    const/4 v11, 0x3

    const/4 v13, 0x2

    if-eqz v10, :cond_160

    .line 137
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 p1, 0x0

    const/4 v7, 0x7

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v6, v7, p1

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v6, v7, v3

    aput-object v6, v7, v13

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v6, v7, v11

    const/4 v6, 0x4

    aput-object v15, v7, v6

    const/4 v6, 0x5

    aput-object v16, v7, v6

    const/4 v6, 0x6

    aput-object v17, v7, v6

    .line 136
    const-string v6, "putMessages"

    invoke-direct {v0, v10, v6, v7}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_162

    :cond_160
    const/16 p1, 0x0

    .line 139
    :goto_162
    new-array v6, v3, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, p1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-array v10, v3, [Ljava/lang/Object;

    aput-object v7, v10, p1

    const-string v7, "org.telegram.messenger.MessagesController"

    invoke-static {v7, v14, v6, v10}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_194

    .line 142
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v7, v11, p1

    aput-object v4, v11, v3

    aput-object v10, v11, v13

    .line 141
    const-string v4, "updateInterfaceWithMessages"

    invoke-direct {v0, v6, v4, v11}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    sget-object v6, Lcom/eblannft/core/GiftReveal;->NO_MATCH:Ljava/lang/Object;

    if-eq v4, v6, :cond_194

    const/4 v7, 0x1

    goto :goto_195

    :cond_194
    const/4 v7, 0x0

    .line 144
    :goto_195
    invoke-direct {v0, v5}, Lcom/eblannft/core/GiftReveal;->bumpDialogs(I)V

    .line 145
    invoke-direct {v0, v8, v9}, Lcom/eblannft/core/GiftReveal;->isViewingChat(J)Z

    move-result v3

    if-eqz v3, :cond_1a1

    invoke-direct {v0}, Lcom/eblannft/core/GiftReveal;->triggerFireworks()V

    .line 146
    :cond_1a1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "BUY-OK mid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " self="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " price="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " upd="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 85
    :cond_1cf
    :goto_1cf
    const-string v1, "buy no-b64"

    return-object v1
.end method

.method private doShowSent(Ljava/lang/String;JLjava/lang/String;ZZ)Ljava/lang/String;
    .registers 17

    if-eqz p1, :cond_8a

    .line 279
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_c

    goto/16 :goto_8a

    .line 280
    :cond_c
    invoke-static {p1}, Lcom/eblannft/core/GiftCodec;->deserialize(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_24

    .line 281
    sget-object p1, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "sent codec: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 282
    :cond_24
    const-string v0, "gift"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_2f

    .line 283
    const-string p1, "sent no-gift"

    return-object p1

    .line 284
    :cond_2f
    const-string p1, "selectedAccount"

    const/4 v0, 0x0

    const-string v1, "org.telegram.messenger.UserConfig"

    invoke-static {v1, p1, v0}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    .line 290
    invoke-static {v3}, Lcom/eblannft/core/GiftReveal;->isUniqueGift(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, "nav="

    if-eqz p1, :cond_64

    .line 292
    new-instance v1, Lcom/eblannft/core/GiftReveal$6;

    move-object v2, p0

    move-wide v5, p2

    move v7, p5

    move/from16 v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/eblannft/core/GiftReveal$6;-><init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;IJZZ)V

    if-eqz p6, :cond_5e

    .line 298
    invoke-direct {p0, p2, p3, v1}, Lcom/eblannft/core/GiftReveal;->navigateAndThen(JLjava/lang/Runnable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 299
    :cond_5e
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 300
    iget-object p1, p0, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-object p1

    .line 305
    :cond_64
    new-instance v1, Lcom/eblannft/core/GiftReveal$7;

    move-object v2, p0

    move-wide v6, p2

    move v8, p5

    move/from16 v9, p6

    move v5, v4

    move-object v4, p4

    invoke-direct/range {v1 .. v9}, Lcom/eblannft/core/GiftReveal$7;-><init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;Ljava/lang/String;IJZZ)V

    if-eqz p6, :cond_84

    .line 311
    invoke-direct {p0, p2, p3, v1}, Lcom/eblannft/core/GiftReveal;->navigateAndThen(JLjava/lang/Runnable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 312
    :cond_84
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 313
    iget-object p1, p0, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-object p1

    .line 279
    :cond_8a
    :goto_8a
    const-string p1, "sent no-b64"

    return-object p1
.end method

.method private hideSpamBar(Ljava/lang/Object;J)V
    .registers 10

    if-eqz p1, :cond_33

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gtz v2, :cond_9

    goto :goto_33

    .line 608
    :cond_9
    :try_start_9
    const-string v0, "getUser"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/Long;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v3, v5, v4

    invoke-static {p1, v0, v2, v5}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 609
    const-string v2, "hidePeerSettingsBar"

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const/4 p3, 0x3

    new-array p3, p3, [Ljava/lang/Object;

    aput-object p2, p3, v4

    aput-object v0, p3, v1

    const/4 p2, 0x2

    const/4 v0, 0x0

    aput-object v0, p3, p2

    invoke-direct {p0, p1, v2, p3}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_33
    .catchall {:try_start_9 .. :try_end_33} :catchall_33

    :catchall_33
    :cond_33
    :goto_33
    return-void
.end method

.method private invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    if-nez p1, :cond_5

    .line 741
    sget-object p1, Lcom/eblannft/core/GiftReveal;->NO_MATCH:Ljava/lang/Object;

    return-object p1

    .line 742
    :cond_5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_3e

    aget-object v3, v0, v2

    .line 743
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    goto :goto_3b

    .line 744
    :cond_1e
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    .line 745
    array-length v5, v4

    array-length v6, p3

    if-eq v5, v6, :cond_27

    goto :goto_3b

    .line 746
    :cond_27
    invoke-static {v4, p3}, Lcom/eblannft/core/GiftReveal;->coerce([Ljava/lang/Class;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_2e

    goto :goto_3b

    :cond_2e
    const/4 v5, 0x1

    .line 748
    :try_start_2f
    invoke-virtual {v3, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-virtual {v3, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_3a

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    :try_end_3a
    .catchall {:try_start_2f .. :try_end_3a} :catchall_3b

    :cond_3a
    return-object v3

    :catchall_3b
    :goto_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 751
    :cond_3e
    sget-object p1, Lcom/eblannft/core/GiftReveal;->NO_MATCH:Ljava/lang/Object;

    return-object p1
.end method

.method private isChatWithDialog(Ljava/lang/Object;J)Z
    .registers 8

    const/4 v0, 0x0

    .line 534
    :try_start_1
    const-string v1, "org.telegram.ui.ChatActivity"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_2c

    if-eqz p1, :cond_2c

    .line 535
    invoke-virtual {v1, p1}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_2c

    .line 536
    :cond_12
    const-string v1, "getDialogId"

    new-array v2, v0, [Ljava/lang/Class;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {p1, v1, v2, v3}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 537
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_2c

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_2c

    cmp-long p1, v1, p2

    if-nez p1, :cond_2c

    const/4 p1, 0x1

    return p1

    :catchall_2c
    :cond_2c
    :goto_2c
    return v0
.end method

.method private static isUniqueGift(Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_19

    .line 274
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v1, "unique"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_19

    if-eqz p0, :cond_19

    const/4 p0, 0x1

    return p0

    :catchall_19
    :cond_19
    return v0
.end method

.method private isViewingChat(J)Z
    .registers 5

    .line 574
    :try_start_0
    const-string v0, "org.telegram.ui.LaunchActivity"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v1, 0x0

    goto :goto_10

    .line 575
    :cond_a
    const-string v1, "getLastFragment"

    invoke-direct {p0, v0, v1}, Lcom/eblannft/core/GiftReveal;->staticNoArg(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    :goto_10
    if-nez v1, :cond_1a

    if-eqz v0, :cond_1a

    .line 576
    const-string v1, "getSafeLastFragment"

    invoke-direct {p0, v0, v1}, Lcom/eblannft/core/GiftReveal;->staticNoArg(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 577
    :cond_1a
    invoke-direct {p0, v1, p1, p2}, Lcom/eblannft/core/GiftReveal;->isChatWithDialog(Ljava/lang/Object;J)Z

    move-result p1
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    return p1

    :catchall_1f
    const/4 p1, 0x0

    return p1
.end method

.method private navigateAndThen(JLjava/lang/Runnable;)Ljava/lang/String;
    .registers 14

    const-wide/16 v0, 0x1f4

    .line 506
    :try_start_2
    const-string v2, "org.telegram.ui.LaunchActivity"

    invoke-static {v2}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_d

    move-object v4, v3

    goto :goto_13

    .line 507
    :cond_d
    const-string v4, "getLastFragment"

    invoke-direct {p0, v2, v4}, Lcom/eblannft/core/GiftReveal;->staticNoArg(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    :goto_13
    if-nez v4, :cond_1d

    if-eqz v2, :cond_1d

    .line 508
    const-string v4, "getSafeLastFragment"

    invoke-direct {p0, v2, v4}, Lcom/eblannft/core/GiftReveal;->staticNoArg(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 511
    :cond_1d
    invoke-direct {p0, v4, p1, p2}, Lcom/eblannft/core/GiftReveal;->isChatWithDialog(Ljava/lang/Object;J)Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    const-string p1, "already-there"

    return-object p1

    .line 513
    :cond_29
    const-string v2, "org.telegram.ui.ChatActivity"

    invoke-static {v2}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2
    :try_end_2f
    .catchall {:try_start_2 .. :try_end_2f} :catchall_80

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_4d

    .line 516
    :try_start_33
    const-string v7, "of"

    new-array v8, v6, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v5

    invoke-virtual {v2, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    new-array p2, v6, [Ljava/lang/Object;

    aput-object p1, p2, v5

    invoke-virtual {v2, v3, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3
    :try_end_4b
    .catchall {:try_start_33 .. :try_end_4b} :catchall_4c

    goto :goto_4d

    :catchall_4c
    nop

    :cond_4d
    :goto_4d
    if-eqz v3, :cond_7a

    if-nez v4, :cond_52

    goto :goto_7a

    .line 522
    :cond_52
    :try_start_52
    const-string p1, "whenFullyVisible"

    new-array p2, v6, [Ljava/lang/Object;

    aput-object p3, p2, v5

    invoke-direct {p0, v3, p1, p2}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 523
    const-string p2, "presentFragment"

    new-array v2, v6, [Ljava/lang/Object;

    aput-object v3, v2, v5

    invoke-direct {p0, v4, p2, v2}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    sget-object v2, Lcom/eblannft/core/GiftReveal;->NO_MATCH:Ljava/lang/Object;

    if-eq p2, v2, :cond_6b

    const/4 v5, 0x1

    :cond_6b
    if-ne p1, v2, :cond_72

    const-wide/16 p1, 0x258

    .line 524
    invoke-direct {p0, p3, p1, p2}, Lcom/eblannft/core/GiftReveal;->scheduleDelayed(Ljava/lang/Runnable;J)V

    :cond_72
    if-eqz v5, :cond_77

    .line 525
    const-string p1, "ok"

    goto :goto_79

    :cond_77
    const-string p1, "present-fail"

    :goto_79
    return-object p1

    .line 519
    :cond_7a
    :goto_7a
    invoke-direct {p0, p3, v0, v1}, Lcom/eblannft/core/GiftReveal;->scheduleDelayed(Ljava/lang/Runnable;J)V

    const-string p1, "no-frag"
    :try_end_7f
    .catchall {:try_start_52 .. :try_end_7f} :catchall_80

    return-object p1

    :catchall_80
    move-exception p1

    .line 527
    invoke-direct {p0, p3, v0, v1}, Lcom/eblannft/core/GiftReveal;->scheduleDelayed(Ljava/lang/Runnable;J)V

    .line 528
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "ERR "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private newMessageId(I)I
    .registers 8

    .line 672
    :try_start_0
    const-string v0, "org.telegram.messenger.UserConfig"

    const-string v1, "getInstance"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v5

    invoke-static {v0, v1, v3, v2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 673
    const-string v0, "getNewMessageId"

    new-array v1, v5, [Ljava/lang/Class;

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {p1, v0, v1, v2}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 674
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_2d

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2d

    return p1

    .line 676
    :catchall_2d
    :cond_2d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x3fffffff

    and-long/2addr v0, v2

    long-to-int p1, v0

    return p1
.end method

.method private newMessageObject(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 15

    const/4 v0, 0x0

    .line 698
    :try_start_1
    const-string v1, "org.telegram.messenger.MessageObject"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_a

    return-object v0

    .line 700
    :cond_a
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_11
    if-ge v4, v2, :cond_59

    aget-object v5, v1, v4

    .line 701
    invoke-virtual {v5}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 702
    array-length v7, v6

    const/4 v8, 0x4

    if-eq v7, v8, :cond_1e

    goto :goto_56

    .line 703
    :cond_1e
    aget-object v7, v6, v3

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v7, v9, :cond_25

    goto :goto_56

    :cond_25
    const/4 v7, 0x2

    .line 704
    aget-object v9, v6, v7

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_56

    const/4 v9, 0x3

    aget-object v10, v6, v9

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v10, v11, :cond_34

    goto :goto_56

    :cond_34
    const/4 v10, 0x1

    .line 705
    aget-object v6, v6, v10

    invoke-virtual {v6, p2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3e

    goto :goto_56

    .line 706
    :cond_3e
    invoke-virtual {v5, v10}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 707
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v1, v8, [Ljava/lang/Object;

    aput-object p1, v1, v3

    aput-object p2, v1, v10

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object p1, v1, v7

    aput-object p1, v1, v9

    invoke-virtual {v5, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_55
    .catchall {:try_start_1 .. :try_end_55} :catchall_59

    return-object p1

    :cond_56
    :goto_56
    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :catchall_59
    :cond_59
    return-object v0
.end method

.method private notifyGift(ILjava/lang/Object;)Ljava/lang/String;
    .registers 9

    .line 588
    :try_start_0
    const-string v0, "org.telegram.messenger.NotificationsController"

    const-string v1, "getInstance"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 589
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v4, v2, [Ljava/lang/Object;

    aput-object p1, v4, v5

    .line 588
    invoke-static {v0, v1, v3, v4}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1d

    .line 590
    const-string p1, "no-nc"

    return-object p1

    .line 591
    :cond_1d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 592
    const-string p2, "processNewMessages"

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v5

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v0, v1, v2

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v2, 0x2

    aput-object v0, v1, v2

    const/4 v0, 0x3

    const/4 v2, 0x0

    aput-object v2, v1, v0

    invoke-direct {p0, p1, p2, v1}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 594
    sget-object p2, Lcom/eblannft/core/GiftReveal;->NO_MATCH:Ljava/lang/Object;

    if-ne p1, p2, :cond_44

    const-string p1, "no-method"

    return-object p1

    :cond_44
    const-string p1, "ok"
    :try_end_46
    .catchall {:try_start_0 .. :try_end_46} :catchall_47

    return-object p1

    :catchall_47
    move-exception p1

    .line 595
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "ERR "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private openSheet(Ljava/lang/Object;IJ)Ljava/lang/String;
    .registers 18

    .line 629
    :try_start_0
    const-string v0, "org.telegram.ui.LaunchActivity"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    move-object v0, v1

    goto :goto_15

    .line 630
    :cond_b
    const-string v2, "instance"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_15
    if-nez v0, :cond_1a

    .line 631
    const-string p1, "no-activity"

    return-object p1

    .line 632
    :cond_1a
    const-string v2, "org.telegram.ui.Stars.StarGiftSheet"

    invoke-static {v2}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    if-nez v2, :cond_25

    .line 633
    const-string p1, "no-cls"

    return-object p1

    .line 635
    :cond_25
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_2c
    const/4 v6, 0x2

    const/4 v7, 0x4

    const/4 v8, 0x1

    if-ge v5, v3, :cond_4a

    aget-object v9, v2, v5

    .line 636
    invoke-virtual {v9}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v10

    .line 637
    array-length v11, v10

    if-ne v11, v7, :cond_47

    aget-object v11, v10, v8

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v11, v12, :cond_47

    aget-object v10, v10, v6

    sget-object v11, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v10, v11, :cond_47

    goto :goto_4b

    :cond_47
    add-int/lit8 v5, v5, 0x1

    goto :goto_2c

    :cond_4a
    move-object v9, v1

    :goto_4b
    if-nez v9, :cond_50

    .line 639
    const-string p1, "no-ctor"

    return-object p1

    .line 640
    :cond_50
    invoke-virtual {v9, v8}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 641
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static/range {p3 .. p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-array v3, v7, [Ljava/lang/Object;

    aput-object v0, v3, v4

    aput-object p2, v3, v8

    aput-object v2, v3, v6

    const/4 p2, 0x3

    aput-object v1, v3, p2

    invoke-virtual {v9, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 642
    const-string v0, "set"

    new-array v1, v8, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-direct {p0, p2, v0, v1}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 643
    const-string p1, "show"

    new-array v0, v4, [Ljava/lang/Object;

    invoke-direct {p0, p2, p1, v0}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    invoke-direct {p0, p2}, Lcom/eblannft/core/GiftReveal;->sheetFireworks(Ljava/lang/Object;)V

    .line 647
    const-string p1, "ok"
    :try_end_7f
    .catchall {:try_start_0 .. :try_end_7f} :catchall_80

    return-object p1

    :catchall_80
    move-exception v0

    move-object p1, v0

    .line 648
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "ERR "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private postPurchaseCard(Ljava/lang/Object;IJJ)Ljava/lang/String;
    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-wide/from16 v2, p3

    move-wide/from16 v4, p5

    .line 191
    invoke-direct {v0, v1}, Lcom/eblannft/core/GiftReveal;->clientUserId(I)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-gtz v10, :cond_15

    .line 192
    const-string v1, "buyFor no-self"

    return-object v1

    .line 194
    :cond_15
    const-string v10, "org.telegram.tgnet.TLRPC$TL_messageActionStarGiftUnique"

    invoke-static {v10}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_20

    .line 195
    const-string v1, "buyFor no-action-cls"

    return-object v1

    .line 196
    :cond_20
    const-string v11, "gift"

    move-object/from16 v12, p1

    invoke-static {v10, v11, v12}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 197
    const-string v11, "upgrade"

    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v10, v11, v12}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 198
    const-string v11, "transferred"

    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v10, v11, v12}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 199
    const-string v11, "saved"

    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v10, v11, v12}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 200
    const-string v11, "refunded"

    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v10, v11, v12}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 201
    const-string v11, "flags"

    invoke-static {v10, v11}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v12

    cmp-long v14, v4, v8

    if-lez v14, :cond_6a

    .line 203
    const-string v14, "org.telegram.tgnet.tl.TL_stars$TL_starsAmount"

    invoke-static {v14}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    if-eqz v14, :cond_65

    .line 205
    const-string v15, "amount"

    invoke-static {v14, v15, v4, v5}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 206
    const-string v15, "resale_amount"

    invoke-static {v10, v15, v14}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_65

    const-wide/16 v14, 0x100

    or-long/2addr v12, v14

    .line 208
    :cond_65
    const-string v14, "resale_stars"

    invoke-static {v10, v14, v4, v5}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 210
    :cond_6a
    invoke-static {v10, v11, v12, v13}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 212
    const-string v12, "org.telegram.tgnet.TLRPC$TL_messageService"

    invoke-static {v12}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_78

    .line 213
    const-string v1, "buyFor no-msg-cls"

    return-object v1

    .line 214
    :cond_78
    invoke-direct {v0, v1}, Lcom/eblannft/core/GiftReveal;->newMessageId(I)I

    move-result v13

    .line 215
    invoke-direct {v0, v2, v3}, Lcom/eblannft/core/GiftReveal;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object v14

    .line 216
    const-string v15, "id"

    int-to-long v8, v13

    invoke-static {v12, v15, v8, v9}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 217
    const-string v8, "peer_id"

    invoke-static {v12, v8, v14}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 218
    const-string v8, "dialog_id"

    invoke-static {v12, v8, v2, v3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 219
    invoke-direct {v0, v1}, Lcom/eblannft/core/GiftReveal;->currentTime(I)I

    move-result v8

    int-to-long v8, v8

    const-string v14, "date"

    invoke-static {v12, v14, v8, v9}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 220
    const-string v8, "action"

    invoke-static {v12, v8, v10}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 221
    const-string v8, "out"

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v12, v8, v9}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 222
    const-string v8, "unread"

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v12, v8, v9}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    const-wide/16 v8, 0x102

    .line 223
    invoke-static {v12, v11, v8, v9}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 224
    const-string v8, "from_id"

    invoke-direct {v0, v6, v7}, Lcom/eblannft/core/GiftReveal;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v12, v8, v6}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 225
    const-string v6, "send_state"

    const-wide/16 v7, 0x0

    invoke-static {v12, v6, v7, v8}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 226
    const-string v6, "media_unread"

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v12, v6, v7}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 228
    invoke-direct {v0, v1, v12}, Lcom/eblannft/core/GiftReveal;->newMessageObject(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_d2

    .line 229
    const-string v1, "buyFor no-MO"

    return-object v1

    :cond_d2
    const/4 v7, 0x0

    .line 230
    :try_start_d3
    const-string v8, "setType"

    new-array v9, v7, [Ljava/lang/Class;

    new-array v10, v7, [Ljava/lang/Object;

    invoke-static {v6, v8, v9, v10}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_dc
    .catchall {:try_start_d3 .. :try_end_dc} :catchall_dd

    goto :goto_de

    :catchall_dd
    nop

    .line 232
    :goto_de
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 233
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x1

    .line 235
    new-array v10, v6, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-array v12, v6, [Ljava/lang/Object;

    aput-object v11, v12, v7

    const-string v11, "org.telegram.messenger.MessagesStorage"

    const-string v14, "getInstance"

    invoke-static {v11, v14, v10, v12}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    const/4 v11, 0x3

    const/4 v12, 0x2

    if-eqz v10, :cond_135

    .line 237
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 p1, 0x0

    const/4 v7, 0x7

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v8, v7, p1

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v8, v7, v6

    aput-object v8, v7, v12

    sget-object v8, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v8, v7, v11

    const/4 v8, 0x4

    aput-object v15, v7, v8

    const/4 v8, 0x5

    aput-object v16, v7, v8

    const/4 v8, 0x6

    aput-object v17, v7, v8

    .line 236
    const-string v8, "putMessages"

    invoke-direct {v0, v10, v8, v7}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_137

    :cond_135
    const/16 p1, 0x0

    .line 239
    :goto_137
    new-array v7, v6, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v10, v6, [Ljava/lang/Object;

    aput-object v8, v10, p1

    const-string v8, "org.telegram.messenger.MessagesController"

    invoke-static {v8, v14, v7, v10}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_169

    .line 242
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v8, v11, p1

    aput-object v9, v11, v6

    aput-object v10, v11, v12

    .line 241
    const-string v8, "updateInterfaceWithMessages"

    invoke-direct {v0, v7, v8, v11}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    sget-object v8, Lcom/eblannft/core/GiftReveal;->NO_MATCH:Ljava/lang/Object;

    if-eq v7, v8, :cond_169

    const/4 v7, 0x1

    goto :goto_16a

    :cond_169
    const/4 v7, 0x0

    .line 244
    :goto_16a
    invoke-direct {v0, v1}, Lcom/eblannft/core/GiftReveal;->bumpDialogs(I)V

    .line 245
    invoke-direct {v0}, Lcom/eblannft/core/GiftReveal;->triggerFireworks()V

    .line 246
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "BUYFOR-OK mid="

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " peer="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " price="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " upd="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private postReveal(Ljava/lang/Object;IJZZ)Ljava/lang/String;
    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-wide/from16 v2, p3

    move/from16 v4, p5

    .line 426
    invoke-direct {v0, v1}, Lcom/eblannft/core/GiftReveal;->clientUserId(I)J

    move-result-wide v5

    .line 429
    const-string v7, "org.telegram.tgnet.TLRPC$TL_messageActionStarGiftUnique"

    invoke-static {v7}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_17

    .line 430
    const-string v1, "no-action-cls"

    return-object v1

    .line 431
    :cond_17
    const-string v8, "gift"

    move-object/from16 v9, p1

    invoke-static {v7, v8, v9}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 432
    const-string v8, "upgrade"

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v7, v8, v9}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 433
    const-string v8, "saved"

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v7, v8, v9}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 434
    const-string v8, "refunded"

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v7, v8, v9}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 435
    const-string v8, "transferred"

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v7, v8, v9}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 438
    const-string v8, "org.telegram.tgnet.TLRPC$TL_messageService"

    invoke-static {v8}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_45

    .line 439
    const-string v1, "no-msg-cls"

    return-object v1

    .line 440
    :cond_45
    invoke-direct {v0, v1}, Lcom/eblannft/core/GiftReveal;->newMessageId(I)I

    move-result v9

    .line 441
    invoke-direct {v0, v2, v3}, Lcom/eblannft/core/GiftReveal;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object v10

    if-eqz v4, :cond_54

    .line 442
    invoke-direct {v0, v5, v6}, Lcom/eblannft/core/GiftReveal;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object v5

    goto :goto_55

    :cond_54
    move-object v5, v10

    .line 443
    :goto_55
    const-string v6, "id"

    int-to-long v11, v9

    invoke-static {v8, v6, v11, v12}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 444
    const-string v6, "peer_id"

    invoke-static {v8, v6, v10}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 445
    const-string v6, "dialog_id"

    invoke-static {v8, v6, v2, v3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 446
    invoke-direct {v0, v1}, Lcom/eblannft/core/GiftReveal;->currentTime(I)I

    move-result v6

    int-to-long v10, v6

    const-string v6, "date"

    invoke-static {v8, v6, v10, v11}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 447
    const-string v6, "action"

    invoke-static {v8, v6, v7}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    xor-int/lit8 v6, v4, 0x1

    .line 448
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string v7, "unread"

    invoke-static {v8, v7, v6}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    const/4 v7, 0x0

    if-eqz v4, :cond_84

    const/4 v10, 0x2

    goto :goto_85

    :cond_84
    const/4 v10, 0x0

    :goto_85
    or-int/lit16 v10, v10, 0x100

    int-to-long v10, v10

    .line 449
    const-string v12, "flags"

    invoke-static {v8, v12, v10, v11}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 450
    const-string v10, "out"

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-static {v8, v10, v11}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 451
    const-string v10, "from_id"

    invoke-static {v8, v10, v5}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 456
    const-string v5, "send_state"

    const-wide/16 v10, 0x0

    invoke-static {v8, v5, v10, v11}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 457
    const-string v5, "media_unread"

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v8, v5, v10}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 460
    invoke-direct {v0, v1, v8}, Lcom/eblannft/core/GiftReveal;->newMessageObject(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_b2

    .line 461
    const-string v1, "no-MO"

    return-object v1

    .line 462
    :cond_b2
    :try_start_b2
    const-string v10, "setType"

    new-array v11, v7, [Ljava/lang/Class;

    new-array v12, v7, [Ljava/lang/Object;

    invoke-static {v5, v10, v11, v12}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_bb
    .catchall {:try_start_b2 .. :try_end_bb} :catchall_bc

    goto :goto_bd

    :catchall_bc
    nop

    .line 464
    :goto_bd
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 465
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v11, 0x1

    .line 468
    new-array v12, v11, [Ljava/lang/Class;

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v13, v12, v7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    new-array v14, v11, [Ljava/lang/Object;

    aput-object v13, v14, v7

    const-string v13, "org.telegram.messenger.MessagesStorage"

    const-string v15, "getInstance"

    invoke-static {v13, v15, v12, v14}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x3

    if-eqz v12, :cond_113

    .line 470
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 p1, 0x2

    const/4 v6, 0x7

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v10, v6, v7

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v10, v6, v11

    aput-object v10, v6, p1

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v10, v6, v13

    const/4 v10, 0x4

    aput-object v14, v6, v10

    const/4 v10, 0x5

    aput-object v16, v6, v10

    const/4 v10, 0x6

    aput-object v17, v6, v10

    .line 469
    const-string v10, "putMessages"

    invoke-direct {v0, v12, v10, v6}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_115

    :cond_113
    const/16 p1, 0x2

    .line 472
    :goto_115
    new-array v6, v11, [Ljava/lang/Class;

    sget-object v10, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v10, v6, v7

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-array v12, v11, [Ljava/lang/Object;

    aput-object v10, v12, v7

    const-string v10, "org.telegram.messenger.MessagesController"

    invoke-static {v10, v15, v6, v12}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_146

    .line 475
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-array v13, v13, [Ljava/lang/Object;

    aput-object v10, v13, v7

    aput-object v8, v13, v11

    aput-object v12, v13, p1

    .line 474
    const-string v8, "updateInterfaceWithMessages"

    invoke-direct {v0, v6, v8, v13}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    sget-object v10, Lcom/eblannft/core/GiftReveal;->NO_MATCH:Ljava/lang/Object;

    if-eq v8, v10, :cond_146

    const/4 v7, 0x1

    .line 479
    :cond_146
    invoke-direct {v0, v1}, Lcom/eblannft/core/GiftReveal;->bumpDialogs(I)V

    if-eqz p6, :cond_151

    .line 484
    invoke-direct {v0}, Lcom/eblannft/core/GiftReveal;->triggerFireworks()V

    .line 485
    const-string v1, "confetti=now"

    goto :goto_183

    .line 489
    :cond_151
    invoke-direct {v0, v6, v2, v3}, Lcom/eblannft/core/GiftReveal;->hideSpamBar(Ljava/lang/Object;J)V

    .line 491
    invoke-direct {v0, v1, v5}, Lcom/eblannft/core/GiftReveal;->notifyGift(ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 492
    invoke-direct {v0, v2, v3}, Lcom/eblannft/core/GiftReveal;->isViewingChat(J)Z

    move-result v5

    if-eqz v5, :cond_171

    invoke-direct {v0}, Lcom/eblannft/core/GiftReveal;->triggerFireworks()V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "confetti=now(in-chat) notif="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_183

    .line 493
    :cond_171
    invoke-direct {v0, v2, v3}, Lcom/eblannft/core/GiftReveal;->armConfetti(J)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "confetti=armed notif="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 495
    :goto_183
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "OK mid="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " peer="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " out="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " upd="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private postSentReveal(Ljava/lang/Object;Ljava/lang/String;IJZZ)Ljava/lang/String;
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    move-wide/from16 v3, p4

    move/from16 v5, p6

    .line 318
    const-string v6, "convert_stars"

    invoke-direct {v0, v2}, Lcom/eblannft/core/GiftReveal;->clientUserId(I)J

    move-result-wide v7

    .line 319
    const-string v9, "org.telegram.tgnet.TLRPC$TL_messageActionStarGift"

    invoke-static {v9}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_1b

    .line 320
    const-string v1, "sent no-action-cls"

    return-object v1

    .line 321
    :cond_1b
    const-string v10, "gift"

    invoke-static {v9, v10, v1}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 322
    const-string v10, "forceIn"

    sget-object v11, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v9, v10, v11}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 323
    :try_start_27
    invoke-static {v1, v6}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v9, v6, v10, v11}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z
    :try_end_2e
    .catchall {:try_start_27 .. :try_end_2e} :catchall_2f

    goto :goto_30

    :catchall_2f
    nop

    .line 324
    :goto_30
    const-string v1, "flags"

    invoke-static {v9, v1}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v10

    if-eqz p2, :cond_57

    .line 325
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_57

    .line 326
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Lcom/eblannft/core/GiftReveal;->buildTextWithEntities(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_57

    .line 327
    const-string v12, "message"

    invoke-static {v9, v12, v6}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_57

    const-wide/16 v12, 0x2

    or-long/2addr v10, v12

    .line 329
    :cond_57
    invoke-static {v9, v1, v10, v11}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 331
    const-string v6, "org.telegram.tgnet.TLRPC$TL_messageService"

    invoke-static {v6}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_65

    .line 332
    const-string v1, "sent no-msg-cls"

    return-object v1

    .line 333
    :cond_65
    invoke-direct {v0, v2}, Lcom/eblannft/core/GiftReveal;->newMessageId(I)I

    move-result v10

    .line 334
    invoke-direct {v0, v3, v4}, Lcom/eblannft/core/GiftReveal;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object v11

    if-eqz v5, :cond_74

    .line 335
    invoke-direct {v0, v7, v8}, Lcom/eblannft/core/GiftReveal;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object v7

    goto :goto_75

    :cond_74
    move-object v7, v11

    .line 336
    :goto_75
    const-string v8, "id"

    int-to-long v12, v10

    invoke-static {v6, v8, v12, v13}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 337
    const-string v8, "peer_id"

    invoke-static {v6, v8, v11}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 338
    const-string v8, "dialog_id"

    invoke-static {v6, v8, v3, v4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 339
    invoke-direct {v0, v2}, Lcom/eblannft/core/GiftReveal;->currentTime(I)I

    move-result v8

    int-to-long v11, v8

    const-string v8, "date"

    invoke-static {v6, v8, v11, v12}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 340
    const-string v8, "action"

    invoke-static {v6, v8, v9}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    xor-int/lit8 v8, v5, 0x1

    .line 341
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    const-string v9, "unread"

    invoke-static {v6, v9, v8}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    const/4 v9, 0x0

    if-eqz v5, :cond_a4

    const/4 v11, 0x2

    goto :goto_a5

    :cond_a4
    const/4 v11, 0x0

    :goto_a5
    or-int/lit16 v11, v11, 0x100

    int-to-long v11, v11

    .line 342
    invoke-static {v6, v1, v11, v12}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 343
    const-string v1, "out"

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-static {v6, v1, v11}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 344
    const-string v1, "from_id"

    invoke-static {v6, v1, v7}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 345
    const-string v1, "send_state"

    const-wide/16 v11, 0x0

    invoke-static {v6, v1, v11, v12}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 346
    const-string v1, "media_unread"

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v6, v1, v7}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 348
    invoke-direct {v0, v2, v6}, Lcom/eblannft/core/GiftReveal;->newMessageObject(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_d0

    .line 349
    const-string v1, "sent no-MO"

    return-object v1

    .line 350
    :cond_d0
    :try_start_d0
    const-string v7, "setType"

    new-array v11, v9, [Ljava/lang/Class;

    new-array v12, v9, [Ljava/lang/Object;

    invoke-static {v1, v7, v11, v12}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d9
    .catchall {:try_start_d0 .. :try_end_d9} :catchall_da

    goto :goto_db

    :catchall_da
    nop

    .line 352
    :goto_db
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 353
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v11, 0x1

    .line 355
    new-array v12, v11, [Ljava/lang/Class;

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v13, v12, v9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    new-array v14, v11, [Ljava/lang/Object;

    aput-object v13, v14, v9

    const-string v13, "org.telegram.messenger.MessagesStorage"

    const-string v15, "getInstance"

    invoke-static {v13, v15, v12, v14}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x3

    if-eqz v12, :cond_131

    .line 357
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 p1, 0x2

    const/4 v8, 0x7

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v7, v8, v9

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v7, v8, v11

    aput-object v7, v8, p1

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v7, v8, v13

    const/4 v7, 0x4

    aput-object v14, v8, v7

    const/4 v7, 0x5

    aput-object v16, v8, v7

    const/4 v7, 0x6

    aput-object v17, v8, v7

    .line 356
    const-string v7, "putMessages"

    invoke-direct {v0, v12, v7, v8}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_133

    :cond_131
    const/16 p1, 0x2

    .line 359
    :goto_133
    new-array v7, v11, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v12, v11, [Ljava/lang/Object;

    aput-object v8, v12, v9

    const-string v8, "org.telegram.messenger.MessagesController"

    invoke-static {v8, v15, v7, v12}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_164

    .line 362
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-array v13, v13, [Ljava/lang/Object;

    aput-object v8, v13, v9

    aput-object v6, v13, v11

    aput-object v12, v13, p1

    .line 361
    const-string v6, "updateInterfaceWithMessages"

    invoke-direct {v0, v7, v6, v13}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    sget-object v8, Lcom/eblannft/core/GiftReveal;->NO_MATCH:Ljava/lang/Object;

    if-eq v6, v8, :cond_164

    const/4 v9, 0x1

    .line 363
    :cond_164
    invoke-direct {v0, v2}, Lcom/eblannft/core/GiftReveal;->bumpDialogs(I)V

    if-eqz p7, :cond_16f

    .line 366
    invoke-direct {v0}, Lcom/eblannft/core/GiftReveal;->triggerFireworks()V

    const-string v1, "confetti=now"

    goto :goto_1a1

    .line 368
    :cond_16f
    invoke-direct {v0, v7, v3, v4}, Lcom/eblannft/core/GiftReveal;->hideSpamBar(Ljava/lang/Object;J)V

    .line 369
    invoke-direct {v0, v2, v1}, Lcom/eblannft/core/GiftReveal;->notifyGift(ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 370
    invoke-direct {v0, v3, v4}, Lcom/eblannft/core/GiftReveal;->isViewingChat(J)Z

    move-result v2

    if-eqz v2, :cond_18f

    invoke-direct {v0}, Lcom/eblannft/core/GiftReveal;->triggerFireworks()V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "confetti=now(in-chat) notif="

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1a1

    .line 371
    :cond_18f
    invoke-direct {v0, v3, v4}, Lcom/eblannft/core/GiftReveal;->armConfetti(J)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "confetti=armed notif="

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 373
    :goto_1a1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "SENT-OK mid="

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " peer="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " out="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " upd="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private scheduleDelayed(Ljava/lang/Runnable;J)V
    .registers 11

    .line 547
    :try_start_0
    const-string v0, "org.telegram.messenger.AndroidUtilities"

    const-string v1, "runOnUIThread"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Runnable;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    .line 548
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    new-array p3, v2, [Ljava/lang/Object;

    aput-object p1, p3, v5

    aput-object p2, p3, v6

    .line 547
    invoke-static {v0, v1, v3, p3}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    return-void

    .line 549
    :catchall_1f
    :try_start_1f
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_22

    :catchall_22
    return-void
.end method

.method private sheetFireworks(Ljava/lang/Object;)V
    .registers 11

    .line 654
    new-instance v0, Lcom/eblannft/core/GiftReveal$10;

    invoke-direct {v0, p0, p1}, Lcom/eblannft/core/GiftReveal$10;-><init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/Object;)V

    .line 664
    :try_start_5
    const-string p1, "org.telegram.messenger.AndroidUtilities"

    const-string v1, "runOnUIThread"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Runnable;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-wide/16 v7, 0x15e

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    aput-object v4, v2, v6

    invoke-static {p1, v1, v3, v2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_26

    return-void

    .line 666
    :catchall_26
    :try_start_26
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_29

    :catchall_29
    return-void
.end method

.method private staticNoArg(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 542
    :try_start_2
    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_f

    return-object p1

    :catchall_f
    return-object v0
.end method

.method private triggerFireworks()V
    .registers 6

    .line 725
    :try_start_0
    const-string v0, "org.telegram.ui.LaunchActivity"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_30

    .line 727
    :cond_9
    const-string v1, "instance"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_17

    goto :goto_30

    .line 729
    :cond_17
    const-string v1, "getFireworksOverlay"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3, v4}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 730
    const-string v1, "start"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v4, v3, v2

    invoke-direct {p0, v0, v1, v3}, Lcom/eblannft/core/GiftReveal;->invokeFlexible(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_30
    .catchall {:try_start_0 .. :try_end_30} :catchall_30

    :catchall_30
    :cond_30
    :goto_30
    return-void
.end method


# virtual methods
.method onChatBecameVisible(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_1d

    .line 567
    iget-object v0, p0, Lcom/eblannft/core/GiftReveal;->pendingConfetti:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_13

    goto :goto_1d

    .line 568
    :cond_13
    new-instance p1, Lcom/eblannft/core/GiftReveal$9;

    invoke-direct {p1, p0}, Lcom/eblannft/core/GiftReveal$9;-><init>(Lcom/eblannft/core/GiftReveal;)V

    const-wide/16 v0, 0xdc

    invoke-direct {p0, p1, v0, v1}, Lcom/eblannft/core/GiftReveal;->scheduleDelayed(Ljava/lang/Runnable;J)V

    :cond_1d
    :goto_1d
    return-void
.end method

.method poll()Ljava/lang/String;
    .registers 7

    .line 776
    iget-wide v0, p0, Lcom/eblannft/core/GiftReveal;->shown:J

    iget-object v2, p0, Lcom/eblannft/core/GiftReveal;->pendingConfetti:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    iget-object v3, p0, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "reveal[shown="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pendConfetti="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " last="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method show(Ljava/lang/String;JLjava/lang/String;ZZ)V
    .registers 16

    .line 47
    const-string v0, "org.telegram.messenger.AndroidUtilities"

    new-instance v1, Lcom/eblannft/core/GiftReveal$1;

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object v6, p4

    move v7, p5

    move v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/eblannft/core/GiftReveal$1;-><init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;JLjava/lang/String;ZZ)V

    .line 54
    :try_start_d
    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_25

    .line 55
    const-string p1, "runOnUIThread"

    const/4 p2, 0x1

    new-array p3, p2, [Ljava/lang/Class;

    const-class p4, Ljava/lang/Runnable;

    const/4 p5, 0x0

    aput-object p4, p3, p5

    new-array p2, p2, [Ljava/lang/Object;

    aput-object v1, p2, p5

    invoke-static {v0, p1, p3, p2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 56
    :cond_25
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_28
    .catchall {:try_start_d .. :try_end_28} :catchall_29

    return-void

    :catchall_29
    move-exception v0

    move-object p1, v0

    .line 57
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "dispatch "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-void
.end method

.method showBoughtFor(Ljava/lang/String;JJZ)V
    .registers 16

    .line 157
    const-string v0, "org.telegram.messenger.AndroidUtilities"

    new-instance v1, Lcom/eblannft/core/GiftReveal$3;

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    move v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/eblannft/core/GiftReveal$3;-><init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;JJZ)V

    .line 164
    :try_start_c
    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_24

    .line 165
    const-string p1, "runOnUIThread"

    const/4 p2, 0x1

    new-array p3, p2, [Ljava/lang/Class;

    const-class p4, Ljava/lang/Runnable;

    const/4 p5, 0x0

    aput-object p4, p3, p5

    new-array p2, p2, [Ljava/lang/Object;

    aput-object v1, p2, p5

    invoke-static {v0, p1, p3, p2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 166
    :cond_24
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_28

    return-void

    :catchall_28
    move-exception v0

    move-object p1, v0

    .line 167
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "buyForDispatch "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-void
.end method

.method showPurchase(Ljava/lang/String;J)V
    .registers 8

    .line 71
    const-string v0, "org.telegram.messenger.AndroidUtilities"

    new-instance v1, Lcom/eblannft/core/GiftReveal$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/eblannft/core/GiftReveal$2;-><init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;J)V

    .line 78
    :try_start_7
    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_1f

    .line 79
    const-string p1, "runOnUIThread"

    const/4 p2, 0x1

    new-array p3, p2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/Runnable;

    const/4 v3, 0x0

    aput-object v2, p3, v3

    new-array p2, p2, [Ljava/lang/Object;

    aput-object v1, p2, v3

    invoke-static {v0, p1, p3, p2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 80
    :cond_1f
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_22
    .catchall {:try_start_7 .. :try_end_22} :catchall_23

    return-void

    :catchall_23
    move-exception p1

    .line 81
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "buyDispatch "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-void
.end method

.method showSent(Ljava/lang/String;JLjava/lang/String;ZZ)V
    .registers 16

    .line 260
    const-string v0, "org.telegram.messenger.AndroidUtilities"

    new-instance v1, Lcom/eblannft/core/GiftReveal$5;

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object v6, p4

    move v7, p5

    move v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/eblannft/core/GiftReveal$5;-><init>(Lcom/eblannft/core/GiftReveal;Ljava/lang/String;JLjava/lang/String;ZZ)V

    .line 267
    :try_start_d
    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_25

    .line 268
    const-string p1, "runOnUIThread"

    const/4 p2, 0x1

    new-array p3, p2, [Ljava/lang/Class;

    const-class p4, Ljava/lang/Runnable;

    const/4 p5, 0x0

    aput-object p4, p3, p5

    new-array p2, p2, [Ljava/lang/Object;

    aput-object v1, p2, p5

    invoke-static {v0, p1, p3, p2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 269
    :cond_25
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_28
    .catchall {:try_start_d .. :try_end_28} :catchall_29

    return-void

    :catchall_29
    move-exception v0

    move-object p1, v0

    .line 270
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "sentDispatch "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/eblannft/core/GiftReveal;->lastResult:Ljava/lang/String;

    return-void
.end method
