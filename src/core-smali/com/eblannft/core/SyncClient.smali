.class final Lcom/eblannft/core/SyncClient;
.super Ljava/lang/Object;
.source "SyncClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/eblannft/core/SyncClient$RecordSink;,
        Lcom/eblannft/core/SyncClient$TransferSink;
    }
.end annotation


# static fields
.field static final BADGE_INTERVAL_MS:I = 0x1d4c0

.field private static final CHANNEL_KEY_PREFIX:Ljava/lang/String; = "tg-channel:"

.field static final DEFAULT_KEY:Ljava/lang/String; = ""

.field static final DEFAULT_SERVER:Ljava/lang/String; = ""

.field static final FULL_PUSH_INTERVAL_MS:J = 0xafc8L

.field static final INITIAL_DELAY_MS:I = 0x1f40

.field static final PULL_INTERVAL_MS:I = 0x1770

.field static final PULL_TICK_MS:I = 0x3e8

.field static final PUSH_INTERVAL_MS:I = 0x2ee0

.field static final TIMEOUT_MS:I = 0x1770

.field static final TRANSFER_INTERVAL_MS:I = 0x1f40

.field private static final USER_KEY_PREFIX:Ljava/lang/String; = "tg-main:"

.field static final WATCH_REPULL_MS:J = 0x2710L

.field static final WATCH_TTL_MS:J = 0x4e20L


# instance fields
.field volatile badgeAttempts:J

.field volatile badgeFail:J

.field volatile badgeOk:J

.field private volatile badges:Lcom/eblannft/core/Badges;

.field private final cache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final cacheFingerprint:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final cacheTs:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private volatile enabled:Z

.field private volatile lastBadgeFetchMs:J

.field volatile lastBadgeResult:Ljava/lang/String;

.field volatile lastError:Ljava/lang/String;

.field private volatile lastFullPushMs:J

.field volatile lastPayloadBytes:I

.field volatile lastPullResult:Ljava/lang/String;

.field volatile lastPushResult:Ljava/lang/String;

.field private volatile lastPushedVersion:J

.field volatile lastSelfTest:Ljava/lang/String;

.field private volatile lastTransferFetchMs:J

.field volatile lastTransferResult:Ljava/lang/String;

.field private final lock:Ljava/lang/Object;

.field private volatile myId:J

.field private volatile pluginKey:Ljava/lang/String;

.field volatile pullAttempts:J

.field volatile pullFail:J

.field volatile pullOk:J

.field private final pullQueue:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private pullThread:Ljava/lang/Thread;

.field volatile pullUnchanged:J

.field volatile pushAttempts:J

.field volatile pushFail:J

.field volatile pushOk:J

.field private pushThread:Ljava/lang/Thread;

.field private volatile recordSink:Lcom/eblannft/core/SyncClient$RecordSink;

.field private volatile running:Z

.field private volatile serverUrl:Ljava/lang/String;

.field private volatile store:Lcom/eblannft/core/Store;

.field private volatile transferSink:Lcom/eblannft/core/SyncClient$TransferSink;

.field private final watched:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field volatile xferApplied:J

.field volatile xferPolls:J

.field volatile xferPushFail:J

.field volatile xferPushOk:J


# direct methods
.method static bridge synthetic -$$Nest$fgetmyId(Lcom/eblannft/core/SyncClient;)J
    .registers 3

    iget-wide v0, p0, Lcom/eblannft/core/SyncClient;->myId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mfetchBadges(Lcom/eblannft/core/SyncClient;)V
    .registers 1

    invoke-direct {p0}, Lcom/eblannft/core/SyncClient;->fetchBadges()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhttp(Lcom/eblannft/core/SyncClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/eblannft/core/SyncClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpullLoop(Lcom/eblannft/core/SyncClient;)V
    .registers 1

    invoke-direct {p0}, Lcom/eblannft/core/SyncClient;->pullLoop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpushLoop(Lcom/eblannft/core/SyncClient;)V
    .registers 1

    invoke-direct {p0}, Lcom/eblannft/core/SyncClient;->pushLoop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smparseInt(Ljava/lang/String;)I
    .registers 1

    invoke-static {p0}, Lcom/eblannft/core/SyncClient;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smtrunc(Ljava/lang/String;I)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(JLcom/eblannft/core/Store;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 62
    iput-boolean v0, p0, Lcom/eblannft/core/SyncClient;->enabled:Z

    const/4 v0, 0x0

    .line 66
    iput-boolean v0, p0, Lcom/eblannft/core/SyncClient;->running:Z

    const-wide/16 v1, 0x0

    .line 70
    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->lastBadgeFetchMs:J

    .line 71
    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->badgeAttempts:J

    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->badgeOk:J

    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->badgeFail:J

    .line 72
    const-string v3, "(none)"

    iput-object v3, p0, Lcom/eblannft/core/SyncClient;->lastBadgeResult:Ljava/lang/String;

    .line 76
    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->lastTransferFetchMs:J

    .line 77
    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->xferPushOk:J

    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->xferPushFail:J

    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->xferPolls:J

    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->xferApplied:J

    .line 78
    iput-object v3, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    .line 83
    new-instance v4, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v4}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v4, p0, Lcom/eblannft/core/SyncClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    .line 84
    new-instance v4, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v4}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v4, p0, Lcom/eblannft/core/SyncClient;->cacheTs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 87
    new-instance v4, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v4}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v4, p0, Lcom/eblannft/core/SyncClient;->cacheFingerprint:Ljava/util/concurrent/ConcurrentHashMap;

    .line 88
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v4, p0, Lcom/eblannft/core/SyncClient;->pullQueue:Ljava/util/LinkedHashSet;

    .line 89
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v4, p0, Lcom/eblannft/core/SyncClient;->lock:Ljava/lang/Object;

    .line 92
    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->pushAttempts:J

    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->pushOk:J

    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->pushFail:J

    .line 93
    iput v0, p0, Lcom/eblannft/core/SyncClient;->lastPayloadBytes:I

    .line 94
    iput-object v3, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;

    .line 95
    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->pullAttempts:J

    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->pullOk:J

    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->pullFail:J

    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->pullUnchanged:J

    .line 96
    iput-object v3, p0, Lcom/eblannft/core/SyncClient;->lastPullResult:Ljava/lang/String;

    .line 97
    iput-object v3, p0, Lcom/eblannft/core/SyncClient;->lastSelfTest:Ljava/lang/String;

    .line 98
    const-string v0, ""

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    .line 164
    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->lastFullPushMs:J

    const-wide/16 v1, -0x1

    .line 212
    iput-wide v1, p0, Lcom/eblannft/core/SyncClient;->lastPushedVersion:J

    .line 307
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/eblannft/core/SyncClient;->watched:Ljava/util/concurrent/ConcurrentHashMap;

    .line 101
    iput-wide p1, p0, Lcom/eblannft/core/SyncClient;->myId:J

    .line 102
    iput-object p3, p0, Lcom/eblannft/core/SyncClient;->store:Lcom/eblannft/core/Store;

    .line 103
    invoke-static {p4}, Lcom/eblannft/core/SyncClient;->trimUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->serverUrl:Ljava/lang/String;

    if-nez p5, :cond_7a

    move-object p5, v0

    .line 104
    :cond_7a
    iput-object p5, p0, Lcom/eblannft/core/SyncClient;->pluginKey:Ljava/lang/String;

    return-void
