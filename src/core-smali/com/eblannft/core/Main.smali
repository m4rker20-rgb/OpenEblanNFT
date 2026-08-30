.class public Lcom/eblannft/core/Main;
.super Ljava/lang/Object;
.source "Main.java"


# static fields
.field private static final ATTR_CACHE:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private static final FULL_APPLY_THROTTLE_MS:J = 0x4b0L

.field private static final HOT_APPLY_THROTTLE_MS:J = 0x5dcL

.field private static final UC_CLS:Ljava/lang/String; = "org.telegram.messenger.UserConfig"

.field public static final VERSION_CODE:I = 0x3f

.field private static volatile crashHandlerInstalled:Z = false

.field private static instance:Lcom/eblannft/core/Main; = null

.field private static volatile lastCrashReport:Ljava/lang/String; = ""


# instance fields
.field private badges:Lcom/eblannft/core/Badges;

.field private botVerifIconUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

.field private volatile currentSlot:I

.field private dataDir:Ljava/lang/String;

.field private final fullSeen:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private getChatFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

.field private getChatUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

.field private getUserFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

.field private getUserUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

.field private giftHook:Lcom/eblannft/core/GiftHook;

.field private giftReveal:Lcom/eblannft/core/GiftReveal;

.field private giftStatus:Ljava/lang/String;

.field volatile guMaxMs:J

.field volatile guSlow:J

.field volatile guTotalMs:J

.field volatile gufMaxMs:J

.field volatile gufSlow:J

.field volatile gufTotalMs:J

.field private hookStatus:Ljava/lang/String;

.field private final hotSeen:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private identity:Lcom/eblannft/core/Identity;

.field private volatile lastAccountCheckMs:J

.field private lastProfileRefreshMs:J

.field private notifier:Lcom/eblannft/core/Notifier;

.field private profileResumeUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

.field private volatile realId:J

.field private remote:Lcom/eblannft/core/RemoteIdentity;

.field private store:Lcom/eblannft/core/Store;

.field private final storeBySlot:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/eblannft/core/Store;",
            ">;"
        }
    .end annotation
.end field

.field private sync:Lcom/eblannft/core/SyncClient;


