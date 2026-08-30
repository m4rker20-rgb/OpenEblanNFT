.class final Lcom/eblannft/core/RemoteIdentity;
.super Ljava/lang/Object;
.source "RemoteIdentity.java"


# static fields
.field private static final AU:Ljava/lang/String; = "org.telegram.messenger.AndroidUtilities"

.field private static final MC:Ljava/lang/String; = "org.telegram.messenger.MessagesController"

.field private static final NC:Ljava/lang/String; = "org.telegram.messenger.NotificationCenter"

.field private static final RESTAMP_THROTTLE_MS:J = 0x1388L

.field private static final STARS_CTRL:Ljava/lang/String; = "org.telegram.ui.Stars.StarsController"

.field private static final TL_COLLECTIBLE:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_emojiStatusCollectible"

.field private static final TL_USERNAME:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_username"

.field private static final UC:Ljava/lang/String; = "org.telegram.messenger.UserConfig"


# instance fields
.field private final announceMs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final announceSig:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field announces:J

.field applies:J

.field private final applyState:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "[J>;"
        }
    .end annotation
.end field

.field foreignInvalidations:J

.field hits:J

.field private final inAnnounce:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final invalSig:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field lastError:Ljava/lang/String;

.field private final lastFullMs:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final myId:J

.field private final statusCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final sync:Lcom/eblannft/core/SyncClient;