.end method

.method private ackTransfers(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 494
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 495
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_9

    .line 496
    :cond_19
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 497
    const-string v1, "event_ids"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 498
    const-string v0, "POST"

    iget-wide v1, p0, Lcom/eblannft/core/SyncClient;->myId:J

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/ack"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, Lcom/eblannft/core/SyncClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    :try_end_47
    .catchall {:try_start_0 .. :try_end_47} :catchall_48

    return-void

    :catchall_48
    move-exception p1

    .line 499
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "xferack: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    return-void
.end method

.method private fetchBadges()V
    .registers 9

    .line 383
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->badges:Lcom/eblannft/core/Badges;

    if-nez v0, :cond_5

    return-void

    .line 384
    :cond_5
    iget-wide v0, p0, Lcom/eblannft/core/SyncClient;->badgeAttempts:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/SyncClient;->badgeAttempts:J

    .line 385
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/eblannft/core/SyncClient;->lastBadgeFetchMs:J

    .line 386
    const-string v0, ""

    const/4 v1, 0x0

    const-string v4, "GET"

    invoke-direct {p0, v4, v0, v1}, Lcom/eblannft/core/SyncClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 387
    aget-object v4, v0, v1

    invoke-static {v4}, Lcom/eblannft/core/SyncClient;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0xc8

    if-lt v4, v5, :cond_88

    const/16 v5, 0x12c

    if-ge v4, v5, :cond_88

    const/4 v5, 0x1

    .line 388
    aget-object v6, v0, v5

    if-eqz v6, :cond_88

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x2

    if-le v6, v7, :cond_88

    .line 389
    iget-object v1, p0, Lcom/eblannft/core/SyncClient;->badges:Lcom/eblannft/core/Badges;

    aget-object v0, v0, v5

    invoke-virtual {v1, v0}, Lcom/eblannft/core/Badges;->updateFromJson(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_67

    .line 390
    iget-wide v0, p0, Lcom/eblannft/core/SyncClient;->badgeOk:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/SyncClient;->badgeOk:J

    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->badges:Lcom/eblannft/core/Badges;

    invoke-virtual {v0}, Lcom/eblannft/core/Badges;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OK code="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " badges="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastBadgeResult:Ljava/lang/String;

    return-void

    .line 391
    :cond_67
    iget-wide v0, p0, Lcom/eblannft/core/SyncClient;->badgeFail:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/SyncClient;->badgeFail:J

    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->badges:Lcom/eblannft/core/Badges;

    iget-object v0, v0, Lcom/eblannft/core/Badges;->lastError:Ljava/lang/String;

    const/16 v1, 0x78

    invoke-static {v0, v1}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "parse FAIL "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastBadgeResult:Ljava/lang/String;

    return-void

    .line 393
    :cond_88
    iget-wide v4, p0, Lcom/eblannft/core/SyncClient;->badgeFail:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/eblannft/core/SyncClient;->badgeFail:J

    aget-object v0, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FAIL code="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastBadgeResult:Ljava/lang/String;

    return-void
.end method

.method private fetchOne(J)V
    .registers 21

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    .line 339
    iget-wide v4, v1, Lcom/eblannft/core/SyncClient;->pullAttempts:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iput-wide v4, v1, Lcom/eblannft/core/SyncClient;->pullAttempts:J

    .line 340
    const-string v0, "GET"

    invoke-static {v2, v3}, Lcom/eblannft/core/SyncClient;->keyFor(J)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, ""

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/state"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v1, v0, v4, v5}, Lcom/eblannft/core/SyncClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    .line 341
    aget-object v8, v0, v4

    invoke-static {v8}, Lcom/eblannft/core/SyncClient;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/16 v9, 0xc8

    if-lt v8, v9, :cond_1d4

    const/16 v9, 0x12c

    if-ge v8, v9, :cond_1d4

    const/4 v8, 0x1

    .line 342
    aget-object v9, v0, v8

    if-eqz v9, :cond_1d4

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x2

    if-le v9, v10, :cond_1d4

    .line 344
    :try_start_46
    new-instance v9, Lorg/json/JSONObject;

    aget-object v10, v0, v8

    invoke-direct {v9, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 345
    aget-object v0, v0, v8

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    .line 346
    iget-object v10, v1, Lcom/eblannft/core/SyncClient;->cacheFingerprint:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    if-eqz v10, :cond_6a

    .line 347
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-eq v10, v0, :cond_68

    goto :goto_6a

    :cond_68
    const/4 v10, 0x0

    goto :goto_6b

    :cond_6a
    :goto_6a
    const/4 v10, 0x1

    .line 348
    :goto_6b
    iget-object v11, v1, Lcom/eblannft/core/SyncClient;->lock:Ljava/lang/Object;

    monitor-enter v11
    :try_end_6e
    .catchall {:try_start_46 .. :try_end_6e} :catchall_1a8

    .line 349
    :try_start_6e
    iget-object v12, v1, Lcom/eblannft/core/SyncClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-virtual {v12, v13, v9}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v12, v1, Lcom/eblannft/core/SyncClient;->cacheTs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-virtual {v12, v13, v14}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    iget-object v12, v1, Lcom/eblannft/core/SyncClient;->cacheFingerprint:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v12, v13, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    iget-object v0, v1, Lcom/eblannft/core/SyncClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    const/16 v12, 0x100

    if-le v0, v12, :cond_ea

    .line 353
    iget-object v0, v1, Lcom/eblannft/core/SyncClient;->cacheTs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide v12, 0x7fffffffffffffffL

    :cond_ae
    :goto_ae
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_d9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    .line 354
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Long;

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    cmp-long v17, v15, v12

    if-gez v17, :cond_ae

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    goto :goto_ae

    :cond_d9
    if-eqz v5, :cond_ea

    .line 355
    iget-object v0, v1, Lcom/eblannft/core/SyncClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v5}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v1, Lcom/eblannft/core/SyncClient;->cacheTs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v5}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v1, Lcom/eblannft/core/SyncClient;->cacheFingerprint:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v5}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    :cond_ea
    monitor-exit v11
    :try_end_eb
    .catchall {:try_start_6e .. :try_end_eb} :catchall_1a5

    .line 358
    :try_start_eb
    iget-wide v11, v1, Lcom/eblannft/core/SyncClient;->pullOk:J

    add-long/2addr v11, v6

    iput-wide v11, v1, Lcom/eblannft/core/SyncClient;->pullOk:J

    .line 359
    const-string v0, "username_state"

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 360
    const-string v5, "number_state"

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 361
    const-string v11, "rating_state"

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 362
    invoke-static {v9}, Lcom/eblannft/core/SyncClient;->remoteGiftCount(Lorg/json/JSONObject;)I

    move-result v12

    const-string v13, "wear_active"

    .line 363
    invoke-virtual {v9, v13, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v13

    if-eqz v0, :cond_118

    const-string v14, "enabled"

    .line 364
    invoke-virtual {v0, v14, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_118

    const/4 v0, 0x1

    goto :goto_119

    :cond_118
    const/4 v0, 0x0

    :goto_119
    if-eqz v5, :cond_125

    const-string v14, "enabled"

    .line 365
    invoke-virtual {v5, v14, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_125

    const/4 v5, 0x1

    goto :goto_126

    :cond_125
    const/4 v5, 0x0

    :goto_126
    if-eqz v11, :cond_131

    const-string v14, "enabled"

    .line 366
    invoke-virtual {v11, v14, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_131

    const/4 v4, 0x1

    :cond_131
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "OK uid="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " gifts="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " wear="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " un="

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " num="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " rat="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/SyncClient;->lastPullResult:Ljava/lang/String;

    .line 367
    iget-object v0, v1, Lcom/eblannft/core/SyncClient;->recordSink:Lcom/eblannft/core/SyncClient$RecordSink;
    :try_end_17a
    .catchall {:try_start_eb .. :try_end_17a} :catchall_1a8

    if-eqz v10, :cond_19d

    if-eqz v0, :cond_19d

    .line 369
    :try_start_17e
    invoke-interface {v0, v2, v3, v9}, Lcom/eblannft/core/SyncClient$RecordSink;->onRecord(JLorg/json/JSONObject;)V
    :try_end_181
    .catchall {:try_start_17e .. :try_end_181} :catchall_182

    goto :goto_1d3

    :catchall_182
    move-exception v0

    :try_start_183
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "recSink: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    goto :goto_1d3

    :cond_19d
    if-nez v10, :cond_1d3

    .line 371
    iget-wide v4, v1, Lcom/eblannft/core/SyncClient;->pullUnchanged:J

    add-long/2addr v4, v6

    iput-wide v4, v1, Lcom/eblannft/core/SyncClient;->pullUnchanged:J
    :try_end_1a4
    .catchall {:try_start_183 .. :try_end_1a4} :catchall_1a8

    goto :goto_1d3

    :catchall_1a5
    move-exception v0

    .line 357
    :try_start_1a6
    monitor-exit v11
    :try_end_1a7
    .catchall {:try_start_1a6 .. :try_end_1a7} :catchall_1a5

    :try_start_1a7
    throw v0
    :try_end_1a8
    .catchall {:try_start_1a7 .. :try_end_1a8} :catchall_1a8

    :catchall_1a8
    move-exception v0

    .line 374
    iget-wide v4, v1, Lcom/eblannft/core/SyncClient;->pullFail:J

    add-long/2addr v4, v6

    iput-wide v4, v1, Lcom/eblannft/core/SyncClient;->pullFail:J

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x78

    invoke-static {v0, v4}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "parse FAIL uid="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/SyncClient;->lastPullResult:Ljava/lang/String;

    :cond_1d3
    :goto_1d3
    return-void

    .line 377
    :cond_1d4
    iget-wide v8, v1, Lcom/eblannft/core/SyncClient;->pullFail:J

    add-long/2addr v8, v6

    iput-wide v8, v1, Lcom/eblannft/core/SyncClient;->pullFail:J

    aget-object v0, v0, v4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "FAIL uid="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " code="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/SyncClient;->lastPullResult:Ljava/lang/String;

    return-void
.end method

.method private fetchTransfers()V
    .registers 12

    .line 462
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/eblannft/core/SyncClient;->lastTransferFetchMs:J

    .line 463
    iget-wide v0, p0, Lcom/eblannft/core/SyncClient;->xferPolls:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/SyncClient;->xferPolls:J

    .line 464
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->transferSink:Lcom/eblannft/core/SyncClient$TransferSink;

    if-nez v0, :cond_13

    goto/16 :goto_e7

    .line 466
    :cond_13
    iget-wide v4, p0, Lcom/eblannft/core/SyncClient;->myId:J

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, ""

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "GET"

    const/4 v5, 0x0

    invoke-direct {p0, v4, v1, v5}, Lcom/eblannft/core/SyncClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    .line 467
    aget-object v6, v1, v4

    invoke-static {v6}, Lcom/eblannft/core/SyncClient;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/16 v7, 0xc8

    if-lt v6, v7, :cond_e8

    const/16 v7, 0x12c

    if-ge v6, v7, :cond_e8

    const/4 v6, 0x1

    .line 468
    aget-object v7, v1, v6

    if-eqz v7, :cond_e8

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x2

    if-ge v7, v8, :cond_48

    goto/16 :goto_e8

    .line 473
    :cond_48
    :try_start_48
    new-instance v7, Lorg/json/JSONObject;

    aget-object v1, v1, v6

    invoke-direct {v7, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 474
    const-string v1, "transfers"

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_59

    const/4 v6, 0x0

    goto :goto_5d

    .line 475
    :cond_59
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    .line 476
    :goto_5d
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    :goto_62
    if-ge v4, v6, :cond_9e

    .line 478
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8
    :try_end_68
    .catchall {:try_start_48 .. :try_end_68} :catchall_cb

    if-nez v8, :cond_6b

    goto :goto_9b

    .line 481
    :cond_6b
    :try_start_6b
    invoke-interface {v0, v8}, Lcom/eblannft/core/SyncClient$TransferSink;->apply(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v8
    :try_end_6f
    .catchall {:try_start_6b .. :try_end_6f} :catchall_70

    goto :goto_8b

    :catchall_70
    move-exception v8

    :try_start_71
    invoke-static {v8}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "apply: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    move-object v8, v5

    :goto_8b
    if-eqz v8, :cond_9b

    .line 482
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_9b

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-wide v8, p0, Lcom/eblannft/core/SyncClient;->xferApplied:J

    add-long/2addr v8, v2

    iput-wide v8, p0, Lcom/eblannft/core/SyncClient;->xferApplied:J

    :cond_9b
    :goto_9b
    add-int/lit8 v4, v4, 0x1

    goto :goto_62

    .line 484
    :cond_9e
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a7

    invoke-direct {p0, v7}, Lcom/eblannft/core/SyncClient;->ackTransfers(Ljava/util/List;)V

    .line 485
    :cond_a7
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "poll OK got="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " acked="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;
    :try_end_ca
    .catchall {:try_start_71 .. :try_end_ca} :catchall_cb

    goto :goto_e7

    :catchall_cb
    move-exception v0

    .line 487
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x78

    invoke-static {v0, v1}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "poll parse FAIL "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    :goto_e7
    return-void

    .line 469
    :cond_e8
    :goto_e8
    aget-object v0, v1, v4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "poll FAIL code="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    return-void
.end method

.method private http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 13

    # CLEAN BUILD: the entire HTTP layer was removed. This is the single
    # network choke point of the core — every sync/transfer/badge operation
    # funnels through it. It now fails locally with code "000" without ever
    # opening a socket, so callers degrade gracefully to local-only mode.

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "000"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, ""

    aput-object v2, v0, v1

    return-object v0
.end method

.method private static keyFor(J)Ljava/lang/String;
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_16

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tg-main:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_d
    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_16
    neg-long p0, p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tg-channel:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_d
.end method

.method private static parseInt(Ljava/lang/String;)I
    .registers 1

    .line 593
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    const/4 p0, -0x1

    return p0
.end method

.method private pullLoop()V
    .registers 6

    const-wide/16 v0, 0xfa0

    .line 279
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_5} :catch_d0

    .line 280
    :goto_5
    iget-boolean v0, p0, Lcom/eblannft/core/SyncClient;->running:Z

    if-eqz v0, :cond_d0

    .line 282
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->badges:Lcom/eblannft/core/Badges;

    if-eqz v0, :cond_35

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/eblannft/core/SyncClient;->lastBadgeFetchMs:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x1d4c0

    cmp-long v4, v0, v2

    if-lez v4, :cond_35

    .line 283
    :try_start_1b
    invoke-direct {p0}, Lcom/eblannft/core/SyncClient;->fetchBadges()V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    goto :goto_35

    :catchall_1f
    move-exception v0

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "badges: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    .line 286
    :cond_35
    :goto_35
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->transferSink:Lcom/eblannft/core/SyncClient$TransferSink;

    if-eqz v0, :cond_6c

    iget-boolean v0, p0, Lcom/eblannft/core/SyncClient;->enabled:Z

    if-eqz v0, :cond_6c

    iget-wide v0, p0, Lcom/eblannft/core/SyncClient;->myId:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_6c

    .line 287
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/eblannft/core/SyncClient;->lastTransferFetchMs:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f40

    cmp-long v4, v0, v2

    if-lez v4, :cond_6c

    .line 288
    :try_start_52
    invoke-direct {p0}, Lcom/eblannft/core/SyncClient;->fetchTransfers()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_56

    goto :goto_6c

    :catchall_56
    move-exception v0

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "xfer: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    .line 290
    :cond_6c
    :goto_6c
    iget-boolean v0, p0, Lcom/eblannft/core/SyncClient;->enabled:Z

    if-eqz v0, :cond_8a

    :try_start_70
    invoke-direct {p0}, Lcom/eblannft/core/SyncClient;->requeueWatched()V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_74

    goto :goto_8a

    :catchall_74
    move-exception v0

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "watch: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    .line 292
    :cond_8a
    :goto_8a
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 293
    :try_start_8d
    iget-object v1, p0, Lcom/eblannft/core/SyncClient;->pullQueue:Ljava/util/LinkedHashSet;

    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 294
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_a4

    :cond_a3
    const/4 v2, 0x0

    .line 295
    :goto_a4
    monitor-exit v0
    :try_end_a5
    .catchall {:try_start_8d .. :try_end_a5} :catchall_cd

    if-eqz v2, :cond_c5

    .line 297
    :try_start_a7
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/eblannft/core/SyncClient;->fetchOne(J)V
    :try_end_ae
    .catchall {:try_start_a7 .. :try_end_ae} :catchall_af

    goto :goto_c5

    :catchall_af
    move-exception v0

    .line 298
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pull: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    :cond_c5
    :goto_c5
    const-wide/16 v0, 0x3e8

    .line 300
    :try_start_c7
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_ca
    .catch Ljava/lang/InterruptedException; {:try_start_c7 .. :try_end_ca} :catch_cc

    goto/16 :goto_5

    :catch_cc
    return-void

    :catchall_cd
    move-exception v1

    .line 295
    :try_start_ce
    monitor-exit v0
    :try_end_cf
    .catchall {:try_start_ce .. :try_end_cf} :catchall_cd

    throw v1

    :catch_d0
    :cond_d0
    return-void
.end method

.method private pushLoop()V
    .registers 12

    const-wide/16 v0, 0x1f40

    .line 167
    :try_start_2
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_5} :catch_72

    .line 168
    :goto_5
    iget-boolean v0, p0, Lcom/eblannft/core/SyncClient;->running:Z

    if-eqz v0, :cond_72

    .line 174
    :try_start_9
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->store:Lcom/eblannft/core/Store;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1d

    .line 175
    iget-object v3, p0, Lcom/eblannft/core/SyncClient;->serverUrl:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/eblannft/core/Store;->getLastSyncServer()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    const/4 v3, 0x1

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x0

    .line 181
    :goto_1e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 182
    iget-wide v6, p0, Lcom/eblannft/core/SyncClient;->lastFullPushMs:J

    sub-long v6, v4, v6

    const-wide/32 v8, 0xafc8

    cmp-long v10, v6, v8

    if-lez v10, :cond_2f

    const/4 v6, 0x1

    goto :goto_30

    :cond_2f
    const/4 v6, 0x0

    :goto_30
    if-nez v3, :cond_36

    if-eqz v6, :cond_35

    goto :goto_36

    :cond_35
    const/4 v1, 0x0

    .line 183
    :cond_36
    :goto_36
    invoke-virtual {p0, v1}, Lcom/eblannft/core/SyncClient;->pushOnce(Z)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6c

    .line 184
    const-string v2, "OK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4c

    const-string v2, "skip-empty"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6c

    .line 185
    :cond_4c
    iput-wide v4, p0, Lcom/eblannft/core/SyncClient;->lastFullPushMs:J

    if-eqz v3, :cond_6c

    .line 186
    iget-object v1, p0, Lcom/eblannft/core/SyncClient;->serverUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/eblannft/core/Store;->setLastSyncServer(Ljava/lang/String;)Ljava/lang/String;
    :try_end_55
    .catchall {:try_start_9 .. :try_end_55} :catchall_56

    goto :goto_6c

    :catchall_56
    move-exception v0

    .line 189
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "loop: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    :cond_6c
    :goto_6c
    const-wide/16 v0, 0x2ee0

    .line 190
    :try_start_6e
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_71
    .catch Ljava/lang/InterruptedException; {:try_start_6e .. :try_end_71} :catch_72

    goto :goto_5

    :catch_72
    :cond_72
    return-void
.end method

.method private static readStream(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 584
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    .line 585
    new-array v1, v1, [B

    .line 587
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_15

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 588
    :cond_15
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 589
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method static remoteGiftCount(Lorg/json/JSONObject;)I
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 512
    :cond_4
    const-string v1, "gifts"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_d

    return v0

    :cond_d
    const/4 v1, 0x0

    .line 515
    :goto_e
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_40

    .line 516
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1b

    goto :goto_3d

    .line 518
    :cond_1b
    const-string v3, "b64"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2b

    .line 519
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_31

    :cond_2b
    const-string v3, "payload_b64"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_31
    if-eqz v3, :cond_3d

    .line 520
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x10

    if-lt v2, v3, :cond_3d

    add-int/lit8 v1, v1, 0x1

    :cond_3d
    :goto_3d
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_40
    return v1
.end method

.method private requeueWatched()V
    .registers 12

    .line 326
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 327
    iget-object v2, p0, Lcom/eblannft/core/SyncClient;->watched:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_86

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 328
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 329
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long v6, v0, v6

    const-wide/16 v8, 0x4e20

    cmp-long v10, v6, v8

    if-lez v10, :cond_40

    iget-object v4, p0, Lcom/eblannft/core/SyncClient;->watched:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    .line 330
    :cond_40
    iget-object v3, p0, Lcom/eblannft/core/SyncClient;->lock:Ljava/lang/Object;

    monitor-enter v3

    .line 331
    :try_start_43
    iget-object v6, p0, Lcom/eblannft/core/SyncClient;->pullQueue:Ljava/util/LinkedHashSet;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_51

    monitor-exit v3

    goto :goto_e

    .line 332
    :cond_51
    iget-object v6, p0, Lcom/eblannft/core/SyncClient;->cacheTs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6e

    iget-object v6, p0, Lcom/eblannft/core/SyncClient;->cacheTs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    goto :goto_70

    :cond_6e
    const-wide/16 v6, 0x0

    :goto_70
    sub-long v6, v0, v6

    const-wide/16 v8, 0x2710

    cmp-long v10, v6, v8

    if-lez v10, :cond_81

    .line 333
    iget-object v6, p0, Lcom/eblannft/core/SyncClient;->pullQueue:Ljava/util/LinkedHashSet;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 334
    :cond_81
    monitor-exit v3

    goto :goto_e

    :catchall_83
    move-exception v0

    monitor-exit v3
    :try_end_85
    .catchall {:try_start_43 .. :try_end_85} :catchall_83

    throw v0

    :cond_86
    return-void
.end method

.method private static snapshotEmpty(Lorg/json/JSONObject;)Z
    .registers 7

    const/4 v0, 0x0

    .line 261
    :try_start_1
    const-string v1, "authoritative_gift_state"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_5f

    const-string v1, "gift_deletion_epoch"

    const-wide/16 v2, 0x0

    .line 262
    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v1, v4, v2

    if-lez v1, :cond_16

    goto :goto_5f

    .line 263
    :cond_16
    const-string v1, "gifts"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_25

    .line 264
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_25

    return v0

    .line 265
    :cond_25
    const-string v1, "wear_active"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2e

    return v0

    .line 266
    :cond_2e
    const-string v1, "username_state"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_34
    .catchall {:try_start_1 .. :try_end_34} :catchall_5f

    .line 267
    const-string v2, "enabled"

    if-eqz v1, :cond_3f

    :try_start_38
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3f

    return v0

    .line 268
    :cond_3f
    const-string v1, "number_state"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_4e

    .line 269
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_4e

    return v0

    .line 270
    :cond_4e
    const-string v1, "rating_state"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_5d

    .line 271
    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_5a
    .catchall {:try_start_38 .. :try_end_5a} :catchall_5f

    if-eqz p0, :cond_5d

    return v0

    :cond_5d
    const/4 p0, 0x1

    return p0

    :catchall_5f
    :cond_5f
    :goto_5f
    return v0
.end method

.method private static trimUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_1e

    .line 108
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1e

    .line 109
    :cond_9
    :goto_9
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_9

    :cond_1d
    return-object p0

    .line 108
    :cond_1e
    :goto_1e
    const-string p0, ""

    return-object p0
.end method

.method private static trunc(Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    .line 597
    const-string p0, "null"

    return-object p0

    .line 598
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_c

    return-object p0

    :cond_c
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "..."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method bindBadges(Lcom/eblannft/core/Badges;)V
    .registers 2

    .line 116
    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->badges:Lcom/eblannft/core/Badges;

    return-void
.end method

.method bindRecordSink(Lcom/eblannft/core/SyncClient$RecordSink;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->recordSink:Lcom/eblannft/core/SyncClient$RecordSink;

    return-void
.end method

.method bindTransferSink(Lcom/eblannft/core/SyncClient$TransferSink;)V
    .registers 2

    .line 119
    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->transferSink:Lcom/eblannft/core/SyncClient$TransferSink;

    return-void
.end method

.method cacheSize()I
    .registers 2

    .line 508
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    return v0
.end method

.method fetchBadgesNowAsync()Ljava/lang/String;
    .registers 4

    .line 399
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/eblannft/core/SyncClient$4;

    invoke-direct {v1, p0}, Lcom/eblannft/core/SyncClient$4;-><init>(Lcom/eblannft/core/SyncClient;)V

    const-string v2, "eblannft-badges-now"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 402
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 403
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 404
    const-string v0, "badge fetch scheduled \u2014 tap \'poll sync\' for result"

    return-object v0
.end method

.method getCachedRecord(J)Lorg/json/JSONObject;
    .registers 4

    .line 505
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    return-object p1
.end method

.method getServer()Ljava/lang/String;
    .registers 2

    .line 140
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->serverUrl:Ljava/lang/String;

    return-object v0
.end method

.method mergeRemoteGift(JLjava/lang/String;)Z
    .registers 11

    const-string v0, "merge FAIL code="

    const-string v1, "merge OK -> "

    const-string v2, ""

    const-string v3, "{\"gifts\":["

    .line 429
    iget-boolean v4, p0, Lcom/eblannft/core/SyncClient;->enabled:Z

    const/4 v5, 0x0

    if-nez v4, :cond_12

    const-string p1, "merge disabled"

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    return v5

    .line 431
    :cond_12
    :try_start_12
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v3, "]}"

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 432
    const-string v3, "POST"

    invoke-static {p1, p2}, Lcom/eblannft/core/SyncClient;->keyFor(J)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/gifts"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v3, v2, p3}, Lcom/eblannft/core/SyncClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 433
    aget-object v2, p3, v5

    invoke-static {v2}, Lcom/eblannft/core/SyncClient;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0xc8

    const/4 v4, 0x1

    if-lt v2, v3, :cond_5f

    const/16 v3, 0x12c

    if-ge v2, v3, :cond_5f

    .line 434
    aget-object v2, p3, v4

    if-eqz v2, :cond_5f

    const-string v3, "\"ok\""

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5f

    const/4 v2, 0x1

    goto :goto_60

    :cond_5f
    const/4 v2, 0x0

    :goto_60
    if-eqz v2, :cond_72

    .line 435
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    return v2

    .line 436
    :cond_72
    aget-object p1, p3, v5

    aget-object p2, p3, v4

    const/16 p3, 0xa0

    invoke-static {p2, p3}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;
    :try_end_95
    .catchall {:try_start_12 .. :try_end_95} :catchall_96

    return v2

    :catchall_96
    move-exception p1

    .line 438
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "merge: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x78

    invoke-static {p1, p2}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "merge EXC "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    return v5
.end method

.method poll()Ljava/lang/String;
    .registers 44

    move-object/from16 v0, p0

    .line 602
    iget-boolean v1, v0, Lcom/eblannft/core/SyncClient;->enabled:Z

    iget-object v2, v0, Lcom/eblannft/core/SyncClient;->serverUrl:Ljava/lang/String;

    iget-wide v3, v0, Lcom/eblannft/core/SyncClient;->myId:J

    iget-wide v5, v0, Lcom/eblannft/core/SyncClient;->pushAttempts:J

    iget-wide v7, v0, Lcom/eblannft/core/SyncClient;->pushOk:J

    iget-wide v9, v0, Lcom/eblannft/core/SyncClient;->pushFail:J

    iget v11, v0, Lcom/eblannft/core/SyncClient;->lastPayloadBytes:I

    iget-object v12, v0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->pullAttempts:J

    move-wide v15, v13

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->pullOk:J

    move-wide/from16 v17, v13

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->pullFail:J

    move-wide/from16 v19, v13

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->pullUnchanged:J

    move-wide/from16 v21, v15

    .line 609
    invoke-virtual {v0}, Lcom/eblannft/core/SyncClient;->cacheSize()I

    move-result v15

    move/from16 v16, v15

    iget-object v15, v0, Lcom/eblannft/core/SyncClient;->lastPullResult:Ljava/lang/String;

    move-object/from16 v23, v15

    iget-object v15, v0, Lcom/eblannft/core/SyncClient;->lastSelfTest:Ljava/lang/String;

    move-wide/from16 v24, v13

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->badgeAttempts:J

    move-wide/from16 v26, v13

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->badgeOk:J

    move-wide/from16 v28, v13

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->badgeFail:J

    move-wide/from16 v30, v13

    iget-object v13, v0, Lcom/eblannft/core/SyncClient;->lastBadgeResult:Ljava/lang/String;

    move-object/from16 v32, v13

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->xferPolls:J

    move-wide/from16 v33, v13

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->xferApplied:J

    move-wide/from16 v35, v13

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->xferPushOk:J

    move-wide/from16 v37, v13

    iget-wide v13, v0, Lcom/eblannft/core/SyncClient;->xferPushFail:J

    move-wide/from16 v39, v13

    iget-object v13, v0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    .line 614
    iget-object v14, v0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    move/from16 v41, v14

    const-string v14, "]"

    if-eqz v41, :cond_66

    const-string v41, ""

    move-object/from16 v42, v15

    move-object/from16 v0, v41

    move-object/from16 v41, v13

    goto :goto_85

    :cond_66
    move-object/from16 v41, v13

    iget-object v13, v0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    const/16 v0, 0xc8

    invoke-static {v13, v0}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    new-instance v13, Ljava/lang/StringBuilder;

    move-object/from16 v42, v15

    const-string v15, " err=["

    invoke-direct {v13, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_85
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v15, "enabled="

    invoke-direct {v13, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v13, " server="

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " | push[attempts="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ok="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " fail="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " bytes="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " last="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "] | pull[attempts="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v5, v21

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v5, v17

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v5, v19

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " unchanged="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v5, v24

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " cache="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v5, v16

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v5, v23

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " selftest="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v5, v42

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "] | badge[attempts="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v5, v26

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v5, v28

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v30

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v32

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] | XFER[polls="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v33

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " applied="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v35

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pushOk="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v37

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pushFail="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v39

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v41

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method pullSelfTestAsync()Ljava/lang/String;
    .registers 4

    .line 527
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/eblannft/core/SyncClient$6;

    invoke-direct {v1, p0}, Lcom/eblannft/core/SyncClient$6;-><init>(Lcom/eblannft/core/SyncClient;)V

    const-string v2, "eblannft-sync-pulltest"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 549
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 550
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 551
    const-string v0, "pull self-test scheduled \u2014 tap \'poll sync\' for result"

    return-object v0
.end method

.method pushAuthoritativeStateAsync()V
    .registers 1

    .line 210
    invoke-virtual {p0}, Lcom/eblannft/core/SyncClient;->pushNowAsync()Ljava/lang/String;

    return-void
.end method

.method pushNowAsync()Ljava/lang/String;
    .registers 4

    .line 200
    iget-boolean v0, p0, Lcom/eblannft/core/SyncClient;->enabled:Z

    if-nez v0, :cond_7

    const-string v0, "disabled"

    return-object v0

    .line 201
    :cond_7
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/eblannft/core/SyncClient$3;

    invoke-direct {v1, p0}, Lcom/eblannft/core/SyncClient$3;-><init>(Lcom/eblannft/core/SyncClient;)V

    const-string v2, "eblannft-sync-pushnow"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 204
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 205
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 206
    const-string v0, "push scheduled \u2014 tap \'poll sync\' for result"

    return-object v0
.end method

.method declared-synchronized pushOnce()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 215
    :try_start_2
    invoke-virtual {p0, v0}, Lcom/eblannft/core/SyncClient;->pushOnce(Z)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_8

    monitor-exit p0

    return-object v0

    :catchall_8
    move-exception v0

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw v0
.end method

.method declared-synchronized pushOnce(Z)Ljava/lang/String;
    .registers 15

    const-string v0, "FAIL code="

    const-string v1, "OK "

    const-string v2, ""

    const-string v3, "EXC "

    const-string v4, "tg-main:"

    const-string v5, "push: "

    const-string v6, "skip-unchanged (v"

    monitor-enter p0

    .line 219
    :try_start_f
    iget-boolean v7, p0, Lcom/eblannft/core/SyncClient;->enabled:Z

    if-nez v7, :cond_1b

    const-string p1, "disabled"

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;

    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;
    :try_end_19
    .catchall {:try_start_f .. :try_end_19} :catchall_159

    monitor-exit p0

    return-object p1

    .line 220
    :cond_1b
    :try_start_1b
    iget-wide v7, p0, Lcom/eblannft/core/SyncClient;->myId:J

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-gtz v11, :cond_2b

    const-string p1, "no-uid"

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;

    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;
    :try_end_29
    .catchall {:try_start_1b .. :try_end_29} :catchall_159

    monitor-exit p0

    return-object p1

    .line 221
    :cond_2b
    :try_start_2b
    iget-object v7, p0, Lcom/eblannft/core/SyncClient;->store:Lcom/eblannft/core/Store;

    if-nez v7, :cond_37

    const-string p1, "no-store"

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;

    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_159

    monitor-exit p0

    return-object p1

    .line 222
    :cond_37
    :try_start_37
    iget-object v7, p0, Lcom/eblannft/core/SyncClient;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v7}, Lcom/eblannft/core/Store;->getWriteVersion()J

    move-result-wide v7

    if-nez p1, :cond_5e

    .line 223
    iget-wide v9, p0, Lcom/eblannft/core/SyncClient;->lastPushedVersion:J

    cmp-long p1, v7, v9

    if-nez p1, :cond_5e

    .line 224
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;

    .line 225
    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;
    :try_end_5c
    .catchall {:try_start_37 .. :try_end_5c} :catchall_159

    monitor-exit p0

    return-object p1

    .line 227
    :cond_5e
    :try_start_5e
    iget-wide v9, p0, Lcom/eblannft/core/SyncClient;->pushAttempts:J

    const-wide/16 v11, 0x1

    add-long/2addr v9, v11

    iput-wide v9, p0, Lcom/eblannft/core/SyncClient;->pushAttempts:J
    :try_end_65
    .catchall {:try_start_5e .. :try_end_65} :catchall_159

    .line 229
    :try_start_65
    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->store:Lcom/eblannft/core/Store;

    iget-wide v9, p0, Lcom/eblannft/core/SyncClient;->myId:J

    invoke-virtual {p1, v9, v10}, Lcom/eblannft/core/Store;->buildSyncSnapshot(J)Lorg/json/JSONObject;

    move-result-object p1

    .line 233
    invoke-static {p1}, Lcom/eblannft/core/SyncClient;->snapshotEmpty(Lorg/json/JSONObject;)Z

    move-result v6

    if-eqz v6, :cond_7b

    .line 234
    const-string p1, "skip-empty (no local data \u2014 server kept)"

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;

    .line 235
    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;
    :try_end_79
    .catchall {:try_start_65 .. :try_end_79} :catchall_125

    monitor-exit p0

    return-object p1

    .line 237
    :cond_7b
    :try_start_7b
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 238
    const-string v6, "UTF-8"

    invoke-virtual {p1, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    array-length v6, v6

    iput v6, p0, Lcom/eblannft/core/SyncClient;->lastPayloadBytes:I

    .line 239
    iget-wide v9, p0, Lcom/eblannft/core/SyncClient;->myId:J

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 240
    const-string v6, "PUT"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/state"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v6, v2, p1}, Lcom/eblannft/core/SyncClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    .line 241
    aget-object v4, p1, v2

    invoke-static {v4}, Lcom/eblannft/core/SyncClient;->parseInt(Ljava/lang/String;)I

    move-result v4

    const/16 v6, 0xc8

    const/4 v9, 0x1

    if-lt v4, v6, :cond_f9

    const/16 v6, 0x12c

    if-ge v4, v6, :cond_f9

    .line 242
    aget-object v6, p1, v9

    if-eqz v6, :cond_f9

    const-string v10, "\"ok\""

    invoke-virtual {v6, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_f9

    aget-object v6, p1, v9

    const-string v10, "true"

    .line 243
    invoke-virtual {v6, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_f9

    .line 244
    iget-wide v9, p0, Lcom/eblannft/core/SyncClient;->pushOk:J

    add-long/2addr v9, v11

    iput-wide v9, p0, Lcom/eblannft/core/SyncClient;->pushOk:J

    iput-wide v7, p0, Lcom/eblannft/core/SyncClient;->lastPushedVersion:J

    iget p1, p0, Lcom/eblannft/core/SyncClient;->lastPayloadBytes:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;

    goto :goto_121

    .line 245
    :cond_f9
    iget-wide v6, p0, Lcom/eblannft/core/SyncClient;->pushFail:J

    add-long/2addr v6, v11

    iput-wide v6, p0, Lcom/eblannft/core/SyncClient;->pushFail:J

    aget-object v1, p1, v2

    aget-object p1, p1, v9

    const/16 v2, 0x78

    invoke-static {p1, v2}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " body="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;

    .line 246
    :goto_121
    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;
    :try_end_123
    .catchall {:try_start_7b .. :try_end_123} :catchall_125

    monitor-exit p0

    return-object p1

    :catchall_125
    move-exception p1

    .line 248
    :try_start_126
    iget-wide v0, p0, Lcom/eblannft/core/SyncClient;->pushFail:J

    add-long/2addr v0, v11

    iput-wide v0, p0, Lcom/eblannft/core/SyncClient;->pushFail:J

    .line 249
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    .line 250
    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    const/16 v0, 0xa0

    invoke-static {p1, v0}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;

    .line 251
    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->lastPushResult:Ljava/lang/String;
    :try_end_157
    .catchall {:try_start_126 .. :try_end_157} :catchall_159

    monitor-exit p0

    return-object p1

    :catchall_159
    move-exception p1

    :try_start_15a
    monitor-exit p0
    :try_end_15b
    .catchall {:try_start_15a .. :try_end_15b} :catchall_159

    throw p1
.end method

.method pushTransfer(JLjava/lang/String;)Z
    .registers 13

    const-string v0, "push FAIL code="

    const-string v1, "push OK -> "

    const-string v2, ""

    .line 413
    iget-boolean v3, p0, Lcom/eblannft/core/SyncClient;->enabled:Z

    const/4 v4, 0x0

    if-nez v3, :cond_10

    const-string p1, "push disabled"

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    return v4

    :cond_10
    const-wide/16 v5, 0x1

    .line 415
    :try_start_12
    const-string v3, "PUT"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v3, v2, p3}, Lcom/eblannft/core/SyncClient;->http(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 416
    aget-object v2, p3, v4

    invoke-static {v2}, Lcom/eblannft/core/SyncClient;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v3, 0xc8

    const/4 v7, 0x1

    if-lt v2, v3, :cond_42

    const/16 v3, 0x12c

    if-ge v2, v3, :cond_42

    .line 417
    aget-object v2, p3, v7

    if-eqz v2, :cond_42

    const-string v3, "\"ok\""

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_42

    const/4 v2, 0x1

    goto :goto_43

    :cond_42
    const/4 v2, 0x0

    :goto_43
    if-eqz v2, :cond_5a

    .line 418
    iget-wide v7, p0, Lcom/eblannft/core/SyncClient;->xferPushOk:J

    add-long/2addr v7, v5

    iput-wide v7, p0, Lcom/eblannft/core/SyncClient;->xferPushOk:J

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    return v2

    .line 419
    :cond_5a
    iget-wide p1, p0, Lcom/eblannft/core/SyncClient;->xferPushFail:J

    add-long/2addr p1, v5

    iput-wide p1, p0, Lcom/eblannft/core/SyncClient;->xferPushFail:J

    aget-object p1, p3, v4

    aget-object p2, p3, v7

    const/16 p3, 0xa0

    invoke-static {p2, p3}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;
    :try_end_82
    .catchall {:try_start_12 .. :try_end_82} :catchall_83

    return v2

    :catchall_83
    move-exception p1

    .line 421
    iget-wide p2, p0, Lcom/eblannft/core/SyncClient;->xferPushFail:J

    add-long/2addr p2, v5

    iput-wide p2, p0, Lcom/eblannft/core/SyncClient;->xferPushFail:J

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "xferpush: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/eblannft/core/SyncClient;->lastError:Ljava/lang/String;

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x78

    invoke-static {p1, p2}, Lcom/eblannft/core/SyncClient;->trunc(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "push EXC "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    return v4
.end method

.method pushTransferAsync(JLjava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 443
    iget-boolean v0, p0, Lcom/eblannft/core/SyncClient;->enabled:Z

    if-nez v0, :cond_7

    const-string p1, "disabled"

    return-object p1

    .line 444
    :cond_7
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/eblannft/core/SyncClient$5;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/eblannft/core/SyncClient$5;-><init>(Lcom/eblannft/core/SyncClient;JLjava/lang/String;)V

    const-string p3, "eblannft-xfer-push"

    invoke-direct {v0, v1, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p3, 0x1

    .line 455
    invoke-virtual {v0, p3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 456
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 457
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "transfer push scheduled -> "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method requestRemoteState(J)V
    .registers 9

    .line 315
    iget-boolean v0, p0, Lcom/eblannft/core/SyncClient;->enabled:Z

    if-eqz v0, :cond_68

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_68

    iget-wide v2, p0, Lcom/eblannft/core/SyncClient;->myId:J

    cmp-long v4, p1, v2

    if-nez v4, :cond_11

    goto :goto_68

    .line 316
    :cond_11
    iget-object v2, p0, Lcom/eblannft/core/SyncClient;->watched:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    iget-object v2, p0, Lcom/eblannft/core/SyncClient;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 318
    :try_start_25
    iget-object v3, p0, Lcom/eblannft/core/SyncClient;->pullQueue:Ljava/util/LinkedHashSet;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    monitor-exit v2

    return-void

    .line 319
    :cond_33
    iget-object v3, p0, Lcom/eblannft/core/SyncClient;->cacheTs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4f

    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->cacheTs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 320
    :cond_4f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    const-wide/16 v0, 0x1770

    cmp-long v5, v3, v0

    if-lez v5, :cond_63

    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->pullQueue:Ljava/util/LinkedHashSet;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 321
    :cond_63
    monitor-exit v2

    return-void

    :catchall_65
    move-exception p1

    monitor-exit v2
    :try_end_67
    .catchall {:try_start_25 .. :try_end_67} :catchall_65

    throw p1

    :cond_68
    :goto_68
    return-void
.end method

.method setEnabled(Z)V
    .registers 2

    .line 113
    iput-boolean p1, p0, Lcom/eblannft/core/SyncClient;->enabled:Z

    return-void
.end method

.method start()V
    .registers 5

    # CLEAN BUILD: background sync threads removed — never started.

    return-void
.end method

.method stop()V
    .registers 3

    const/4 v0, 0x0

    .line 158
    iput-boolean v0, p0, Lcom/eblannft/core/SyncClient;->running:Z

    .line 159
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->pushThread:Ljava/lang/Thread;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    iput-object v1, p0, Lcom/eblannft/core/SyncClient;->pushThread:Ljava/lang/Thread;

    .line 160
    :cond_d
    iget-object v0, p0, Lcom/eblannft/core/SyncClient;->pullThread:Ljava/lang/Thread;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    iput-object v1, p0, Lcom/eblannft/core/SyncClient;->pullThread:Ljava/lang/Thread;

    :cond_16
    return-void
.end method

.method declared-synchronized switchAccount(JLcom/eblannft/core/Store;)V
    .registers 4

    monitor-enter p0

    .line 132
    :try_start_1
    iput-wide p1, p0, Lcom/eblannft/core/SyncClient;->myId:J

    if-eqz p3, :cond_7

    .line 133
    iput-object p3, p0, Lcom/eblannft/core/SyncClient;->store:Lcom/eblannft/core/Store;

    :cond_7
    const-wide/16 p1, -0x1

    .line 134
    iput-wide p1, p0, Lcom/eblannft/core/SyncClient;->lastPushedVersion:J

    const-wide/16 p1, 0x0

    .line 135
    iput-wide p1, p0, Lcom/eblannft/core/SyncClient;->lastTransferFetchMs:J

    .line 136
    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->lock:Ljava/lang/Object;

    monitor-enter p1
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_31

    :try_start_12
    iget-object p2, p0, Lcom/eblannft/core/SyncClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    iget-object p2, p0, Lcom/eblannft/core/SyncClient;->cacheTs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    iget-object p2, p0, Lcom/eblannft/core/SyncClient;->cacheFingerprint:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    iget-object p2, p0, Lcom/eblannft/core/SyncClient;->pullQueue:Ljava/util/LinkedHashSet;

    invoke-virtual {p2}, Ljava/util/LinkedHashSet;->clear()V

    monitor-exit p1
    :try_end_27
    .catchall {:try_start_12 .. :try_end_27} :catchall_2e

    .line 137
    :try_start_27
    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->watched:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V
    :try_end_2c
    .catchall {:try_start_27 .. :try_end_2c} :catchall_31

    .line 138
    monitor-exit p0

    return-void

    :catchall_2e
    move-exception p2

    .line 136
    :try_start_2f
    monitor-exit p1
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    :try_start_30
    throw p2

    :catchall_31
    move-exception p1

    monitor-exit p0
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_31

    throw p1
.end method

.method updateEndpoint(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    if-eqz p1, :cond_e

    .line 123
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {p1}, Lcom/eblannft/core/SyncClient;->trimUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/SyncClient;->serverUrl:Ljava/lang/String;

    :cond_e
    if-eqz p2, :cond_12

    .line 124
    iput-object p2, p0, Lcom/eblannft/core/SyncClient;->pluginKey:Ljava/lang/String;

    .line 125
    :cond_12
    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->lock:Ljava/lang/Object;

    monitor-enter p1

    :try_start_15
    iget-object p2, p0, Lcom/eblannft/core/SyncClient;->cache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    iget-object p2, p0, Lcom/eblannft/core/SyncClient;->cacheTs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    iget-object p2, p0, Lcom/eblannft/core/SyncClient;->cacheFingerprint:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    iget-object p2, p0, Lcom/eblannft/core/SyncClient;->pullQueue:Ljava/util/LinkedHashSet;

    invoke-virtual {p2}, Ljava/util/LinkedHashSet;->clear()V

    monitor-exit p1
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_30

    .line 126
    iget-object p1, p0, Lcom/eblannft/core/SyncClient;->watched:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void

    :catchall_30
    move-exception p2

    .line 125
    :try_start_31
    monitor-exit p1
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw p2
.end method