# direct methods
.method static bridge synthetic -$$Nest$fgetrealId(Lcom/eblannft/core/Main;)J
    .registers 3

    iget-wide v0, p0, Lcom/eblannft/core/Main;->realId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mensureAccount(Lcom/eblannft/core/Main;)V
    .registers 1

    invoke-direct {p0}, Lcom/eblannft/core/Main;->ensureAccount()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfullThrottled(Lcom/eblannft/core/Main;J)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/Main;->fullThrottled(J)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhotThrottled(Lcom/eblannft/core/Main;J)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/Main;->hotThrottled(J)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmaybeBumpChannelGifts(Lcom/eblannft/core/Main;Lcom/eblannft/core/SyncClient;Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/Main;->maybeBumpChannelGifts(Lcom/eblannft/core/SyncClient;Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monProfileResume(Lcom/eblannft/core/Main;Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/Main;->onProfileResume(Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrecordGuTiming(Lcom/eblannft/core/Main;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/Main;->recordGuTiming(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrecordGufTiming(Lcom/eblannft/core/Main;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/Main;->recordGufTiming(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smwriteTextFile(Ljava/io/File;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/eblannft/core/Main;->writeTextFile(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 890
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/eblannft/core/Main;->ATTR_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 31
    iput-wide v0, p0, Lcom/eblannft/core/Main;->lastProfileRefreshMs:J

    .line 38
    const-string v2, "(no hook)"

    iput-object v2, p0, Lcom/eblannft/core/Main;->hookStatus:Ljava/lang/String;

    .line 39
    const-string v2, "(no gift hook)"

    iput-object v2, p0, Lcom/eblannft/core/Main;->giftStatus:Ljava/lang/String;

    .line 43
    const-string v2, ""

    iput-object v2, p0, Lcom/eblannft/core/Main;->dataDir:Ljava/lang/String;

    const/4 v2, -0x1

    .line 44
    iput v2, p0, Lcom/eblannft/core/Main;->currentSlot:I

    .line 45
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/eblannft/core/Main;->storeBySlot:Ljava/util/HashMap;

    .line 218
    iput-wide v0, p0, Lcom/eblannft/core/Main;->lastAccountCheckMs:J

    .line 509
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/eblannft/core/Main;->hotSeen:Ljava/util/concurrent/ConcurrentHashMap;

    .line 529
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lcom/eblannft/core/Main;->fullSeen:Ljava/util/concurrent/ConcurrentHashMap;

    .line 536
    iput-wide v0, p0, Lcom/eblannft/core/Main;->guSlow:J

    iput-wide v0, p0, Lcom/eblannft/core/Main;->guMaxMs:J

    iput-wide v0, p0, Lcom/eblannft/core/Main;->guTotalMs:J

    .line 537
    iput-wide v0, p0, Lcom/eblannft/core/Main;->gufSlow:J

    iput-wide v0, p0, Lcom/eblannft/core/Main;->gufMaxMs:J

    iput-wide v0, p0, Lcom/eblannft/core/Main;->gufTotalMs:J

    return-void
.end method

.method public static addGift(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "addGift | "

    .line 760
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 761
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 762
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_10

    const-string p0, "(not initialized)"

    return-object p0

    .line 763
    :cond_10
    invoke-virtual {v2, p0}, Lcom/eblannft/core/Store;->addGiftEntry(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 764
    invoke-direct {v1}, Lcom/eblannft/core/Main;->reloadGifts()V

    .line 765
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_24
    .catchall {:try_start_2 .. :try_end_24} :catchall_25

    return-object p0

    :catchall_25
    move-exception p0

    .line 766
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ADDGIFT FATAL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static addGifts(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "addGifts | "

    .line 773
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 774
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 775
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_10

    const-string p0, "(not initialized)"

    return-object p0

    .line 776
    :cond_10
    invoke-virtual {v2, p0}, Lcom/eblannft/core/Store;->addGiftEntries(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 777
    invoke-direct {v1}, Lcom/eblannft/core/Main;->reloadGifts()V

    .line 778
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_24
    .catchall {:try_start_2 .. :try_end_24} :catchall_25

    return-object p0

    :catchall_25
    move-exception p0

    .line 779
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ADDGIFTS FATAL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private clientUserIdForSlot(I)J
    .registers 8

    .line 262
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

    .line 263
    const-string v0, "getClientUserId"

    new-array v1, v5, [Ljava/lang/Class;

    new-array v2, v5, [Ljava/lang/Object;

    invoke-static {p1, v0, v1, v2}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 264
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_2d

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2d

    return-wide v0

    .line 266
    :catchall_2d
    :cond_2d
    iget-wide v0, p0, Lcom/eblannft/core/Main;->realId:J

    return-wide v0
.end method

.method private configureIdentityFromStore()V
    .registers 15

    .line 207
    iget-object v0, p0, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    iget-object v1, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    .line 208
    invoke-virtual {v1}, Lcom/eblannft/core/Store;->isWearActive()Z

    move-result v1

    iget-object v2, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v2}, Lcom/eblannft/core/Store;->getWearCollectibleId()J

    move-result-wide v2

    iget-object v4, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v4}, Lcom/eblannft/core/Store;->getWearStatusData()Lorg/json/JSONObject;

    move-result-object v4

    iget-object v5, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    .line 209
    invoke-virtual {v5}, Lcom/eblannft/core/Store;->isNftUsernameEnabledRaw()Z

    move-result v5

    iget-object v6, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v6}, Lcom/eblannft/core/Store;->getNftUsernames()[Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    .line 210
    invoke-virtual {v7}, Lcom/eblannft/core/Store;->isNftNumberEnabledRaw()Z

    move-result v7

    iget-object v8, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v8}, Lcom/eblannft/core/Store;->getNftNumbers()[Ljava/lang/String;

    move-result-object v8

    iget-object v9, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    .line 211
    invoke-virtual {v9}, Lcom/eblannft/core/Store;->isLocalRatingActive()Z

    move-result v9

    iget-object v10, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v10}, Lcom/eblannft/core/Store;->getLocalRatingValue()I

    move-result v10

    iget-object v11, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    .line 212
    invoke-virtual {v11}, Lcom/eblannft/core/Store;->getLocalRatingLevel()I

    move-result v11

    iget-object v12, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v12}, Lcom/eblannft/core/Store;->getLocalRatingNextGoal()I

    move-result v12

    const/4 v13, 0x0

    .line 207
    invoke-virtual/range {v0 .. v13}, Lcom/eblannft/core/Identity;->configure(ZJLorg/json/JSONObject;Z[Ljava/lang/String;Z[Ljava/lang/String;ZIIII)V

    return-void
.end method

.method public static craftGifts(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "craftGifts | "

    .line 824
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 825
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 826
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_10

    const-string p0, "(not initialized)"

    return-object p0

    .line 827
    :cond_10
    invoke-virtual {v2, p0, p1}, Lcom/eblannft/core/Store;->craftGifts(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 828
    invoke-direct {v1}, Lcom/eblannft/core/Main;->reloadGifts()V

    .line 829
    iget-object p1, v1, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Lcom/eblannft/core/SyncClient;->pushAuthoritativeStateAsync()V

    .line 830
    :cond_1e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_2c

    return-object p0

    :catchall_2c
    move-exception p0

    .line 831
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "CRAFTGIFTS FATAL: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private ensureAccount()V
    .registers 8

    .line 226
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 227
    iget-wide v2, p0, Lcom/eblannft/core/Main;->lastAccountCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v6, v2, v4

    if-gez v6, :cond_f

    goto :goto_22

    .line 228
    :cond_f
    iput-wide v0, p0, Lcom/eblannft/core/Main;->lastAccountCheckMs:J

    .line 229
    const-string v0, "org.telegram.messenger.UserConfig"

    const-string v1, "selectedAccount"

    iget v2, p0, Lcom/eblannft/core/Main;->currentSlot:I

    invoke-static {v0, v1, v2}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 230
    iget v1, p0, Lcom/eblannft/core/Main;->currentSlot:I

    if-eq v0, v1, :cond_22

    invoke-direct {p0, v0}, Lcom/eblannft/core/Main;->switchToSlot(I)V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_22

    :catchall_22
    :cond_22
    :goto_22
    return-void
.end method

.method static ensureAccountNow()V
    .registers 1

    .line 272
    :try_start_0
    sget-object v0, Lcom/eblannft/core/Main;->instance:Lcom/eblannft/core/Main;

    if-eqz v0, :cond_7

    invoke-direct {v0}, Lcom/eblannft/core/Main;->ensureAccount()V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7

    :catchall_7
    :cond_7
    return-void
.end method

.method public static exportProfile()Ljava/lang/String;
    .registers 3

    .line 862
    :try_start_0
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v0

    .line 863
    invoke-direct {v0}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 864
    iget-object v0, v0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v0, :cond_e

    const-string v0, "(not initialized)"

    return-object v0

    .line 865
    :cond_e
    invoke-virtual {v0}, Lcom/eblannft/core/Store;->exportProfileSectionsJson()Ljava/lang/String;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return-object v0

    :catchall_13
    move-exception v0

    .line 866
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "EXPORT FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static fillAttrNames(Ljava/lang/Object;Lorg/json/JSONObject;)V
    .registers 13

    .line 941
    const-string v0, "edge_color"

    const-string v1, "center_color"

    const-string v2, "backdrop"

    const-string v3, "model"

    :try_start_8
    const-string v4, "attributes"

    invoke-static {p0, v4}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 942
    instance-of v4, p0, Ljava/util/List;

    if-nez v4, :cond_14

    goto/16 :goto_83

    .line 943
    :cond_14
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1a
    :goto_1a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_83

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_27

    goto :goto_1a

    .line 945
    :cond_27
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 946
    const-string v6, "name"

    invoke-static {v4, v6}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_3e

    .line 947
    const-string v6, ""

    goto :goto_42

    :cond_3e
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    .line 948
    :goto_42
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_49

    goto :goto_1a

    .line 949
    :cond_49
    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_53

    invoke-virtual {p1, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1a

    .line 950
    :cond_53
    const-string v7, "pattern"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_61

    const-string v4, "symbol"

    invoke-virtual {p1, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1a

    .line 951
    :cond_61
    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1a

    .line 952
    invoke-virtual {p1, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 954
    invoke-static {v4, v1}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v5

    .line 955
    invoke-static {v4, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v4, v5, v9

    if-eqz v4, :cond_7b

    .line 956
    invoke-virtual {p1, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_7b
    cmp-long v4, v7, v9

    if-eqz v4, :cond_1a

    .line 957
    invoke-virtual {p1, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_82
    .catchall {:try_start_8 .. :try_end_82} :catchall_83

    goto :goto_1a

    :catchall_83
    :cond_83
    :goto_83
    return-void
.end method

.method private static findSingleNumericArg(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 558
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_31

    aget-object v3, p0, v2

    .line 559
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_16

    goto :goto_2d

    .line 560
    :cond_16
    invoke-static {v3}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_1e

    goto :goto_2d

    .line 561
    :cond_1e
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    aget-object v4, v4, v1

    .line 562
    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v4, v5, :cond_30

    const-class v5, Ljava/lang/Long;

    if-ne v4, v5, :cond_2d

    goto :goto_30

    :cond_2d
    :goto_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_30
    :goto_30
    return-object v3

    :cond_31
    const/4 p0, 0x0

    return-object p0
.end method

.method private static firstLine(Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    .line 178
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    const/16 v1, 0xa

    .line 179
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_13

    .line 180
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    goto :goto_14

    :cond_13
    move-object v4, p0

    :goto_14
    if-lez v2, :cond_31

    .line 182
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v2, v2, 0x1

    if-le v5, v2, :cond_31

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 183
    :cond_31
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x20

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 184
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_52

    invoke-virtual {p0, v3, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_52
    return-object p0
.end method

.method private fullThrottled(J)Z
    .registers 10

    .line 549
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 550
    iget-object v2, p0, Lcom/eblannft/core/Main;->fullSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-eqz v2, :cond_20

    .line 551
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x4b0

    cmp-long v6, v2, v4

    if-gez v6, :cond_20

    const/4 p1, 0x1

    return p1

    .line 552
    :cond_20
    iget-object v2, p0, Lcom/eblannft/core/Main;->fullSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2

    const/16 v3, 0x200

    if-le v2, v3, :cond_2f

    iget-object v2, p0, Lcom/eblannft/core/Main;->fullSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 553
    :cond_2f
    iget-object v2, p0, Lcom/eblannft/core/Main;->fullSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    return p1
.end method

.method public static getGiftCount()I
    .registers 2

    const/4 v0, -0x1

    .line 1024
    :try_start_1
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    iget-object v1, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v1, :cond_a

    return v0

    :cond_a
    invoke-virtual {v1}, Lcom/eblannft/core/Store;->getGiftCount()I

    move-result v0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_e

    :catchall_e
    return v0
.end method

.method public static getGiftDisplayJson()Ljava/lang/String;
    .registers 27

    .line 897
    const-string v0, "b64"

    const-string v1, "resale_config"

    const-string v2, "ton_address"

    const-string v3, "custom_comment"

    const-string v4, "custom_date"

    const-string v5, "custom_from"

    const-string v6, "inject"

    const-string v7, "num"

    const-string v8, "key"

    const-string v9, "base_gift_id"

    const-string v10, "saved_id"

    const-string v11, "unique_id"

    const-string v12, "title"

    const-string v13, "[]"

    const-string v14, "slug"

    const-string v15, ""

    move-object/from16 v16, v13

    :try_start_22
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v13

    move-object/from16 v17, v0

    .line 898
    iget-object v0, v13, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v0, :cond_2d

    return-object v16

    .line 899
    :cond_2d
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 900
    iget-object v13, v13, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v13}, Lcom/eblannft/core/Store;->getAllGiftEntries()[Lorg/json/JSONObject;

    move-result-object v13

    move-object/from16 v18, v0

    array-length v0, v13

    move-object/from16 v19, v13

    const/4 v13, 0x0

    :goto_3e
    if-ge v13, v0, :cond_159

    move/from16 v20, v0

    aget-object v0, v19, v13

    move/from16 v21, v13

    .line 901
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v22, v1

    .line 902
    const-string v1, "Gift"

    invoke-virtual {v0, v14, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v12, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v12, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 903
    invoke-virtual {v0, v14, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v14, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v23, v2

    const-wide/16 v1, 0x0

    move-object/from16 v24, v3

    move-object/from16 v25, v4

    .line 904
    invoke-virtual {v0, v11, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-virtual {v13, v11, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 905
    invoke-virtual {v0, v10, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-virtual {v13, v10, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 906
    invoke-virtual {v0, v9, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-virtual {v13, v9, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 907
    invoke-virtual {v0, v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 908
    invoke-virtual {v0, v7, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-virtual {v13, v7, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const/4 v1, 0x0

    .line 909
    invoke-virtual {v0, v6, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v13, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 910
    const-string v2, "kind"

    const-string v3, "gift_kind"

    invoke-virtual {v0, v3, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 912
    invoke-virtual {v0, v5, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v2, v25

    .line 913
    invoke-virtual {v0, v2, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v3, v24

    .line 914
    invoke-virtual {v0, v3, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v4, v23

    .line 915
    invoke-virtual {v0, v4, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v25, v2

    move-object/from16 v1, v22

    .line 916
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_ce

    .line 917
    invoke-virtual {v13, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_ce
    move-object/from16 v2, v17

    .line 918
    invoke-virtual {v0, v2, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 919
    invoke-virtual {v13, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v0, :cond_13a

    .line 920
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v17

    if-nez v17, :cond_13a

    move-object/from16 v22, v1

    .line 921
    sget-object v1, Lcom/eblannft/core/Main;->ATTR_CACHE:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Lorg/json/JSONObject;

    if-nez v17, :cond_11a

    move-object/from16 v23, v2

    .line 923
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v24, v3

    .line 924
    invoke-static {v0}, Lcom/eblannft/core/GiftCodec;->deserialize(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_fe

    const/4 v3, 0x0

    move-object/from16 v26, v4

    goto :goto_106

    :cond_fe
    move-object/from16 v26, v4

    .line 925
    const-string v4, "gift"

    invoke-static {v3, v4}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    :goto_106
    if-eqz v3, :cond_10b

    .line 926
    invoke-static {v3, v2}, Lcom/eblannft/core/Main;->fillAttrNames(Ljava/lang/Object;Lorg/json/JSONObject;)V

    .line 927
    :cond_10b
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v3

    const/16 v4, 0x200

    if-le v3, v4, :cond_116

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 928
    :cond_116
    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_122

    :cond_11a
    move-object/from16 v23, v2

    move-object/from16 v24, v3

    move-object/from16 v26, v4

    move-object/from16 v2, v17

    .line 930
    :goto_122
    invoke-virtual {v2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 931
    :goto_126
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_142

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v13, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_126

    :cond_13a
    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move-object/from16 v24, v3

    move-object/from16 v26, v4

    :cond_142
    move-object/from16 v0, v18

    .line 933
    invoke-virtual {v0, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v13, v21, 0x1

    move-object/from16 v18, v0

    move/from16 v0, v20

    move-object/from16 v1, v22

    move-object/from16 v17, v23

    move-object/from16 v3, v24

    move-object/from16 v4, v25

    move-object/from16 v2, v26

    goto/16 :goto_3e

    :cond_159
    move-object/from16 v0, v18

    .line 935
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_15f
    .catchall {:try_start_22 .. :try_end_15f} :catchall_160

    return-object v0

    :catchall_160
    return-object v16
.end method

.method public static getGiftLibraryJson()Ljava/lang/String;
    .registers 2

    .line 965
    const-string v0, "[]"

    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->ensureAccountNow()V

    .line 966
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    iget-object v1, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v1, :cond_e

    return-object v0

    .line 967
    :cond_e
    invoke-virtual {v1}, Lcom/eblannft/core/Store;->giftLibraryJson()Ljava/lang/String;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_2 .. :try_end_12} :catchall_12

    :catchall_12
    return-object v0
.end method

.method public static getInstance()Lcom/eblannft/core/Main;
    .registers 1

    .line 49
    sget-object v0, Lcom/eblannft/core/Main;->instance:Lcom/eblannft/core/Main;

    if-nez v0, :cond_b

    new-instance v0, Lcom/eblannft/core/Main;

    invoke-direct {v0}, Lcom/eblannft/core/Main;-><init>()V

    sput-object v0, Lcom/eblannft/core/Main;->instance:Lcom/eblannft/core/Main;

    .line 50
    :cond_b
    sget-object v0, Lcom/eblannft/core/Main;->instance:Lcom/eblannft/core/Main;

    return-object v0
.end method

.method public static getLastCrash()Ljava/lang/String;
    .registers 1

    .line 174
    sget-object v0, Lcom/eblannft/core/Main;->lastCrashReport:Ljava/lang/String;

    if-eqz v0, :cond_10

    sget-object v0, Lcom/eblannft/core/Main;->lastCrashReport:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_10

    :cond_d
    sget-object v0, Lcom/eblannft/core/Main;->lastCrashReport:Ljava/lang/String;

    return-object v0

    :cond_10
    :goto_10
    const-string v0, "(none)"

    return-object v0
.end method

.method public static getSettingsJson()Ljava/lang/String;
    .registers 3

    .line 1017
    :try_start_0
    invoke-static {}, Lcom/eblannft/core/Main;->ensureAccountNow()V

    .line 1018
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v0

    iget-object v0, v0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v0, :cond_e

    .line 1019
    const-string v0, "{}"

    return-object v0

    :cond_e
    invoke-virtual {v0}, Lcom/eblannft/core/Store;->settingsJson()Ljava/lang/String;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return-object v0

    :catchall_13
    move-exception v0

    .line 1020
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"error\":\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getStateSummary()Ljava/lang/String;
    .registers 3

    .line 571
    :try_start_0
    invoke-static {}, Lcom/eblannft/core/Main;->ensureAccountNow()V

    .line 572
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v0

    iget-object v0, v0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v0, :cond_e

    .line 573
    const-string v0, "(not initialized)"

    return-object v0

    :cond_e
    invoke-virtual {v0}, Lcom/eblannft/core/Store;->summary()Ljava/lang/String;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return-object v0

    :catchall_13
    move-exception v0

    .line 574
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SUMMARY FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static giftOrderDiag()Ljava/lang/String;
    .registers 3

    .line 598
    :try_start_0
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v0

    .line 599
    iget-object v0, v0, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    if-nez v0, :cond_b

    const-string v0, "(no gift hook)"

    return-object v0

    :cond_b
    iget-object v0, v0, Lcom/eblannft/core/GiftHook;->lastOrderDiag:Ljava/lang/String;
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    return-object v0

    :catchall_e
    move-exception v0

    .line 600
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ORDERDIAG FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private hotThrottled(J)Z
    .registers 10

    .line 515
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 516
    iget-object v2, p0, Lcom/eblannft/core/Main;->hotSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    if-eqz v2, :cond_20

    .line 517
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x5dc

    cmp-long v6, v2, v4

    if-gez v6, :cond_20

    const/4 p1, 0x1

    return p1

    .line 518
    :cond_20
    iget-object v2, p0, Lcom/eblannft/core/Main;->hotSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v2

    const/16 v3, 0x200

    if-le v2, v3, :cond_2f

    iget-object v2, p0, Lcom/eblannft/core/Main;->hotSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 519
    :cond_2f
    iget-object v2, p0, Lcom/eblannft/core/Main;->hotSeen:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    return p1
.end method

.method public static importProfile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "importProfile | "

    .line 873
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 874
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-eqz v2, :cond_3d

    iget-object v3, v1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    if-nez v3, :cond_f

    goto :goto_3d

    .line 875
    :cond_f
    invoke-virtual {v2, p0, p1}, Lcom/eblannft/core/Store;->importProfileSections(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 876
    invoke-direct {v1}, Lcom/eblannft/core/Main;->configureIdentityFromStore()V

    .line 877
    iget-object p1, v1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    if-eqz p1, :cond_28

    .line 878
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v2}, Lcom/eblannft/core/Store;->getInjectableEntries()[Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/eblannft/core/GiftHook;->configure([Lorg/json/JSONObject;)V

    .line 879
    iget-object p1, v1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    invoke-virtual {p1}, Lcom/eblannft/core/GiftHook;->reloadSelfGifts()V

    .line 881
    :cond_28
    iget-object p1, v1, Lcom/eblannft/core/Main;->notifier:Lcom/eblannft/core/Notifier;

    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Lcom/eblannft/core/Notifier;->refresh()V

    .line 882
    :cond_2f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 874
    :cond_3d
    :goto_3d
    const-string p0, "(not initialized)"
    :try_end_3f
    .catchall {:try_start_2 .. :try_end_3f} :catchall_40

    return-object p0

    :catchall_40
    move-exception p0

    .line 883
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "IMPORT FATAL: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    const-string v0, "init v63 | "

    const-string v1, " | \u26a0 LASTCRASH["

    .line 61
    :try_start_4
    invoke-static {p0}, Lcom/eblannft/core/Main;->installCrashHandler(Ljava/lang/String;)V

    .line 62
    invoke-static {p1}, Lcom/eblannft/core/Main;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 63
    invoke-static {p2}, Lcom/eblannft/core/Main;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 64
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object p1

    .line 65
    iput-wide v5, p1, Lcom/eblannft/core/Main;->realId:J

    .line 66
    iput-object p0, p1, Lcom/eblannft/core/Main;->dataDir:Ljava/lang/String;

    const-wide v7, 0x2540be400L

    sub-long v7, v2, v7

    long-to-int p2, v7

    .line 67
    iput p2, p1, Lcom/eblannft/core/Main;->currentSlot:I

    .line 68
    new-instance p2, Lcom/eblannft/core/Store;

    invoke-direct {p2, p0, v2, v3}, Lcom/eblannft/core/Store;-><init>(Ljava/lang/String;J)V

    iput-object p2, p1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    .line 69
    invoke-virtual {p2}, Lcom/eblannft/core/Store;->load()Ljava/lang/String;

    move-result-object p0

    .line 70
    iget-object p2, p1, Lcom/eblannft/core/Main;->storeBySlot:Ljava/util/HashMap;

    iget v2, p1, Lcom/eblannft/core/Main;->currentSlot:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {p2, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    new-instance p2, Lcom/eblannft/core/Identity;

    invoke-direct {p2, v5, v6}, Lcom/eblannft/core/Identity;-><init>(J)V

    iput-object p2, p1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    .line 73
    invoke-direct {p1}, Lcom/eblannft/core/Main;->configureIdentityFromStore()V

    .line 76

    # CLEAN BUILD: server sync removed — Main.sync stays null, all consumers
    # null-check it. No SyncClient instance is ever created or started.

    const/4 v4, 0x0

    iput-object v4, p1, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    .line 77
    new-instance p2, Lcom/eblannft/core/RemoteIdentity;

    iget-object v2, p1, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    invoke-direct {p2, v5, v6, v2}, Lcom/eblannft/core/RemoteIdentity;-><init>(JLcom/eblannft/core/SyncClient;)V

    iput-object p2, p1, Lcom/eblannft/core/Main;->remote:Lcom/eblannft/core/RemoteIdentity;

    .line 80
    new-instance p2, Lcom/eblannft/core/Badges;

    invoke-direct {p2}, Lcom/eblannft/core/Badges;-><init>()V

    iput-object p2, p1, Lcom/eblannft/core/Main;->badges:Lcom/eblannft/core/Badges;

    .line 81

    # CLEAN BUILD: badges binding + sync start removed (no SyncClient instance).

    .line 84
    new-instance p2, Lcom/eblannft/core/Notifier;

    iget-object v2, p1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    invoke-direct {p2, v5, v6, v2}, Lcom/eblannft/core/Notifier;-><init>(JLcom/eblannft/core/Identity;)V

    iput-object p2, p1, Lcom/eblannft/core/Main;->notifier:Lcom/eblannft/core/Notifier;

    .line 85
    iget-object v2, p1, Lcom/eblannft/core/Main;->badges:Lcom/eblannft/core/Badges;

    invoke-virtual {v2, p2}, Lcom/eblannft/core/Badges;->bindNotifier(Lcom/eblannft/core/Notifier;)V

    .line 86
    invoke-direct {p1}, Lcom/eblannft/core/Main;->installHooks()V

    .line 88
    new-instance p2, Lcom/eblannft/core/GiftHook;

    invoke-direct {p2, v5, v6}, Lcom/eblannft/core/GiftHook;-><init>(J)V

    iput-object p2, p1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    .line 89
    iget-object v2, p1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v2}, Lcom/eblannft/core/Store;->getInjectableEntries()[Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/eblannft/core/GiftHook;->configure([Lorg/json/JSONObject;)V

    .line 90
    iget-object p2, p1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    iget-object v2, p1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    iget-object v3, p1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    iget-object v4, p1, Lcom/eblannft/core/Main;->notifier:Lcom/eblannft/core/Notifier;

    invoke-virtual {p2, v2, v3, v4}, Lcom/eblannft/core/GiftHook;->bindWear(Lcom/eblannft/core/Identity;Lcom/eblannft/core/Store;Lcom/eblannft/core/Notifier;)V

    .line 91
    iget-object p2, p1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    iget-object v2, p1, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    invoke-virtual {p2, v2}, Lcom/eblannft/core/GiftHook;->bindSync(Lcom/eblannft/core/SyncClient;)V

    .line 92
    iget-object p2, p1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    invoke-virtual {p2}, Lcom/eblannft/core/GiftHook;->install()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/eblannft/core/Main;->giftStatus:Ljava/lang/String;

    .line 95
    new-instance p2, Lcom/eblannft/core/GiftReveal;

    invoke-direct {p2}, Lcom/eblannft/core/GiftReveal;-><init>()V

    iput-object p2, p1, Lcom/eblannft/core/Main;->giftReveal:Lcom/eblannft/core/GiftReveal;

    .line 96
    iget-object v2, p1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    invoke-virtual {v2, p2}, Lcom/eblannft/core/GiftHook;->bindReveal(Lcom/eblannft/core/GiftReveal;)V

    .line 98

    # CLEAN BUILD: transfer/record sink bindings removed — no SyncClient instance.

    :cond_c9
    invoke-direct {p1}, Lcom/eblannft/core/Main;->installProfileHook()V

    .line 115
    iget-object p2, p1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    .line 116
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/eblannft/core/Main$3;

    invoke-direct {v3, p2}, Lcom/eblannft/core/Main$3;-><init>(Lcom/eblannft/core/GiftHook;)V

    const-string p2, "eblannft-warm"

    invoke-direct {v2, v3, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p2, 0x1

    .line 117
    invoke-virtual {v2, p2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 118
    invoke-virtual {v2, p2}, Ljava/lang/Thread;->setPriority(I)V

    .line 119
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 121
    iget-object p2, p1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    .line 122
    invoke-virtual {p2}, Lcom/eblannft/core/Identity;->describe()Ljava/lang/String;

    move-result-object p2

    iget-object v2, p1, Lcom/eblannft/core/Main;->hookStatus:Ljava/lang/String;

    iget-object v3, p1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    .line 124
    invoke-virtual {v3}, Lcom/eblannft/core/GiftHook;->describe()Ljava/lang/String;

    move-result-object v3

    iget-object p1, p1, Lcom/eblannft/core/Main;->giftStatus:Ljava/lang/String;

    .line 126
    sget-object v4, Lcom/eblannft/core/Main;->lastCrashReport:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_ff

    const-string v1, ""

    goto :goto_11a

    .line 127
    :cond_ff
    sget-object v4, Lcom/eblannft/core/Main;->lastCrashReport:Ljava/lang/String;

    const/16 v5, 0x1f4

    invoke-static {v4, v5}, Lcom/eblannft/core/Main;->firstLine(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "]"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_11a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " | id["

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "] | hook["

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "] | gift["

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "] | sync[disabled clean-build]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_159
    .catchall {:try_start_4 .. :try_end_159} :catchall_15a

    return-object p0

    :catchall_15a
    move-exception v0

    move-object p0, v0

    .line 129
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "INIT FATAL: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static inspectFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 1028
    invoke-static {p0}, Lcom/eblannft/core/Store;->inspect(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static installCrashHandler(Ljava/lang/String;)V
    .registers 3

    .line 146
    sget-boolean v0, Lcom/eblannft/core/Main;->crashHandlerInstalled:Z

    if-eqz v0, :cond_5

    goto :goto_3a

    :cond_5
    const/4 v0, 0x1

    .line 147
    sput-boolean v0, Lcom/eblannft/core/Main;->crashHandlerInstalled:Z

    .line 148
    new-instance v0, Ljava/io/File;

    const-string v1, "eblannft_crash.log"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    :try_start_f
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2e

    .line 151
    invoke-static {v0}, Lcom/eblannft/core/Main;->readTextFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2b

    .line 152
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2b

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/eblannft/core/Main;->lastCrashReport:Ljava/lang/String;

    .line 153
    :cond_2b
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_2e
    .catchall {:try_start_f .. :try_end_2e} :catchall_2e

    .line 157
    :catchall_2e
    :cond_2e
    :try_start_2e
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p0

    .line 158
    new-instance v1, Lcom/eblannft/core/Main$4;

    invoke-direct {v1, v0, p0}, Lcom/eblannft/core/Main$4;-><init>(Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    :try_end_3a
    .catchall {:try_start_2e .. :try_end_3a} :catchall_3a

    :catchall_3a
    :goto_3a
    return-void
.end method

.method private installHooks()V
    .registers 12

    .line 297
    :try_start_0
    const-string v0, "org.telegram.messenger.MessagesController"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_d

    .line 298
    const-string v0, "no MessagesController"

    iput-object v0, p0, Lcom/eblannft/core/Main;->hookStatus:Ljava/lang/String;

    return-void

    .line 299
    :cond_d
    iget-object v3, p0, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    .line 300
    iget-object v4, p0, Lcom/eblannft/core/Main;->remote:Lcom/eblannft/core/RemoteIdentity;

    .line 301
    iget-object v7, p0, Lcom/eblannft/core/Main;->notifier:Lcom/eblannft/core/Notifier;

    .line 302
    iget-object v5, p0, Lcom/eblannft/core/Main;->badges:Lcom/eblannft/core/Badges;

    move-object v6, v4

    .line 303
    iget-object v4, p0, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    .line 305
    const-string v1, "getUser"

    invoke-static {v0, v1}, Lcom/eblannft/core/Main;->findSingleNumericArg(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 306
    const-string v1, "getUserFull"

    invoke-static {v0, v1}, Lcom/eblannft/core/Main;->findSingleNumericArg(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v9

    if-eqz v8, :cond_3e

    .line 308
    iget-object v1, p0, Lcom/eblannft/core/Main;->getUserUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-nez v1, :cond_3e

    .line 309
    new-instance v1, Lcom/eblannft/core/Main$6;
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_121

    move-object v2, v5

    move-object v5, v3

    move-object v3, v2

    move-object v2, p0

    :try_start_30
    invoke-direct/range {v1 .. v6}, Lcom/eblannft/core/Main$6;-><init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/Badges;Lcom/eblannft/core/SyncClient;Lcom/eblannft/core/Identity;Lcom/eblannft/core/RemoteIdentity;)V

    move-object v10, v5

    move-object v5, v3

    move-object v3, v10

    move-object v10, v4

    invoke-static {v8, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v1

    iput-object v1, v2, Lcom/eblannft/core/Main;->getUserUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    goto :goto_40

    :cond_3e
    move-object v2, p0

    move-object v10, v4

    :goto_40
    if-eqz v9, :cond_53

    .line 349
    iget-object v1, v2, Lcom/eblannft/core/Main;->getUserFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-nez v1, :cond_53

    .line 350
    new-instance v1, Lcom/eblannft/core/Main$7;

    move-object v4, v6

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/eblannft/core/Main$7;-><init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/Identity;Lcom/eblannft/core/RemoteIdentity;Lcom/eblannft/core/Badges;Lcom/eblannft/core/Notifier;)V

    invoke-static {v9, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v1

    iput-object v1, v2, Lcom/eblannft/core/Main;->getUserFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 381
    :cond_53
    const-string v1, "getChat"

    invoke-static {v0, v1}, Lcom/eblannft/core/Main;->findSingleNumericArg(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 382
    const-string v3, "getChatFull"

    invoke-static {v0, v3}, Lcom/eblannft/core/Main;->findSingleNumericArg(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v1, :cond_70

    .line 383
    iget-object v3, v2, Lcom/eblannft/core/Main;->getChatUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-nez v3, :cond_70

    .line 384
    new-instance v3, Lcom/eblannft/core/Main$8;

    invoke-direct {v3, p0, v5}, Lcom/eblannft/core/Main$8;-><init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/Badges;)V

    invoke-static {v1, v3}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v1

    iput-object v1, v2, Lcom/eblannft/core/Main;->getChatUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    :cond_70
    if-eqz v0, :cond_81

    .line 390
    iget-object v1, v2, Lcom/eblannft/core/Main;->getChatFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-nez v1, :cond_81

    .line 391
    new-instance v1, Lcom/eblannft/core/Main$9;

    invoke-direct {v1, p0, v5, v10}, Lcom/eblannft/core/Main$9;-><init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/Badges;Lcom/eblannft/core/SyncClient;)V

    invoke-static {v0, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v0

    iput-object v0, v2, Lcom/eblannft/core/Main;->getChatFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_81
    .catchall {:try_start_30 .. :try_end_81} :catchall_11f

    :cond_81
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 405
    :try_start_83
    const-string v3, "org.telegram.messenger.DialogObject"

    invoke-static {v3}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    if-eqz v3, :cond_ab

    .line 408
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v4, v3

    const/4 v6, 0x0

    :goto_91
    if-ge v6, v4, :cond_ab

    aget-object v7, v3, v6

    .line 409
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "getBotVerificationIcon"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a8

    invoke-static {v7}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v8

    if-ne v8, v1, :cond_a8

    goto :goto_ac

    :cond_a8
    add-int/lit8 v6, v6, 0x1

    goto :goto_91

    :cond_ab
    const/4 v7, 0x0

    :goto_ac
    if-eqz v7, :cond_c0

    .line 412
    iget-object v3, v2, Lcom/eblannft/core/Main;->botVerifIconUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-nez v3, :cond_c0

    .line 413
    invoke-virtual {v7, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 414
    new-instance v3, Lcom/eblannft/core/Main$10;

    invoke-direct {v3, p0, v5}, Lcom/eblannft/core/Main$10;-><init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/Badges;)V

    invoke-static {v7, v3}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v3

    iput-object v3, v2, Lcom/eblannft/core/Main;->botVerifIconUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_c0
    .catchall {:try_start_83 .. :try_end_c0} :catchall_c0

    .line 430
    :catchall_c0
    :cond_c0
    :try_start_c0
    iget-object v3, v2, Lcom/eblannft/core/Main;->getUserUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-eqz v3, :cond_c6

    const/4 v3, 0x1

    goto :goto_c7

    :cond_c6
    const/4 v3, 0x0

    :goto_c7
    iget-object v4, v2, Lcom/eblannft/core/Main;->getUserFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-eqz v4, :cond_cd

    const/4 v4, 0x1

    goto :goto_ce

    :cond_cd
    const/4 v4, 0x0

    :goto_ce
    iget-object v5, v2, Lcom/eblannft/core/Main;->getChatUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-eqz v5, :cond_d4

    const/4 v5, 0x1

    goto :goto_d5

    :cond_d4
    const/4 v5, 0x0

    :goto_d5
    iget-object v6, v2, Lcom/eblannft/core/Main;->getChatFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-eqz v6, :cond_db

    const/4 v6, 0x1

    goto :goto_dc

    :cond_db
    const/4 v6, 0x0

    :goto_dc
    iget-object v7, v2, Lcom/eblannft/core/Main;->botVerifIconUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-eqz v7, :cond_e1

    const/4 v0, 0x1

    :cond_e1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getUser="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " getUserFull="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " getChat="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " getChatFull="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " botVerifIcon="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/eblannft/core/Main;->hookStatus:Ljava/lang/String;
    :try_end_11e
    .catchall {:try_start_c0 .. :try_end_11e} :catchall_11f

    goto :goto_138

    :catchall_11f
    move-exception v0

    goto :goto_123

    :catchall_121
    move-exception v0

    move-object v2, p0

    .line 436
    :goto_123
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "hook FAIL: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/eblannft/core/Main;->hookStatus:Ljava/lang/String;

    :goto_138
    return-void
.end method

.method private installProfileHook()V
    .registers 9

    .line 468
    :try_start_0
    const-string v0, "org.telegram.ui.ProfileActivity"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_5d

    .line 471
    :cond_9
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_5d

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_10
    const-string v5, "onResume"

    if-ge v4, v2, :cond_2a

    :try_start_14
    aget-object v6, v1, v4

    .line 472
    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_27

    invoke-static {v6}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v7

    if-nez v7, :cond_27

    goto :goto_2b

    :cond_27
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    :cond_2a
    const/4 v6, 0x0

    :goto_2b
    if-nez v6, :cond_4b

    .line 476
    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    :goto_32
    if-ge v3, v2, :cond_4b

    aget-object v4, v1, v3

    .line 477
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_48

    invoke-static {v4}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v7

    if-nez v7, :cond_48

    move-object v6, v4

    goto :goto_4b

    :cond_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_32

    :cond_4b
    :goto_4b
    if-nez v6, :cond_4e

    goto :goto_5d

    :cond_4e
    const/4 v1, 0x1

    .line 483
    invoke-virtual {v6, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 484
    new-instance v1, Lcom/eblannft/core/Main$11;

    invoke-direct {v1, p0, v0, p0}, Lcom/eblannft/core/Main$11;-><init>(Lcom/eblannft/core/Main;Ljava/lang/Class;Lcom/eblannft/core/Main;)V

    invoke-static {v6, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/Main;->profileResumeUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;
    :try_end_5d
    .catchall {:try_start_14 .. :try_end_5d} :catchall_5d

    :catchall_5d
    :goto_5d
    return-void
.end method

.method private maybeBumpChannelGifts(Lcom/eblannft/core/SyncClient;Ljava/lang/Object;)V
    .registers 10

    .line 448
    const-string v0, "stargiftsCount"

    const-string v1, "stargifts_count"

    if-eqz p1, :cond_3f

    if-nez p2, :cond_9

    goto :goto_3f

    .line 449
    :cond_9
    :try_start_9
    const-string v2, "id"

    invoke-static {p2, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-gtz v6, :cond_16

    goto :goto_3f

    :cond_16
    neg-long v2, v2

    .line 452
    invoke-virtual {p1, v2, v3}, Lcom/eblannft/core/SyncClient;->requestRemoteState(J)V

    .line 453
    invoke-virtual {p1, v2, v3}, Lcom/eblannft/core/SyncClient;->getCachedRecord(J)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_21

    goto :goto_3f

    .line 455
    :cond_21
    invoke-static {p1}, Lcom/eblannft/core/SyncClient;->remoteGiftCount(Lorg/json/JSONObject;)I

    move-result p1

    if-gtz p1, :cond_28

    goto :goto_3f

    .line 457
    :cond_28
    invoke-static {p2, v1}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {p2, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    int-to-long v4, p1

    cmp-long p1, v4, v2

    if-lez p1, :cond_3f

    .line 459
    invoke-static {p2, v1, v4, v5}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 460
    invoke-static {p2, v0, v4, v5}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z
    :try_end_3f
    .catchall {:try_start_9 .. :try_end_3f} :catchall_3f

    :catchall_3f
    :cond_3f
    :goto_3f
    return-void
.end method

.method private onProfileResume(Ljava/lang/Object;)V
    .registers 8

    if-eqz p1, :cond_44

    .line 495
    iget-object v0, p0, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Lcom/eblannft/core/Identity;->hasOverrides()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_44

    .line 496
    :cond_d
    const-string v0, "userId"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_1f

    .line 497
    const-string v0, "dialogId"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v0

    .line 498
    :cond_1f
    iget-wide v4, p0, Lcom/eblannft/core/Main;->realId:J

    cmp-long p1, v0, v4

    if-nez p1, :cond_44

    iget-wide v0, p0, Lcom/eblannft/core/Main;->realId:J

    cmp-long p1, v0, v2

    if-gtz p1, :cond_2c

    goto :goto_44

    .line 499
    :cond_2c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 500
    iget-wide v2, p0, Lcom/eblannft/core/Main;->lastProfileRefreshMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x320

    cmp-long p1, v2, v4

    if-gez p1, :cond_3b

    goto :goto_44

    .line 501
    :cond_3b
    iput-wide v0, p0, Lcom/eblannft/core/Main;->lastProfileRefreshMs:J

    .line 502
    iget-object p1, p0, Lcom/eblannft/core/Main;->notifier:Lcom/eblannft/core/Notifier;

    if-eqz p1, :cond_44

    invoke-virtual {p1}, Lcom/eblannft/core/Notifier;->refresh()V

    :cond_44
    :goto_44
    return-void
.end method

.method private static parseLong(Ljava/lang/String;)J
    .registers 3

    .line 1058
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return-wide v0

    :catch_9
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static pollGifts()Ljava/lang/String;
    .registers 3

    .line 591
    :try_start_0
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v0

    .line 592
    iget-object v0, v0, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    if-nez v0, :cond_b

    const-string v0, "(no gift hook)"

    return-object v0

    :cond_b
    invoke-virtual {v0}, Lcom/eblannft/core/GiftHook;->poll()Ljava/lang/String;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return-object v0

    :catchall_10
    move-exception v0

    .line 593
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "GIFTPOLL FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static pollIdentity()Ljava/lang/String;
    .registers 16

    .line 579
    const-string v0, "ms avg="

    const-string v1, " max="

    const-string v2, "v63 | "

    :try_start_6
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v3

    .line 580
    iget-object v4, v3, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    if-nez v4, :cond_11

    const-string v0, "(no identity)"

    return-object v0

    .line 581
    :cond_11
    iget-wide v4, v3, Lcom/eblannft/core/Main;->guSlow:J
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_97

    const-string v6, "0"

    const-wide/16 v7, 0x0

    cmp-long v9, v4, v7

    if-lez v9, :cond_25

    :try_start_1b
    iget-wide v4, v3, Lcom/eblannft/core/Main;->guTotalMs:J

    iget-wide v9, v3, Lcom/eblannft/core/Main;->guSlow:J

    div-long/2addr v4, v9

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    goto :goto_26

    :cond_25
    move-object v4, v6

    .line 582
    :goto_26
    iget-wide v9, v3, Lcom/eblannft/core/Main;->gufSlow:J

    cmp-long v5, v9, v7

    if-lez v5, :cond_35

    iget-wide v5, v3, Lcom/eblannft/core/Main;->gufTotalMs:J

    iget-wide v7, v3, Lcom/eblannft/core/Main;->gufSlow:J

    div-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    .line 583
    :cond_35
    iget-object v5, v3, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    invoke-virtual {v5}, Lcom/eblannft/core/Identity;->pollCounters()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v3, Lcom/eblannft/core/Main;->hookStatus:Ljava/lang/String;

    iget-wide v8, v3, Lcom/eblannft/core/Main;->guSlow:J

    iget-wide v10, v3, Lcom/eblannft/core/Main;->guMaxMs:J

    iget-wide v12, v3, Lcom/eblannft/core/Main;->gufSlow:J

    iget-wide v14, v3, Lcom/eblannft/core/Main;->gufMaxMs:J

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " | hook["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] | getUser[slow="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ms] getUserFull[slow="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_96
    .catchall {:try_start_1b .. :try_end_96} :catchall_97

    return-object v0

    :catchall_97
    move-exception v0

    .line 586
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "POLL FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static pollSync()Ljava/lang/String;
    .registers 7

    .line 605
    const-string v0, " | "

    const-string v1, " | remote["

    :try_start_4
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v2

    .line 606
    iget-object v3, v2, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v3, :cond_f

    const-string v0, "(no sync)"

    return-object v0

    .line 607
    :cond_f
    invoke-virtual {v3}, Lcom/eblannft/core/SyncClient;->poll()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v2, Lcom/eblannft/core/Main;->remote:Lcom/eblannft/core/RemoteIdentity;
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_5e

    const-string v5, ""

    if-nez v4, :cond_1b

    move-object v1, v5

    goto :goto_32

    :cond_1b
    :try_start_1b
    invoke-virtual {v4}, Lcom/eblannft/core/RemoteIdentity;->poll()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "]"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 608
    :goto_32
    iget-object v2, v2, Lcom/eblannft/core/Main;->giftReveal:Lcom/eblannft/core/GiftReveal;

    if-nez v2, :cond_37

    goto :goto_48

    :cond_37
    invoke-virtual {v2}, Lcom/eblannft/core/GiftReveal;->poll()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_5d
    .catchall {:try_start_1b .. :try_end_5d} :catchall_5e

    return-object v0

    :catchall_5e
    move-exception v0

    .line 609
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SYNCPOLL FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static previewSnapshot()Ljava/lang/String;
    .registers 4

    .line 651
    :try_start_0
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v0

    .line 652
    invoke-direct {v0}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 653
    iget-object v1, v0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v1, :cond_e

    const-string v0, "(not initialized)"

    return-object v0

    .line 654
    :cond_e
    iget-wide v2, v0, Lcom/eblannft/core/Main;->realId:J

    invoke-virtual {v1, v2, v3}, Lcom/eblannft/core/Store;->buildSyncSnapshot(J)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 655
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xdac

    if-le v1, v2, :cond_38

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "...<truncated>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_39

    :cond_38
    return-object v0

    :catchall_39
    move-exception v0

    .line 656
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PREVIEW FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static pullSelfTest()Ljava/lang/String;
    .registers 3

    .line 615
    :try_start_0
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v0

    .line 616
    iget-object v0, v0, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v0, :cond_b

    const-string v0, "(no sync)"

    return-object v0

    :cond_b
    invoke-virtual {v0}, Lcom/eblannft/core/SyncClient;->pullSelfTestAsync()Ljava/lang/String;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return-object v0

    :catchall_10
    move-exception v0

    .line 617
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PULLTEST FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static pushSyncNow()Ljava/lang/String;
    .registers 3

    .line 643
    :try_start_0
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v0

    .line 644
    iget-object v0, v0, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v0, :cond_b

    const-string v0, "(no sync)"

    return-object v0

    :cond_b
    invoke-virtual {v0}, Lcom/eblannft/core/SyncClient;->pushNowAsync()Ljava/lang/String;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return-object v0

    :catchall_10
    move-exception v0

    .line 645
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PUSH FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static readTextFile(Ljava/io/File;)Ljava/lang/String;
    .registers 5

    .line 189
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_2e

    .line 191
    :try_start_5
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 192
    new-array v1, v1, [B

    .line 193
    :goto_e
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1a

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_e

    .line 194
    :cond_1a
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_29

    .line 195
    :try_start_25
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-object v1

    :catchall_29
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    throw p0
    :try_end_2e
    .catchall {:try_start_25 .. :try_end_2e} :catchall_2e

    :catchall_2e
    const/4 p0, 0x0

    return-object p0
.end method

.method private recordGuTiming(J)V
    .registers 7

    .line 540
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, p1

    const-wide/32 p1, 0xf4240

    div-long/2addr v0, p1

    .line 541
    iget-wide p1, p0, Lcom/eblannft/core/Main;->guSlow:J

    const-wide/16 v2, 0x1

    add-long/2addr p1, v2

    iput-wide p1, p0, Lcom/eblannft/core/Main;->guSlow:J

    iget-wide p1, p0, Lcom/eblannft/core/Main;->guTotalMs:J

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/eblannft/core/Main;->guTotalMs:J

    iget-wide p1, p0, Lcom/eblannft/core/Main;->guMaxMs:J

    cmp-long v2, v0, p1

    if-lez v2, :cond_1d

    iput-wide v0, p0, Lcom/eblannft/core/Main;->guMaxMs:J

    :cond_1d
    return-void
.end method

.method private recordGufTiming(J)V
    .registers 7

    .line 544
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, p1

    const-wide/32 p1, 0xf4240

    div-long/2addr v0, p1

    .line 545
    iget-wide p1, p0, Lcom/eblannft/core/Main;->gufSlow:J

    const-wide/16 v2, 0x1

    add-long/2addr p1, v2

    iput-wide p1, p0, Lcom/eblannft/core/Main;->gufSlow:J

    iget-wide p1, p0, Lcom/eblannft/core/Main;->gufTotalMs:J

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/eblannft/core/Main;->gufTotalMs:J

    iget-wide p1, p0, Lcom/eblannft/core/Main;->gufMaxMs:J

    cmp-long v2, v0, p1

    if-lez v2, :cond_1d

    iput-wide v0, p0, Lcom/eblannft/core/Main;->gufMaxMs:J

    :cond_1d
    return-void
.end method

.method private refresh()V
    .registers 2

    .line 731
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/Main;->notifier:Lcom/eblannft/core/Notifier;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/eblannft/core/Notifier;->refresh()V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7

    :catchall_7
    :cond_7
    return-void
.end method

.method public static reloadAll()Ljava/lang/String;
    .registers 5

    .line 281
    const-string v0, "reloadAll | "

    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 282
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 283
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-eqz v2, :cond_40

    iget-object v3, v1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    if-nez v3, :cond_12

    goto :goto_40

    .line 284
    :cond_12
    invoke-virtual {v2}, Lcom/eblannft/core/Store;->reload()Ljava/lang/String;

    move-result-object v2

    .line 285
    invoke-direct {v1}, Lcom/eblannft/core/Main;->configureIdentityFromStore()V

    .line 286
    iget-object v3, v1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    if-eqz v3, :cond_2b

    .line 287
    iget-object v4, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v4}, Lcom/eblannft/core/Store;->getInjectableEntries()[Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/eblannft/core/GiftHook;->configure([Lorg/json/JSONObject;)V

    .line 288
    iget-object v3, v1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    invoke-virtual {v3}, Lcom/eblannft/core/GiftHook;->reloadSelfGifts()V

    .line 290
    :cond_2b
    iget-object v1, v1, Lcom/eblannft/core/Main;->notifier:Lcom/eblannft/core/Notifier;

    if-eqz v1, :cond_32

    invoke-virtual {v1}, Lcom/eblannft/core/Notifier;->refresh()V

    .line 291
    :cond_32
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 283
    :cond_40
    :goto_40
    const-string v0, "(not initialized)"
    :try_end_42
    .catchall {:try_start_2 .. :try_end_42} :catchall_43

    return-object v0

    :catchall_43
    move-exception v0

    .line 292
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RELOADALL FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private reloadGifts()V
    .registers 3

    .line 1007
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    if-eqz v0, :cond_14

    iget-object v1, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-eqz v1, :cond_14

    .line 1008
    invoke-virtual {v1}, Lcom/eblannft/core/Store;->getInjectableEntries()[Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/eblannft/core/GiftHook;->configure([Lorg/json/JSONObject;)V

    .line 1009
    iget-object v0, p0, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    invoke-virtual {v0}, Lcom/eblannft/core/GiftHook;->reloadSelfGifts()V
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_14

    :catchall_14
    :cond_14
    return-void
.end method

.method public static removeGift(J)Ljava/lang/String;
    .registers 5

    const-string v0, "removeGift | "

    .line 798
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 799
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 800
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_10

    const-string p0, "(not initialized)"

    return-object p0

    .line 801
    :cond_10
    invoke-virtual {v2, p0, p1}, Lcom/eblannft/core/Store;->removeGiftById(J)Ljava/lang/String;

    move-result-object p0

    .line 802
    invoke-direct {v1}, Lcom/eblannft/core/Main;->reloadGifts()V

    .line 803
    iget-object p1, v1, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    if-eqz p1, :cond_1e

    invoke-virtual {p1}, Lcom/eblannft/core/SyncClient;->pushAuthoritativeStateAsync()V

    .line 804
    :cond_1e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_2c

    return-object p0

    :catchall_2c
    move-exception p0

    .line 805
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "RMGIFT FATAL: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static removeGifts(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "removeGifts | "

    .line 812
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 813
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 814
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_10

    const-string p0, "(not initialized)"

    return-object p0

    .line 815
    :cond_10
    invoke-virtual {v2, p0}, Lcom/eblannft/core/Store;->removeGiftsByIds(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 816
    invoke-direct {v1}, Lcom/eblannft/core/Main;->reloadGifts()V

    .line 817
    iget-object v1, v1, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Lcom/eblannft/core/SyncClient;->pushAuthoritativeStateAsync()V

    .line 818
    :cond_1e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2b
    .catchall {:try_start_2 .. :try_end_2b} :catchall_2c

    return-object p0

    :catchall_2c
    move-exception p0

    .line 819
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RMGIFTS FATAL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static replaceGift(JLjava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "replaceGift | "

    .line 787
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 788
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 789
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_10

    const-string p0, "(not initialized)"

    return-object p0

    .line 790
    :cond_10
    invoke-virtual {v2, p0, p1, p2}, Lcom/eblannft/core/Store;->replaceGiftEntry(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 791
    invoke-direct {v1}, Lcom/eblannft/core/Main;->reloadGifts()V

    .line 792
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_24
    .catchall {:try_start_2 .. :try_end_24} :catchall_25

    return-object p0

    :catchall_25
    move-exception p0

    .line 793
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "REPLGIFT FATAL: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static selfTestPersist()Ljava/lang/String;
    .registers 3

    .line 1031
    :try_start_0
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v0

    iget-object v0, v0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v0, :cond_b

    const-string v0, "(not initialized)"

    return-object v0

    :cond_b
    invoke-virtual {v0}, Lcom/eblannft/core/Store;->selfTestPersist()Ljava/lang/String;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    return-object v0

    :catchall_10
    move-exception v0

    .line 1032
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SELFTEST FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static setGiftInject(JI)Ljava/lang/String;
    .registers 6

    const-string v0, "setGiftInject | "

    .line 836
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 837
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 838
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_10

    const-string p0, "(not initialized)"

    return-object p0

    :cond_10
    if-eqz p2, :cond_14

    const/4 p2, 0x1

    goto :goto_15

    :cond_14
    const/4 p2, 0x0

    .line 839
    :goto_15
    invoke-virtual {v2, p0, p1, p2}, Lcom/eblannft/core/Store;->setGiftInject(JZ)Ljava/lang/String;

    move-result-object p0

    .line 840
    invoke-direct {v1}, Lcom/eblannft/core/Main;->reloadGifts()V

    .line 841
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_29
    .catchall {:try_start_2 .. :try_end_29} :catchall_2a

    return-object p0

    :catchall_2a
    move-exception p0

    .line 842
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "SETINJECT FATAL: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setHideOfficialGifts(I)Ljava/lang/String;
    .registers 7

    const-string v0, "hide="

    .line 705
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 706
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 707
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_10

    const-string p0, "(not initialized)"

    return-object p0

    :cond_10
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz p0, :cond_16

    const/4 v5, 0x1

    goto :goto_17

    :cond_16
    const/4 v5, 0x0

    .line 708
    :goto_17
    invoke-virtual {v2, v5}, Lcom/eblannft/core/Store;->setHideOfficialGifts(Z)Ljava/lang/String;

    move-result-object v2

    .line 709
    iget-object v1, v1, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Lcom/eblannft/core/GiftHook;->reloadSelfGifts()V

    :cond_22
    if-eqz p0, :cond_25

    goto :goto_26

    :cond_25
    const/4 v3, 0x0

    .line 710
    :goto_26
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " | "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_3d
    .catchall {:try_start_2 .. :try_end_3d} :catchall_3e

    return-object p0

    :catchall_3e
    move-exception p0

    .line 711
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SETHIDE FATAL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setNumber(ILjava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "number on="

    .line 678
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 679
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 680
    iget-object v2, v1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    if-eqz v2, :cond_4c

    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_12

    goto :goto_4c

    .line 681
    :cond_12
    invoke-static {p1}, Lcom/eblannft/core/Main;->splitCsv(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    .line 683
    :goto_1b
    iget-object v2, v1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    invoke-virtual {v2, p0, p1}, Lcom/eblannft/core/Identity;->setNumbers(Z[Ljava/lang/String;)V

    .line 684
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v2, p0, p1}, Lcom/eblannft/core/Store;->setNftNumber(Z[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 685
    invoke-direct {v1}, Lcom/eblannft/core/Main;->refresh()V

    .line 686
    array-length p1, p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " n="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " | "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 680
    :cond_4c
    :goto_4c
    const-string p0, "(not initialized)"
    :try_end_4e
    .catchall {:try_start_2 .. :try_end_4e} :catchall_4f

    return-object p0

    :catchall_4f
    move-exception p0

    .line 687
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "SETNUM FATAL: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setRating(IIII)Ljava/lang/String;
    .registers 8

    const-string v0, "rating on="

    .line 692
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 693
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 694
    iget-object v2, v1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    if-eqz v2, :cond_51

    iget-object v3, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v3, :cond_12

    goto :goto_51

    :cond_12
    if-eqz p0, :cond_18

    if-lez p1, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    .line 696
    :goto_19
    invoke-virtual {v2, p0, p1, p2, p3}, Lcom/eblannft/core/Identity;->setRating(ZIII)V

    .line 697
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v2, p0, p1, p2, p3}, Lcom/eblannft/core/Store;->setRating(ZIII)Ljava/lang/String;

    move-result-object p3

    .line 698
    invoke-direct {v1}, Lcom/eblannft/core/Main;->refresh()V

    .line 699
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " v="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " L"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " | "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 694
    :cond_51
    :goto_51
    const-string p0, "(not initialized)"
    :try_end_53
    .catchall {:try_start_2 .. :try_end_53} :catchall_54

    return-object p0

    :catchall_54
    move-exception p0

    .line 700
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "SETRATING FATAL: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setSyncEnabled(I)Ljava/lang/String;
    .registers 6

    const-string v0, "sync enabled="

    .line 633
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 634
    iget-object v1, v1, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v1, :cond_d

    const-string p0, "(no sync)"

    return-object p0

    :cond_d
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_13

    const/4 v4, 0x1

    goto :goto_14

    :cond_13
    const/4 v4, 0x0

    .line 635
    :goto_14
    invoke-virtual {v1, v4}, Lcom/eblannft/core/SyncClient;->setEnabled(Z)V

    if-eqz p0, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    .line 636
    :goto_1b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_28
    .catchall {:try_start_2 .. :try_end_28} :catchall_29

    return-object p0

    :catchall_29
    move-exception p0

    .line 637
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SETSYNC FATAL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setSyncEndpoint(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "sync endpoint -> "

    .line 623
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 624
    iget-object v2, v1, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v2, :cond_d

    const-string p0, "(no sync)"

    return-object p0

    .line 625
    :cond_d
    invoke-virtual {v2, p0, p1}, Lcom/eblannft/core/SyncClient;->updateEndpoint(Ljava/lang/String;Ljava/lang/String;)V

    .line 626
    iget-object p0, v1, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    invoke-virtual {p0}, Lcom/eblannft/core/SyncClient;->getServer()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_23
    .catchall {:try_start_2 .. :try_end_23} :catchall_24

    return-object p0

    :catchall_24
    move-exception p0

    .line 627
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "SETENDPOINT FATAL: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setUsername(ILjava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "username on="

    .line 664
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 665
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 666
    iget-object v2, v1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    if-eqz v2, :cond_4c

    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_12

    goto :goto_4c

    .line 667
    :cond_12
    invoke-static {p1}, Lcom/eblannft/core/Main;->splitCsv(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    .line 669
    :goto_1b
    iget-object v2, v1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    invoke-virtual {v2, p0, p1}, Lcom/eblannft/core/Identity;->setUsernames(Z[Ljava/lang/String;)V

    .line 670
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v2, p0, p1}, Lcom/eblannft/core/Store;->setNftUsername(Z[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 671
    invoke-direct {v1}, Lcom/eblannft/core/Main;->refresh()V

    .line 672
    array-length p1, p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " n="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " | "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 666
    :cond_4c
    :goto_4c
    const-string p0, "(not initialized)"
    :try_end_4e
    .catchall {:try_start_2 .. :try_end_4e} :catchall_4f

    return-object p0

    :catchall_4f
    move-exception p0

    .line 673
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "SETUNAME FATAL: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setVerificationMode(I)Ljava/lang/String;
    .registers 5

    const-string v0, "verif mode="

    .line 745
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 746
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 747
    iget-object v2, v1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    if-eqz v2, :cond_36

    iget-object v3, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v3, :cond_12

    goto :goto_36

    .line 748
    :cond_12
    invoke-virtual {v2, p0}, Lcom/eblannft/core/Identity;->setVerificationMode(I)V

    .line 749
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v2, p0}, Lcom/eblannft/core/Store;->setLocalVerificationMode(I)Ljava/lang/String;

    move-result-object v2

    .line 750
    invoke-direct {v1}, Lcom/eblannft/core/Main;->refresh()V

    .line 751
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " | "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 747
    :cond_36
    :goto_36
    const-string p0, "(not initialized)"
    :try_end_38
    .catchall {:try_start_2 .. :try_end_38} :catchall_39

    return-object p0

    :catchall_39
    move-exception p0

    .line 752
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SETVERIF FATAL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static setWearEnabled(I)Ljava/lang/String;
    .registers 6

    const-string v0, "wear off | "

    .line 717
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 718
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 719
    iget-object v2, v1, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    if-eqz v2, :cond_34

    iget-object v3, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v3, :cond_12

    goto :goto_34

    :cond_12
    if-nez p0, :cond_31

    .line 721
    invoke-virtual {v2}, Lcom/eblannft/core/Identity;->disableWear()V

    .line 722
    iget-object p0, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v4}, Lcom/eblannft/core/Store;->saveWear(JLorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    .line 723
    invoke-direct {v1}, Lcom/eblannft/core/Main;->refresh()V

    .line 724
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 726
    :cond_31
    const-string p0, "wear enable: set via gift \u041d\u043e\u0441\u0438\u0442\u044c"

    return-object p0

    .line 719
    :cond_34
    :goto_34
    const-string p0, "(not initialized)"
    :try_end_36
    .catchall {:try_start_2 .. :try_end_36} :catchall_37

    return-object p0

    :catchall_37
    move-exception p0

    .line 727
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SETWEAR FATAL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static shutdown()Ljava/lang/String;
    .registers 3

    .line 1037
    :try_start_0
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v0

    .line 1038
    iget-object v1, v0, Lcom/eblannft/core/Main;->getUserUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lde/robv/android/xposed/XC_MethodHook$Unhook;->unhook()V

    iput-object v2, v0, Lcom/eblannft/core/Main;->getUserUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 1039
    :cond_e
    iget-object v1, v0, Lcom/eblannft/core/Main;->getUserFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Lde/robv/android/xposed/XC_MethodHook$Unhook;->unhook()V

    iput-object v2, v0, Lcom/eblannft/core/Main;->getUserFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 1040
    :cond_17
    iget-object v1, v0, Lcom/eblannft/core/Main;->getChatUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-eqz v1, :cond_20

    invoke-virtual {v1}, Lde/robv/android/xposed/XC_MethodHook$Unhook;->unhook()V

    iput-object v2, v0, Lcom/eblannft/core/Main;->getChatUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 1041
    :cond_20
    iget-object v1, v0, Lcom/eblannft/core/Main;->getChatFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-eqz v1, :cond_29

    invoke-virtual {v1}, Lde/robv/android/xposed/XC_MethodHook$Unhook;->unhook()V

    iput-object v2, v0, Lcom/eblannft/core/Main;->getChatFullUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 1042
    :cond_29
    iget-object v1, v0, Lcom/eblannft/core/Main;->botVerifIconUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-eqz v1, :cond_32

    invoke-virtual {v1}, Lde/robv/android/xposed/XC_MethodHook$Unhook;->unhook()V

    iput-object v2, v0, Lcom/eblannft/core/Main;->botVerifIconUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 1043
    :cond_32
    iget-object v1, v0, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    if-eqz v1, :cond_3b

    invoke-virtual {v1}, Lcom/eblannft/core/GiftHook;->uninstall()V

    iput-object v2, v0, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    .line 1044
    :cond_3b
    iget-object v1, v0, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    if-eqz v1, :cond_44

    invoke-virtual {v1}, Lcom/eblannft/core/SyncClient;->stop()V

    iput-object v2, v0, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    .line 1045
    :cond_44
    iget-object v1, v0, Lcom/eblannft/core/Main;->profileResumeUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    if-eqz v1, :cond_4d

    invoke-virtual {v1}, Lde/robv/android/xposed/XC_MethodHook$Unhook;->unhook()V

    iput-object v2, v0, Lcom/eblannft/core/Main;->profileResumeUnhook:Lde/robv/android/xposed/XC_MethodHook$Unhook;

    .line 1046
    :cond_4d
    iput-object v2, v0, Lcom/eblannft/core/Main;->remote:Lcom/eblannft/core/RemoteIdentity;

    .line 1047
    iput-object v2, v0, Lcom/eblannft/core/Main;->notifier:Lcom/eblannft/core/Notifier;

    .line 1048
    const-string v1, "(no hook)"

    iput-object v1, v0, Lcom/eblannft/core/Main;->hookStatus:Ljava/lang/String;

    .line 1049
    iput-object v2, v0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    .line 1050
    iput-object v2, v0, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    .line 1051
    const-string v0, "shutdown ok"
    :try_end_5b
    .catchall {:try_start_0 .. :try_end_5b} :catchall_5c

    return-object v0

    :catchall_5c
    move-exception v0

    .line 1053
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SHUTDOWN FATAL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static splitCsv(Ljava/lang/String;)[Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_6

    .line 735
    new-array p0, v0, [Ljava/lang/String;

    return-object p0

    .line 736
    :cond_6
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 737
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 738
    array-length v2, p0

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_27

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_24

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 739
    :cond_27
    new-array p0, v0, [Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method static stringify(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 6

    .line 1063
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    if-eqz p0, :cond_48

    const/4 v3, 0x6

    if-ge v2, v3, :cond_48

    .line 1066
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1067
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_26

    .line 1068
    const-string v4, ": "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1069
    :cond_26
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    if-eqz v3, :cond_3a

    .line 1070
    array-length v4, v3

    if-lez v4, :cond_3a

    const-string v4, " @ "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v3, v3, v1

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1071
    :cond_3a
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_45

    .line 1072
    const-string v3, " <- "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 1075
    :cond_48
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private declared-synchronized switchToSlot(I)V
    .registers 10

    monitor-enter p0

    .line 237
    :try_start_1
    iget v0, p0, Lcom/eblannft/core/Main;->currentSlot:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_7b

    if-ne p1, v0, :cond_7

    monitor-exit p0

    return-void

    .line 238
    :cond_7
    :try_start_7
    iput p1, p0, Lcom/eblannft/core/Main;->currentSlot:I

    .line 239
    invoke-direct {p0, p1}, Lcom/eblannft/core/Main;->clientUserIdForSlot(I)J

    move-result-wide v0

    .line 240
    iput-wide v0, p0, Lcom/eblannft/core/Main;->realId:J

    .line 241
    iget-object v2, p0, Lcom/eblannft/core/Main;->storeBySlot:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/eblannft/core/Store;

    if-nez v2, :cond_37

    .line 243
    new-instance v2, Lcom/eblannft/core/Store;

    iget-object v3, p0, Lcom/eblannft/core/Main;->dataDir:Ljava/lang/String;

    const-wide v4, 0x2540be400L

    int-to-long v6, p1

    add-long/2addr v6, v4

    invoke-direct {v2, v3, v6, v7}, Lcom/eblannft/core/Store;-><init>(Ljava/lang/String;J)V

    .line 244
    invoke-virtual {v2}, Lcom/eblannft/core/Store;->load()Ljava/lang/String;

    .line 245
    iget-object v3, p0, Lcom/eblannft/core/Main;->storeBySlot:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v3, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    :cond_37
    iput-object v2, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    .line 248
    iget-object p1, p0, Lcom/eblannft/core/Main;->identity:Lcom/eblannft/core/Identity;

    if-eqz p1, :cond_43

    invoke-virtual {p1, v0, v1}, Lcom/eblannft/core/Identity;->setMyId(J)V

    invoke-direct {p0}, Lcom/eblannft/core/Main;->configureIdentityFromStore()V

    .line 249
    :cond_43
    iget-object p1, p0, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    if-eqz p1, :cond_6b

    .line 250
    invoke-virtual {p1, v0, v1, v2}, Lcom/eblannft/core/GiftHook;->switchAccount(JLcom/eblannft/core/Store;)V

    .line 251
    iget-object p1, p0, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    invoke-virtual {v2}, Lcom/eblannft/core/Store;->getInjectableEntries()[Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/eblannft/core/GiftHook;->configure([Lorg/json/JSONObject;)V

    .line 252
    iget-object p1, p0, Lcom/eblannft/core/Main;->giftHook:Lcom/eblannft/core/GiftHook;

    .line 253
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/eblannft/core/Main$5;

    invoke-direct {v4, p0, p1}, Lcom/eblannft/core/Main$5;-><init>(Lcom/eblannft/core/Main;Lcom/eblannft/core/GiftHook;)V

    const-string p1, "eblannft-warm-sw"

    invoke-direct {v3, v4, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 254
    invoke-virtual {v3, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v3, p1}, Ljava/lang/Thread;->setPriority(I)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 256
    :cond_6b
    iget-object p1, p0, Lcom/eblannft/core/Main;->sync:Lcom/eblannft/core/SyncClient;

    if-eqz p1, :cond_72

    invoke-virtual {p1, v0, v1, v2}, Lcom/eblannft/core/SyncClient;->switchAccount(JLcom/eblannft/core/Store;)V

    .line 257
    :cond_72
    iget-object p1, p0, Lcom/eblannft/core/Main;->notifier:Lcom/eblannft/core/Notifier;
    :try_end_74
    .catchall {:try_start_7 .. :try_end_74} :catchall_7b

    if-eqz p1, :cond_79

    :try_start_76
    invoke-virtual {p1}, Lcom/eblannft/core/Notifier;->refresh()V
    :try_end_79
    .catchall {:try_start_76 .. :try_end_79} :catchall_79

    .line 258
    :catchall_79
    :cond_79
    monitor-exit p0

    return-void

    :catchall_7b
    move-exception p1

    :try_start_7c
    monitor-exit p0
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_7b

    throw p1
.end method

.method public static updateGift(JLjava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "updateGift | "

    .line 847
    :try_start_2
    invoke-static {}, Lcom/eblannft/core/Main;->getInstance()Lcom/eblannft/core/Main;

    move-result-object v1

    .line 848
    invoke-direct {v1}, Lcom/eblannft/core/Main;->ensureAccount()V

    .line 849
    iget-object v2, v1, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-nez v2, :cond_10

    const-string p0, "(not initialized)"

    return-object p0

    .line 850
    :cond_10
    invoke-virtual {v2, p0, p1, p2}, Lcom/eblannft/core/Store;->updateGiftEntry(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 851
    invoke-direct {v1}, Lcom/eblannft/core/Main;->reloadGifts()V

    .line 852
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_24
    .catchall {:try_start_2 .. :try_end_24} :catchall_25

    return-object p0

    :catchall_25
    move-exception p0

    .line 853
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "UPDGIFT FATAL: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static writeTextFile(Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    .line 201
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_1a

    .line 202
    :try_start_5
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_15

    :try_start_11
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_15
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    throw p0
    :try_end_1a
    .catchall {:try_start_11 .. :try_end_1a} :catchall_1a

    :catchall_1a
    return-void
.end method


# virtual methods
.method applyTransfer(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 14

    .line 979
    const-string v0, ""

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    if-eqz v2, :cond_71

    if-nez p1, :cond_a

    goto :goto_71

    .line 980
    :cond_a
    const-string v2, "event_id"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 981
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_17

    return-object v1

    .line 982
    :cond_17
    iget-object v3, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v3, v2}, Lcom/eblannft/core/Store;->isTransferApplied(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_20

    goto :goto_70

    .line 983
    :cond_20
    const-string v3, "gift"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_29

    goto :goto_70

    .line 985
    :cond_29
    iget-object v4, p0, Lcom/eblannft/core/Main;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Lcom/eblannft/core/Store;->applyIncomingTransfer(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 986
    invoke-direct {p0}, Lcom/eblannft/core/Main;->reloadGifts()V

    .line 987
    iget-object v4, p0, Lcom/eblannft/core/Main;->giftReveal:Lcom/eblannft/core/GiftReveal;

    if-eqz v4, :cond_70

    .line 992
    const-string v4, "b64"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 993
    const-string v4, "sender_id"

    const-wide/16 v7, 0x0

    invoke-virtual {p1, v4, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 994
    const-string v4, "gift_kind"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "sent"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_63

    .line 995
    iget-object v5, p0, Lcom/eblannft/core/Main;->giftReveal:Lcom/eblannft/core/GiftReveal;

    const-string p1, "custom_comment"

    invoke-virtual {v3, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v5 .. v11}, Lcom/eblannft/core/GiftReveal;->showSent(Ljava/lang/String;JLjava/lang/String;ZZ)V

    return-object v2

    .line 997
    :cond_63
    iget-object v5, p0, Lcom/eblannft/core/Main;->giftReveal:Lcom/eblannft/core/GiftReveal;

    const-string v3, "sender_name"

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v5 .. v11}, Lcom/eblannft/core/GiftReveal;->show(Ljava/lang/String;JLjava/lang/String;ZZ)V
    :try_end_70
    .catchall {:try_start_3 .. :try_end_70} :catchall_71

    :cond_70
    :goto_70
    return-object v2

    :catchall_71
    :cond_71
    :goto_71
    return-object v1
.end method