# direct methods
.method static bridge synthetic -$$Nest$fgetannounceSig(Lcom/eblannft/core/RemoteIdentity;)Ljava/util/HashMap;
    .registers 1

    iget-object p0, p0, Lcom/eblannft/core/RemoteIdentity;->announceSig:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mannounceNow(Lcom/eblannft/core/RemoteIdentity;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/RemoteIdentity;->announceNow(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyRecordToObj(Lcom/eblannft/core/RemoteIdentity;Ljava/lang/Object;Lorg/json/JSONObject;)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/RemoteIdentity;->applyRecordToObj(Ljava/lang/Object;Lorg/json/JSONObject;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmaybeAnnounce(Lcom/eblannft/core/RemoteIdentity;JLorg/json/JSONObject;Z)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/eblannft/core/RemoteIdentity;->maybeAnnounce(JLorg/json/JSONObject;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeInvalidateForeignGifts(Lcom/eblannft/core/RemoteIdentity;JLorg/json/JSONObject;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/eblannft/core/RemoteIdentity;->maybeInvalidateForeignGifts(JLorg/json/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smidentitySig(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/eblannft/core/RemoteIdentity;->identitySig(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(JLcom/eblannft/core/SyncClient;)V
    .registers 7

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/RemoteIdentity;->invalSig:Ljava/util/HashMap;

    const-wide/16 v0, 0x0

    .line 40
    iput-wide v0, p0, Lcom/eblannft/core/RemoteIdentity;->foreignInvalidations:J

    .line 44
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/eblannft/core/RemoteIdentity;->statusCache:Ljava/util/HashMap;

    .line 46
    iput-wide v0, p0, Lcom/eblannft/core/RemoteIdentity;->applies:J

    iput-wide v0, p0, Lcom/eblannft/core/RemoteIdentity;->hits:J

    iput-wide v0, p0, Lcom/eblannft/core/RemoteIdentity;->announces:J

    .line 47
    const-string v0, ""

    iput-object v0, p0, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    .line 55
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/RemoteIdentity;->announceSig:Ljava/util/HashMap;

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/RemoteIdentity;->announceMs:Ljava/util/HashMap;

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/RemoteIdentity;->lastFullMs:Ljava/util/HashMap;

    .line 58
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/RemoteIdentity;->inAnnounce:Ljava/lang/ThreadLocal;

    .line 76
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/RemoteIdentity;->applyState:Ljava/util/WeakHashMap;

    .line 61
    iput-wide p1, p0, Lcom/eblannft/core/RemoteIdentity;->myId:J

    .line 62
    iput-object p3, p0, Lcom/eblannft/core/RemoteIdentity;->sync:Lcom/eblannft/core/SyncClient;

    return-void
.end method

.method private announceNow(J)V
    .registers 16

    .line 216
    const-string v0, "getInstance"

    const-string v1, "org.telegram.messenger.NotificationCenter"

    const-string v2, "org.telegram.messenger.MessagesController"

    .line 0
    const-string v3, "announce: "

    .line 216
    :try_start_8
    iget-object v4, p0, Lcom/eblannft/core/RemoteIdentity;->inAnnounce:Ljava/lang/ThreadLocal;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4, v5}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 217
    iget-object v4, p0, Lcom/eblannft/core/RemoteIdentity;->sync:Lcom/eblannft/core/SyncClient;

    invoke-virtual {v4, p1, p2}, Lcom/eblannft/core/SyncClient;->getCachedRecord(J)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_15
    .catchall {:try_start_8 .. :try_end_15} :catchall_d1

    if-nez v4, :cond_1d

    .line 246
    :goto_17
    iget-object p1, p0, Lcom/eblannft/core/RemoteIdentity;->inAnnounce:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    return-void

    .line 219
    :cond_1d
    :try_start_1d
    const-string v5, "org.telegram.messenger.UserConfig"

    const-string v6, "selectedAccount"

    const/4 v7, 0x0

    invoke-static {v5, v6, v7}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v5

    const/4 v6, 0x1

    .line 220
    new-array v8, v6, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v10, v6, [Ljava/lang/Object;

    aput-object v9, v10, v7

    invoke-static {v2, v0, v8, v10}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_3c

    goto :goto_17

    .line 222
    :cond_3c
    const-string v9, "getUser"

    new-array v10, v6, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v7

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    new-array v12, v6, [Ljava/lang/Object;

    aput-object v11, v12, v7

    invoke-static {v8, v9, v10, v12}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_55

    .line 223
    invoke-direct {p0, v9, v4}, Lcom/eblannft/core/RemoteIdentity;->applyRecordToObj(Ljava/lang/Object;Lorg/json/JSONObject;)Z

    .line 224
    :cond_55
    const-string v9, "getUserFull"

    new-array v10, v6, [Ljava/lang/Class;

    sget-object v11, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v7

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    new-array v12, v6, [Ljava/lang/Object;

    aput-object v11, v12, v7

    invoke-static {v8, v9, v10, v12}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_7b

    .line 226
    invoke-direct {p0, v8, v4}, Lcom/eblannft/core/RemoteIdentity;->applyRecordToObj(Ljava/lang/Object;Lorg/json/JSONObject;)Z

    .line 227
    const-string v9, "user"

    invoke-static {v8, v9}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_7b

    if-eq v9, v8, :cond_7b

    .line 228
    invoke-direct {p0, v9, v4}, Lcom/eblannft/core/RemoteIdentity;->applyRecordToObj(Ljava/lang/Object;Lorg/json/JSONObject;)Z

    .line 230
    :cond_7b
    new-array v4, v6, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v4, v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v9, v6, [Ljava/lang/Object;

    aput-object v5, v9, v7

    invoke-static {v1, v0, v4, v9}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_90

    goto :goto_17

    .line 237
    :cond_90
    const-string v4, "UPDATE_MASK_EMOJI_STATUS"

    const/high16 v5, 0x80000

    invoke-static {v2, v4, v5}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    const-string v5, "UPDATE_MASK_NAME"

    const/4 v9, 0x2

    .line 238
    invoke-static {v2, v5, v9}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    or-int/2addr v2, v4

    .line 239
    const-string v4, "updateInterfaces"

    invoke-static {v1, v4, v7}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v2, v5, v7

    invoke-static {v0, v4, v5}, Lcom/eblannft/core/RemoteIdentity;->postNc(Ljava/lang/Object;I[Ljava/lang/Object;)V

    .line 240
    const-string v2, "userInfoDidLoad"

    invoke-static {v1, v2, v7}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_c8

    if-eqz v8, :cond_c8

    .line 241
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    new-array p2, v9, [Ljava/lang/Object;

    aput-object p1, p2, v7

    aput-object v8, p2, v6

    invoke-static {v0, v1, p2}, Lcom/eblannft/core/RemoteIdentity;->postNc(Ljava/lang/Object;I[Ljava/lang/Object;)V

    .line 242
    :cond_c8
    iget-wide p1, p0, Lcom/eblannft/core/RemoteIdentity;->announces:J

    const-wide/16 v0, 0x1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/eblannft/core/RemoteIdentity;->announces:J
    :try_end_cf
    .catchall {:try_start_1d .. :try_end_cf} :catchall_d1

    goto/16 :goto_17

    :catchall_d1
    move-exception p1

    .line 244
    :try_start_d2
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;
    :try_end_e5
    .catchall {:try_start_d2 .. :try_end_e5} :catchall_e7

    goto/16 :goto_17

    :catchall_e7
    move-exception p1

    .line 246
    iget-object p2, p0, Lcom/eblannft/core/RemoteIdentity;->inAnnounce:Ljava/lang/ThreadLocal;

    invoke-virtual {p2}, Ljava/lang/ThreadLocal;->remove()V

    .line 247
    throw p1
.end method

.method private applyNumberStrTo(Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 11

    const/4 v0, 0x0

    if-eqz p2, :cond_4b

    .line 492
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_4b

    .line 494
    :cond_a
    const-string v1, "phone"

    invoke-static {p1, v1, p2}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 496
    :try_start_10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v3

    array-length v4, v3

    :goto_19
    if-ge v0, v4, :cond_4a

    aget-object v5, v3, v0

    .line 497
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    const-class v7, Ljava/lang/String;

    if-eq v6, v7, :cond_26

    goto :goto_47

    .line 498
    :cond_26
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 499
    invoke-virtual {v6, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3c

    const-string v7, "number"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_47

    .line 500
    :cond_3c
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v5, p2}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5
    :try_end_44
    .catchall {:try_start_10 .. :try_end_44} :catchall_4a

    if-eqz v5, :cond_47

    const/4 v2, 0x1

    :cond_47
    :goto_47
    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    :catchall_4a
    :cond_4a
    return v2

    :cond_4b
    :goto_4b
    return v0
.end method

.method private applyRecordToObj(Ljava/lang/Object;Lorg/json/JSONObject;)Z
    .registers 10

    .line 288
    const-string v0, "wear_collectible_id"

    const-wide/16 v1, 0x0

    invoke-virtual {p2, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 289
    const-string v0, "wear_active"

    const/4 v5, 0x0

    invoke-virtual {p2, v0, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v6, 0x1

    if-eqz v0, :cond_32

    cmp-long v0, v3, v1

    if-lez v0, :cond_32

    .line 290
    const-string v0, "wear_status_data"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v3, v4, v0}, Lcom/eblannft/core/RemoteIdentity;->collectibleFor(JLorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 291
    const-string v1, "emoji_status"

    invoke-static {p1, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v0, :cond_32

    .line 292
    invoke-static {p1, v1, v0}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    const/4 v0, 0x1

    goto :goto_33

    :cond_32
    const/4 v0, 0x0

    .line 296
    :goto_33
    const-string v1, "username_state"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 297
    const-string v2, "tokens"

    const-string v3, "enabled"

    if-eqz v1, :cond_54

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_54

    .line 298
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v1, v5}, Lcom/eblannft/core/RemoteIdentity;->tokensOf(Lorg/json/JSONArray;Z)[Ljava/lang/String;

    move-result-object v1

    .line 299
    invoke-direct {p0, p1, v1}, Lcom/eblannft/core/RemoteIdentity;->applyUsernameTokensTo(Ljava/lang/Object;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_54

    const/4 v0, 0x1

    .line 302
    :cond_54
    const-string v1, "number_state"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_76

    .line 303
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_76

    .line 304
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v1, v6}, Lcom/eblannft/core/RemoteIdentity;->tokensOf(Lorg/json/JSONArray;Z)[Ljava/lang/String;

    move-result-object v1

    .line 305
    array-length v2, v1

    if-lez v2, :cond_76

    aget-object v1, v1, v5

    invoke-direct {p0, p1, v1}, Lcom/eblannft/core/RemoteIdentity;->applyNumberStrTo(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_76

    const/4 v0, 0x1

    .line 308
    :cond_76
    const-string v1, "rating_state"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_a3

    .line 309
    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_a3

    const-string v2, "value"

    invoke-virtual {v1, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    if-lez v3, :cond_a3

    .line 310
    invoke-virtual {v1, v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "level"

    invoke-virtual {v1, v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "next_goal"

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {p1, v2, v3, v1}, Lcom/eblannft/core/Rating;->apply(Ljava/lang/Object;III)Z

    move-result v1

    if-eqz v1, :cond_a3

    const/4 v0, 0x1

    .line 314
    :cond_a3
    invoke-static {p2}, Lcom/eblannft/core/SyncClient;->remoteGiftCount(Lorg/json/JSONObject;)I

    move-result p2

    if-lez p2, :cond_b0

    .line 315
    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/RemoteIdentity;->bumpStargiftsCount(Ljava/lang/Object;I)Z

    move-result p1

    if-eqz p1, :cond_b0

    return v6

    :cond_b0
    return v0
.end method

.method private applyUsernameTokensTo(Ljava/lang/Object;[Ljava/lang/String;)Z
    .registers 13

    const/4 v0, 0x0

    if-eqz p2, :cond_6e

    .line 425
    array-length v1, p2

    if-nez v1, :cond_7

    goto :goto_6e

    .line 427
    :cond_7
    const-string v1, "usernames"

    invoke-static {p1, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    if-nez v2, :cond_1e

    .line 429
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 430
    invoke-static {p1, v1, v4}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    move-object v2, v4

    const/4 v1, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v1, 0x0

    .line 432
    :goto_1f
    instance-of v4, v2, Ljava/util/List;

    if-eqz v4, :cond_35

    .line 434
    check-cast v2, Ljava/util/List;

    .line 435
    array-length v4, p2

    const/4 v5, 0x0

    :goto_27
    if-ge v5, v4, :cond_35

    aget-object v6, p2, v5

    invoke-direct {p0, v2, v6}, Lcom/eblannft/core/RemoteIdentity;->ensureUsernameInList(Ljava/util/List;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_32

    const/4 v1, 0x1

    :cond_32
    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_35
    const/4 v2, 0x2

    .line 437
    new-array v4, v2, [Ljava/lang/String;

    const-string v5, "active_usernames"

    aput-object v5, v4, v0

    const-string v5, "editable_usernames"

    aput-object v5, v4, v3

    const/4 v5, 0x0

    :goto_41
    if-ge v5, v2, :cond_62

    aget-object v6, v4, v5

    .line 438
    invoke-static {p1, v6}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 439
    instance-of v7, v6, Ljava/util/List;

    if-eqz v7, :cond_5f

    .line 441
    check-cast v6, Ljava/util/List;

    .line 442
    array-length v7, p2

    const/4 v8, 0x0

    :goto_51
    if-ge v8, v7, :cond_5f

    aget-object v9, p2, v8

    invoke-direct {p0, v6, v9}, Lcom/eblannft/core/RemoteIdentity;->ensureStringInList(Ljava/util/List;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5c

    const/4 v1, 0x1

    :cond_5c
    add-int/lit8 v8, v8, 0x1

    goto :goto_51

    :cond_5f
    add-int/lit8 v5, v5, 0x1

    goto :goto_41

    .line 445
    :cond_62
    const-string v2, "username"

    aget-object p2, p2, v0

    invoke-static {p1, v2, p2}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6d

    return v3

    :cond_6d
    return v1

    :cond_6e
    :goto_6e
    return v0
.end method

.method private buildCollectible(JLorg/json/JSONObject;)Ljava/lang/Object;
    .registers 16

    const/4 v0, 0x0

    .line 399
    :try_start_1
    const-string v1, "org.telegram.tgnet.TLRPC$TL_emojiStatusCollectible"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_e

    .line 400
    const-string p1, "no TL_emojiStatusCollectible"

    iput-object p1, p0, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    return-object v0

    .line 401
    :cond_e
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    .line 402
    const-string v2, "collectible_id"

    invoke-static {v1, v2, p1, p2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 403
    const-string p1, "until"

    const-wide/16 v2, 0x0

    invoke-static {v1, p1, v2, v3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    if-eqz p3, :cond_76

    const/4 p1, 0x6

    .line 405
    new-array p2, p1, [Ljava/lang/String;

    const-string v4, "center_color"

    const/4 v5, 0x0

    aput-object v4, p2, v5

    const-string v4, "edge_color"

    const/4 v6, 0x1

    aput-object v4, p2, v6

    const-string v4, "pattern_color"

    const/4 v7, 0x2

    aput-object v4, p2, v7

    const-string v4, "text_color"

    const/4 v8, 0x3

    aput-object v4, p2, v8

    const-string v4, "document_id"

    const/4 v8, 0x4

    aput-object v4, p2, v8

    const-string v4, "pattern_document_id"

    const/4 v8, 0x5

    aput-object v4, p2, v8

    const/4 v4, 0x0

    :goto_42
    if-ge v4, p1, :cond_54

    aget-object v8, p2, v4

    .line 407
    invoke-virtual {p3, v8, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    cmp-long v11, v9, v2

    if-eqz v11, :cond_51

    .line 408
    invoke-static {v1, v8, v9, v10}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    :cond_51
    add-int/lit8 v4, v4, 0x1

    goto :goto_42

    .line 410
    :cond_54
    new-array p1, v7, [Ljava/lang/String;

    const-string p2, "title"

    aput-object p2, p1, v5

    const-string p2, "slug"

    aput-object p2, p1, v6

    :goto_5e
    if-ge v5, v7, :cond_76

    aget-object p2, p1, v5

    .line 411
    const-string v2, ""

    invoke-virtual {p3, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_73

    .line 412
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_73

    invoke-static {v1, p2, v2}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_73
    .catchall {:try_start_1 .. :try_end_73} :catchall_77

    :cond_73
    add-int/lit8 v5, v5, 0x1

    goto :goto_5e

    :cond_76
    return-object v1

    :catchall_77
    move-exception p1

    .line 417
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "buildCollectible: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method private bumpStargiftsCount(Ljava/lang/Object;I)Z
    .registers 11

    const/4 v0, 0x0

    if-eqz p1, :cond_58

    if-gtz p2, :cond_6

    goto :goto_58

    .line 367
    :cond_6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 368
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "stargifts_count"

    invoke-static {v2, v3}, Lcom/eblannft/core/Refl;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v4, 0x1

    const-string v5, "stargiftsCount"

    if-nez v2, :cond_2e

    .line 369
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-static {v2, v5}, Lcom/eblannft/core/Refl;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    if-eqz v2, :cond_2c

    goto :goto_2e

    :cond_2c
    const/4 v2, 0x0

    goto :goto_2f

    :cond_2e
    :goto_2e
    const/4 v2, 0x1

    .line 370
    :goto_2f
    const-string v6, "userfull"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3a

    if-nez v2, :cond_3a

    return v0

    .line 371
    :cond_3a
    invoke-static {p1, v3}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {p1, v5}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    int-to-long v6, p2

    cmp-long p2, v6, v1

    if-gtz p2, :cond_4c

    return v0

    .line 374
    :cond_4c
    invoke-static {p1, v3, v6, v7}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result p2

    .line 375
    invoke-static {p1, v5, v6, v7}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_57

    return v4

    :cond_57
    return p2

    :cond_58
    :goto_58
    return v0
.end method

.method private collectibleFor(JLorg/json/JSONObject;)Ljava/lang/Object;
    .registers 7

    .line 388
    iget-object v0, p0, Lcom/eblannft/core/RemoteIdentity;->statusCache:Ljava/util/HashMap;

    monitor-enter v0

    .line 389
    :try_start_3
    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity;->statusCache:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 390
    monitor-exit v0

    return-object v1

    .line 391
    :cond_11
    invoke-direct {p0, p1, p2, p3}, Lcom/eblannft/core/RemoteIdentity;->buildCollectible(JLorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_20

    .line 392
    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity;->statusCache:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    :cond_20
    monitor-exit v0

    return-object p3

    :catchall_22
    move-exception p1

    .line 394
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw p1
.end method

.method private createTlUsername(Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    const/4 v0, 0x0

    .line 480
    :try_start_1
    const-string v1, "org.telegram.tgnet.TLRPC$TL_username"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_a

    return-object v0

    .line 482
    :cond_a
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    .line 483
    const-string v2, "username"

    invoke-static {v1, v2, p1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 484
    const-string p1, "active"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, p1, v2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 485
    const-string p1, "editable"

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, p1, v2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 486
    const-string p1, "flags"

    const-wide/16 v2, 0x2

    invoke-static {v1, p1, v2, v3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_29

    return-object v1

    :catchall_29
    return-object v0
.end method

.method private ensureStringInList(Ljava/util/List;Ljava/lang/String;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_2a

    .line 470
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_2a

    :cond_a
    const/4 v1, 0x0

    .line 471
    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_25

    .line 472
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_22

    .line 473
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_22

    return v0

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 475
    :cond_25
    :try_start_25
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_2a

    const/4 p1, 0x1

    return p1

    :catchall_2a
    :cond_2a
    :goto_2a
    return v0
.end method

.method private ensureUsernameInList(Ljava/util/List;Ljava/lang/String;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_54

    .line 450
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_54

    :cond_a
    const/4 v1, 0x0

    .line 451
    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_45

    .line 452
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_18

    goto :goto_42

    .line 454
    :cond_18
    const-string v3, "username"

    invoke-static {v2, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/eblannft/core/RemoteIdentity;->str(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/eblannft/core/Identity;->normalizeUsername(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 455
    invoke-virtual {v3, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_42

    .line 456
    const-string p1, "active"

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, p1, p2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 457
    const-string p1, "editable"

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2, p1, p2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 458
    const-string p1, "flags"

    const-wide/16 v3, 0x2

    invoke-static {v2, p1, v3, v4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    return v0

    :cond_42
    :goto_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 462
    :cond_45
    invoke-direct {p0, p2}, Lcom/eblannft/core/RemoteIdentity;->createTlUsername(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_50

    .line 464
    :try_start_4c
    invoke-interface {p1, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return v2

    .line 465
    :cond_50
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_53
    .catchall {:try_start_4c .. :try_end_53} :catchall_54

    return v2

    :catchall_54
    :cond_54
    :goto_54
    return v0
.end method

.method private static giftSig(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 8

    .line 354
    const-string v0, "gifts"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 355
    const-string v0, ""

    if-nez p0, :cond_b

    return-object v0

    .line 356
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 357
    :goto_11
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_41

    .line 358
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_3e

    .line 359
    const-string v4, "unique_id"

    const-wide/16 v5, 0x0

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x3a

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "slug"

    invoke-virtual {v3, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3e
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 361
    :cond_41
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static hasUserIdentity(Lorg/json/JSONObject;)Z
    .registers 8

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 260
    :cond_4
    const-string v1, "wear_active"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1a

    const-string v1, "wear_collectible_id"

    const-wide/16 v3, 0x0

    invoke-virtual {p0, v1, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v1, v5, v3

    if-lez v1, :cond_1a

    return v2

    .line 261
    :cond_1a
    const-string v1, "username_state"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 262
    const-string v3, "enabled"

    if-eqz v1, :cond_2b

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2b

    return v2

    .line 263
    :cond_2b
    const-string v1, "number_state"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_3a

    .line 264
    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3a

    return v2

    .line 265
    :cond_3a
    const-string v1, "rating_state"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_51

    .line 266
    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_51

    const-string v1, "value"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    if-lez p0, :cond_51

    return v2

    :cond_51
    return v0
.end method

.method private static identitySig(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 8

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 273
    const-string v1, "wear_active"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-wide/16 v3, 0x0

    if-eqz v1, :cond_16

    const-string v1, "wear_collectible_id"

    invoke-virtual {p0, v1, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    :cond_16
    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0x7c

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 274
    const-string v1, "username_state"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 275
    const-string v4, "tokens"

    const-string v5, "enabled"

    if-eqz v1, :cond_38

    invoke-virtual {v1, v5, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_38

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 276
    :cond_38
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 277
    const-string v1, "number_state"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_50

    .line 278
    invoke-virtual {v1, v5, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_50

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 279
    :cond_50
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 280
    const-string v1, "rating_state"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_6a

    .line 281
    invoke-virtual {p0, v5, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6a

    const-string v1, "value"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 282
    :cond_6a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private maybeAnnounce(JLorg/json/JSONObject;Z)V
    .registers 13

    .line 172
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity;->inAnnounce:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_15

    .line 173
    :cond_f
    invoke-static {p3}, Lcom/eblannft/core/RemoteIdentity;->hasUserIdentity(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_16

    :goto_15
    return-void

    .line 174
    :cond_16
    invoke-static {p3}, Lcom/eblannft/core/RemoteIdentity;->identitySig(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p3

    .line 175
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 176
    iget-object v2, p0, Lcom/eblannft/core/RemoteIdentity;->announceSig:Ljava/util/HashMap;

    monitor-enter v2

    const/4 v3, 0x0

    if-eqz p4, :cond_4d

    .line 183
    :try_start_24
    iget-object p4, p0, Lcom/eblannft/core/RemoteIdentity;->lastFullMs:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {p4, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Long;

    if-eqz p4, :cond_3e

    .line 184
    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    sub-long v4, v0, v4

    const-wide/16 v6, 0x1388

    cmp-long p4, v4, v6

    if-lez p4, :cond_40

    :cond_3e
    const/4 p4, 0x1

    const/4 v3, 0x1

    .line 185
    :cond_40
    iget-object p4, p0, Lcom/eblannft/core/RemoteIdentity;->lastFullMs:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {p4, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    :cond_4d
    iget-object p4, p0, Lcom/eblannft/core/RemoteIdentity;->announceSig:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {p4, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez v3, :cond_61

    if-eqz p4, :cond_61

    .line 188
    monitor-exit v2

    return-void

    .line 189
    :cond_61
    iget-object p4, p0, Lcom/eblannft/core/RemoteIdentity;->announceMs:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Long;

    if-eqz p4, :cond_7d

    .line 190
    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long v3, v0, v3

    const-wide/16 v5, 0x5dc

    cmp-long p4, v3, v5

    if-gez p4, :cond_7d

    monitor-exit v2

    return-void

    .line 191
    :cond_7d
    iget-object p4, p0, Lcom/eblannft/core/RemoteIdentity;->announceSig:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p4, v3, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    iget-object p3, p0, Lcom/eblannft/core/RemoteIdentity;->announceMs:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p3, p4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    monitor-exit v2
    :try_end_94
    .catchall {:try_start_24 .. :try_end_94} :catchall_9a

    const-wide/16 p3, 0x2bc

    .line 197
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/eblannft/core/RemoteIdentity;->scheduleAnnounce(JJ)V

    return-void

    :catchall_9a
    move-exception p1

    .line 193
    :try_start_9b
    monitor-exit v2
    :try_end_9c
    .catchall {:try_start_9b .. :try_end_9c} :catchall_9a

    throw p1
.end method

.method private maybeInvalidateForeignGifts(JLorg/json/JSONObject;)V
    .registers 8

    .line 321
    invoke-static {p3}, Lcom/eblannft/core/SyncClient;->remoteGiftCount(Lorg/json/JSONObject;)I

    move-result v0

    if-gtz v0, :cond_7

    return-void

    .line 322
    :cond_7
    invoke-static {p3}, Lcom/eblannft/core/RemoteIdentity;->giftSig(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p3

    .line 323
    iget-object v0, p0, Lcom/eblannft/core/RemoteIdentity;->invalSig:Ljava/util/HashMap;

    monitor-enter v0

    .line 324
    :try_start_e
    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity;->invalSig:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    monitor-exit v0

    return-void

    .line 325
    :cond_20
    iget-object v1, p0, Lcom/eblannft/core/RemoteIdentity;->invalSig:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 326
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_e .. :try_end_2a} :catchall_66

    .line 327
    new-instance p3, Lcom/eblannft/core/RemoteIdentity$3;

    invoke-direct {p3, p0, p1, p2}, Lcom/eblannft/core/RemoteIdentity$3;-><init>(Lcom/eblannft/core/RemoteIdentity;J)V

    .line 348
    :try_start_2f
    const-string p1, "org.telegram.messenger.AndroidUtilities"

    invoke-static {p1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_4b

    const-string p1, "org.telegram.messenger.AndroidUtilities"

    const-string p2, "runOnUIThread"

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/Runnable;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p3, v0, v3

    invoke-static {p1, p2, v1, v0}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 349
    :cond_4b
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V
    :try_end_4e
    .catchall {:try_start_2f .. :try_end_4e} :catchall_4f

    return-void

    :catchall_4f
    move-exception p1

    .line 350
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "finvalSetup: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    return-void

    :catchall_66
    move-exception p1

    .line 326
    :try_start_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    throw p1
.end method

.method private static postNc(Ljava/lang/Object;I[Ljava/lang/Object;)V
    .registers 8

    if-gtz p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x2

    .line 252
    new-array v1, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-class v2, [Ljava/lang/Object;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 253
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    aput-object p2, v0, v4

    .line 252
    const-string p1, "postNotificationName"

    invoke-static {p0, p1, v1, v0}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private scheduleAnnounce(JJ)V
    .registers 11

    .line 201
    const-string v0, "org.telegram.messenger.AndroidUtilities"

    new-instance v1, Lcom/eblannft/core/RemoteIdentity$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/eblannft/core/RemoteIdentity$2;-><init>(Lcom/eblannft/core/RemoteIdentity;J)V

    .line 205
    :try_start_7
    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_2a

    .line 206
    const-string p1, "runOnUIThread"

    const/4 p2, 0x2

    new-array v2, p2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/Runnable;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    .line 207
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    new-array p2, p2, [Ljava/lang/Object;

    aput-object v1, p2, v4

    aput-object p3, p2, v5

    .line 206
    invoke-static {v0, p1, v2, p2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 208
    :cond_2a
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_2e

    return-void

    :catchall_2e
    move-exception p1

    .line 209
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "announceSetup: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    return-void
.end method

.method private static str(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    if-nez p0, :cond_5

    .line 520
    const-string p0, ""

    return-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static tokensOf(Lorg/json/JSONArray;Z)[Ljava/lang/String;
    .registers 7

    .line 509
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    if-nez p0, :cond_b

    .line 510
    new-array p0, v1, [Ljava/lang/String;

    return-object p0

    :cond_b
    const/4 v2, 0x0

    .line 511
    :goto_c
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_36

    .line 512
    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz p1, :cond_1f

    .line 513
    invoke-static {v3}, Lcom/eblannft/core/Identity;->normalizeNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_23

    :cond_1f
    invoke-static {v3}, Lcom/eblannft/core/Identity;->normalizeUsername(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 514
    :goto_23
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_33

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_30

    goto :goto_33

    .line 515
    :cond_30
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_33
    :goto_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 517
    :cond_36
    new-array p0, v1, [Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private uidOf(Ljava/lang/Object;)J
    .registers 8

    .line 380
    const-string v0, "id"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_d

    return-wide v1

    .line 382
    :cond_d
    const-string v1, "user"

    invoke-static {p1, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1e

    .line 383
    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v0

    cmp-long p1, v0, v3

    if-lez p1, :cond_1e

    return-wide v0

    :cond_1e
    return-wide v3
.end method


# virtual methods
.method maybeApply(Ljava/lang/Object;Z)V
    .registers 23

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    if-eqz v0, :cond_cd

    .line 83
    iget-object v2, v1, Lcom/eblannft/core/RemoteIdentity;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v2, :cond_c

    goto/16 :goto_cd

    .line 84
    :cond_c
    invoke-direct/range {p0 .. p1}, Lcom/eblannft/core/RemoteIdentity;->uidOf(Ljava/lang/Object;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_cd

    .line 85
    iget-wide v6, v1, Lcom/eblannft/core/RemoteIdentity;->myId:J

    cmp-long v8, v2, v6

    if-nez v8, :cond_1e

    goto/16 :goto_cd

    .line 86
    :cond_1e
    iget-wide v6, v1, Lcom/eblannft/core/RemoteIdentity;->applies:J

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    iput-wide v6, v1, Lcom/eblannft/core/RemoteIdentity;->applies:J

    if-eqz p2, :cond_2c

    .line 88
    :try_start_27
    iget-object v6, v1, Lcom/eblannft/core/RemoteIdentity;->sync:Lcom/eblannft/core/SyncClient;

    invoke-virtual {v6, v2, v3}, Lcom/eblannft/core/SyncClient;->requestRemoteState(J)V

    .line 89
    :cond_2c
    iget-object v6, v1, Lcom/eblannft/core/RemoteIdentity;->sync:Lcom/eblannft/core/SyncClient;

    invoke-virtual {v6, v2, v3}, Lcom/eblannft/core/SyncClient;->getCachedRecord(J)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_36

    goto/16 :goto_cd

    .line 92
    :cond_36
    const-string v7, "updated_at"

    invoke-virtual {v6, v7, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 93
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 95
    iget-object v7, v1, Lcom/eblannft/core/RemoteIdentity;->applyState:Ljava/util/WeakHashMap;

    monitor-enter v7
    :try_end_43
    .catchall {:try_start_27 .. :try_end_43} :catchall_b7

    .line 96
    :try_start_43
    iget-object v12, v1, Lcom/eblannft/core/RemoteIdentity;->applyState:Ljava/util/WeakHashMap;

    invoke-virtual {v12, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [J

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eqz v12, :cond_58

    .line 97
    aget-wide v15, v12, v13

    cmp-long v17, v15, v4

    if-eqz v17, :cond_56

    goto :goto_58

    :cond_56
    const/4 v15, 0x0

    goto :goto_59

    :cond_58
    :goto_58
    const/4 v15, 0x1

    :goto_59
    if-eqz v12, :cond_68

    .line 98
    aget-wide v16, v12, v14

    sub-long v16, v10, v16

    const-wide/16 v18, 0x1388

    cmp-long v12, v16, v18

    if-lez v12, :cond_66

    goto :goto_68

    :cond_66
    const/4 v12, 0x0

    goto :goto_69

    :cond_68
    :goto_68
    const/4 v12, 0x1

    :goto_69
    if-nez v15, :cond_71

    if-eqz v12, :cond_6e

    goto :goto_71

    :cond_6e
    move-wide/from16 v16, v8

    goto :goto_7f

    :cond_71
    :goto_71
    move-wide/from16 v16, v8

    .line 99
    iget-object v8, v1, Lcom/eblannft/core/RemoteIdentity;->applyState:Ljava/util/WeakHashMap;

    const/4 v9, 0x2

    new-array v9, v9, [J

    aput-wide v4, v9, v13

    aput-wide v10, v9, v14

    invoke-virtual {v8, v0, v9}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    :goto_7f
    monitor-exit v7
    :try_end_80
    .catchall {:try_start_43 .. :try_end_80} :catchall_b4

    if-nez v15, :cond_84

    if-eqz v12, :cond_a9

    .line 105
    :cond_84
    :try_start_84
    invoke-direct {v1, v0, v6}, Lcom/eblannft/core/RemoteIdentity;->applyRecordToObj(Ljava/lang/Object;Lorg/json/JSONObject;)Z

    move-result v4

    .line 106
    const-string v5, "user"

    invoke-static {v0, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_a1

    if-eq v5, v0, :cond_a1

    .line 107
    invoke-direct {v1, v5}, Lcom/eblannft/core/RemoteIdentity;->uidOf(Ljava/lang/Object;)J

    move-result-wide v7

    cmp-long v0, v7, v2

    if-nez v0, :cond_a1

    .line 108
    invoke-direct {v1, v5, v6}, Lcom/eblannft/core/RemoteIdentity;->applyRecordToObj(Ljava/lang/Object;Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_a1

    const/4 v4, 0x1

    :cond_a1
    if-eqz v4, :cond_a9

    .line 110
    iget-wide v4, v1, Lcom/eblannft/core/RemoteIdentity;->hits:J

    add-long v4, v4, v16

    iput-wide v4, v1, Lcom/eblannft/core/RemoteIdentity;->hits:J

    :cond_a9
    if-eqz v15, :cond_ae

    .line 113
    invoke-direct {v1, v2, v3, v6}, Lcom/eblannft/core/RemoteIdentity;->maybeInvalidateForeignGifts(JLorg/json/JSONObject;)V

    :cond_ae
    if-eqz p2, :cond_cd

    .line 116
    invoke-direct {v1, v2, v3, v6, v14}, Lcom/eblannft/core/RemoteIdentity;->maybeAnnounce(JLorg/json/JSONObject;Z)V
    :try_end_b3
    .catchall {:try_start_84 .. :try_end_b3} :catchall_b7

    return-void

    :catchall_b4
    move-exception v0

    .line 100
    :try_start_b5
    monitor-exit v7
    :try_end_b6
    .catchall {:try_start_b5 .. :try_end_b6} :catchall_b4

    :try_start_b6
    throw v0
    :try_end_b7
    .catchall {:try_start_b6 .. :try_end_b7} :catchall_b7

    :catchall_b7
    move-exception v0

    .line 118
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "maybeApply: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    :cond_cd
    :goto_cd
    return-void
.end method

.method onRecordPulled(JLorg/json/JSONObject;)V
    .registers 8

    .line 129
    const-string v0, "org.telegram.messenger.AndroidUtilities"

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-lez v3, :cond_48

    iget-wide v1, p0, Lcom/eblannft/core/RemoteIdentity;->myId:J

    cmp-long v3, p1, v1

    if-eqz v3, :cond_48

    if-nez p3, :cond_11

    goto :goto_48

    .line 130
    :cond_11
    new-instance v1, Lcom/eblannft/core/RemoteIdentity$1;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/eblannft/core/RemoteIdentity$1;-><init>(Lcom/eblannft/core/RemoteIdentity;Lorg/json/JSONObject;J)V

    .line 164
    :try_start_16
    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_2e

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

    .line 165
    :cond_2e
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_31
    .catchall {:try_start_16 .. :try_end_31} :catchall_32

    return-void

    :catchall_32
    move-exception p1

    .line 166
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onRecordDispatch: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    :cond_48
    :goto_48
    return-void
.end method

.method poll()Ljava/lang/String;
    .registers 10

    .line 523
    iget-wide v0, p0, Lcom/eblannft/core/RemoteIdentity;->applies:J

    iget-wide v2, p0, Lcom/eblannft/core/RemoteIdentity;->hits:J

    iget-wide v4, p0, Lcom/eblannft/core/RemoteIdentity;->foreignInvalidations:J

    .line 524
    iget-object v6, p0, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_11

    const-string v6, ""

    goto :goto_22

    :cond_11
    iget-object v6, p0, Lcom/eblannft/core/RemoteIdentity;->lastError:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, " err="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_22
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "applies="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hits="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " finval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
