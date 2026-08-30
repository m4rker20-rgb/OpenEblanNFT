.class public Lcom/eblannft/core/Store;
.super Ljava/lang/Object;
.source "Store.java"


# static fields
.field private static final DELETED_GIFT_IDS:Ljava/lang/String; = "deleted_gift_ids"

.field private static final GIFT_BOOL_KEYS:[Ljava/lang/String;

.field private static final GIFT_CFG_KEYS:[Ljava/lang/String;

.field private static final GIFT_DELETION_EPOCH:Ljava/lang/String; = "gift_deletion_epoch"

.field private static final GIFT_INT_KEYS:[Ljava/lang/String;

.field private static final GIFT_STR_KEYS:[Ljava/lang/String;


# instance fields
.field private final cacheFile:Ljava/io/File;

.field private final dataDir:Ljava/lang/String;

.field private loadedFromDisk:Z

.field private root:Lorg/json/JSONObject;

.field private final uid:J

.field private volatile writeBlocked:Z

.field private volatile writeVersion:J


# direct methods
.method static constructor <clinit>()V
    .registers 14

    const/16 v0, 0xb

    .line 830
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "title"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "slug"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "key"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "gift_kind"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "source_gift_kind"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "custom_from"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    const-string v2, "custom_from_name"

    const/4 v9, 0x6

    aput-object v2, v1, v9

    const-string v2, "custom_from_username"

    const/4 v10, 0x7

    aput-object v2, v1, v10

    const-string v2, "custom_date"

    const/16 v11, 0x8

    aput-object v2, v1, v11

    const-string v2, "custom_comment"

    const/16 v12, 0x9

    aput-object v2, v1, v12

    const-string v2, "ton_address"

    const/16 v13, 0xa

    aput-object v2, v1, v13

    sput-object v1, Lcom/eblannft/core/Store;->GIFT_STR_KEYS:[Ljava/lang/String;

    const/16 v1, 0xc

    .line 833
    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "num"

    aput-object v2, v1, v3

    const-string v2, "base_gift_id"

    aput-object v2, v1, v4

    const-string v2, "unique_id"

    aput-object v2, v1, v5

    const-string v2, "saved_id"

    aput-object v2, v1, v6

    const-string v2, "standard_price_stars"

    aput-object v2, v1, v7

    const-string v2, "avail_total"

    aput-object v2, v1, v8

    const-string v2, "avail_issued"

    aput-object v2, v1, v9

    const-string v2, "limit_total"

    aput-object v2, v1, v10

    const-string v2, "order_hint"

    aput-object v2, v1, v11

    const-string v2, "updated_at"

    aput-object v2, v1, v12

    const-string v2, "created_at"

    aput-object v2, v1, v13

    const-string v2, "custom_date_ts"

    aput-object v2, v1, v0

    sput-object v1, Lcom/eblannft/core/Store;->GIFT_INT_KEYS:[Ljava/lang/String;

    .line 837
    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "inject"

    aput-object v1, v0, v3

    const-string v1, "limited_flag"

    aput-object v1, v0, v4

    const-string v1, "pinned_override"

    aput-object v1, v0, v5

    const-string v1, "hidden_override"

    aput-object v1, v0, v6

    const-string v1, "official_import"

    aput-object v1, v0, v7

    const-string v1, "local_only"

    aput-object v1, v0, v8

    const-string v1, "crafted"

    aput-object v1, v0, v9

    sput-object v0, Lcom/eblannft/core/Store;->GIFT_BOOL_KEYS:[Ljava/lang/String;

    .line 840
    new-array v0, v12, [Ljava/lang/String;

    const-string v1, "wear_status_data"

    aput-object v1, v0, v3

    const-string v1, "build_config"

    aput-object v1, v0, v4

    const-string v1, "identity_config"

    aput-object v1, v0, v5

    const-string v1, "value_config"

    aput-object v1, v0, v6

    const-string v1, "gift_stars_config"

    aput-object v1, v0, v7

    const-string v1, "ton_display_config"

    aput-object v1, v0, v8

    const-string v1, "local_upgrade_state"

    aput-object v1, v0, v9

    const-string v1, "legacy_meta"

    aput-object v1, v0, v10

    const-string v1, "resale_config"

    aput-object v1, v0, v11

    sput-object v0, Lcom/eblannft/core/Store;->GIFT_CFG_KEYS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;J)V
    .registers 7

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/eblannft/core/Store;->loadedFromDisk:Z

    .line 35
    iput-boolean v0, p0, Lcom/eblannft/core/Store;->writeBlocked:Z

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/eblannft/core/Store;->writeVersion:J

    .line 43
    iput-object p1, p0, Lcom/eblannft/core/Store;->dataDir:Ljava/lang/String;

    .line 44
    iput-wide p2, p0, Lcom/eblannft/core/Store;->uid:J

    cmp-long v2, p2, v0

    if-lez v2, :cond_31

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "stolen_cache_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ".json"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_33

    :cond_31
    const-string p2, "stolen_cache.json"

    .line 46
    :goto_33
    new-instance p3, Ljava/io/File;

    invoke-direct {p3, p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    return-void
.end method

.method private static addUnique(Ljava/util/ArrayList;Ljava/util/HashSet;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p2, :cond_16

    .line 279
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_16

    .line 280
    :cond_9
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 281
    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_16
    :goto_16
    return-void
.end method

.method private anyDataFileExists()Z
    .registers 9

    const/4 v0, 0x0

    .line 87
    :try_start_1
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".bak"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 88
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 89
    iget-object v3, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    const-wide/16 v4, 0x2

    if-eqz v3, :cond_51

    iget-object v3, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v3, v6, v4

    if-gtz v3, :cond_6d

    .line 90
    :cond_51
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_5f

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v1, v6, v4

    if-gtz v1, :cond_6d

    .line 91
    :cond_5f
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6e

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v1
    :try_end_69
    .catchall {:try_start_1 .. :try_end_69} :catchall_6e

    cmp-long v3, v1, v4

    if-lez v3, :cond_6e

    :cond_6d
    const/4 v0, 0x1

    :catchall_6e
    :cond_6e
    return v0
.end method

.method private appendDeletedIds(Ljava/util/Set;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 497
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 498
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "deleted_gift_ids"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const-wide/16 v3, 0x0

    if-eqz v1, :cond_2a

    const/4 v5, 0x0

    .line 499
    :goto_12
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_2a

    .line 500
    invoke-static {v1, v5}, Lcom/eblannft/core/Store;->arrayLong(Lorg/json/JSONArray;I)J

    move-result-wide v6

    cmp-long v8, v6, v3

    if-lez v8, :cond_27

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_27
    add-int/lit8 v5, v5, 0x1

    goto :goto_12

    :cond_2a
    if-eqz p1, :cond_2f

    .line 502
    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 503
    :cond_2f
    :goto_2f
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I

    move-result p1

    const/16 v1, 0x200

    if-le p1, v1, :cond_43

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_2f

    .line 504
    :cond_43
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 505
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4c
    :goto_4c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    if-eqz v1, :cond_4c

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-lez v7, :cond_4c

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4c

    .line 506
    :cond_6e
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void
.end method

.method private static arrayLong(Lorg/json/JSONArray;I)J
    .registers 2

    .line 184
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p0

    .line 185
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_f

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    return-wide p0

    :cond_f
    if-eqz p0, :cond_1a

    .line 186
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1a

    return-wide p0

    :catchall_1a
    :cond_1a
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method private buildSyncGifts(J)Lorg/json/JSONArray;
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 846
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 847
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "gift_library"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_11

    goto/16 :goto_e0

    :cond_11
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 850
    :goto_14
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_e0

    .line 851
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_22

    goto/16 :goto_dc

    .line 853
    :cond_22
    const-string v6, "b64"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_32

    .line 854
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_38

    :cond_32
    const-string v8, "payload_b64"

    invoke-virtual {v5, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_38
    if-eqz v8, :cond_dc

    .line 855
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x10

    if-ge v9, v10, :cond_44

    goto/16 :goto_dc

    .line 859
    :cond_44
    const-string v9, "identity_config"

    invoke-virtual {v5, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    const-wide/16 v10, 0x0

    if-eqz v9, :cond_55

    .line 860
    const-string v12, "to_user_id"

    invoke-virtual {v9, v12, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    goto :goto_56

    :cond_55
    move-wide v12, v10

    :goto_56
    cmp-long v9, p1, v10

    if-lez v9, :cond_64

    cmp-long v9, v12, v10

    if-lez v9, :cond_64

    cmp-long v9, v12, p1

    if-eqz v9, :cond_64

    goto/16 :goto_dc

    .line 863
    :cond_64
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 864
    invoke-virtual {v9, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 865
    sget-object v6, Lcom/eblannft/core/Store;->GIFT_STR_KEYS:[Ljava/lang/String;

    array-length v8, v6

    const/4 v10, 0x0

    :goto_70
    if-ge v10, v8, :cond_86

    aget-object v11, v6, v10

    .line 866
    invoke-virtual {v5, v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_83

    .line 867
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_83

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_83
    add-int/lit8 v10, v10, 0x1

    goto :goto_70

    .line 869
    :cond_86
    sget-object v6, Lcom/eblannft/core/Store;->GIFT_INT_KEYS:[Ljava/lang/String;

    array-length v7, v6

    const/4 v8, 0x0

    :goto_8a
    if-ge v8, v7, :cond_a2

    aget-object v10, v6, v8

    .line 870
    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .line 871
    instance-of v12, v11, Ljava/lang/Number;

    if-eqz v12, :cond_9f

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    invoke-virtual {v9, v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_9f
    add-int/lit8 v8, v8, 0x1

    goto :goto_8a

    .line 873
    :cond_a2
    sget-object v6, Lcom/eblannft/core/Store;->GIFT_BOOL_KEYS:[Ljava/lang/String;

    array-length v7, v6

    const/4 v8, 0x0

    :goto_a6
    if-ge v8, v7, :cond_ba

    aget-object v10, v6, v8

    .line 874
    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_b7

    invoke-virtual {v5, v10, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_b7
    add-int/lit8 v8, v8, 0x1

    goto :goto_a6

    .line 876
    :cond_ba
    sget-object v6, Lcom/eblannft/core/Store;->GIFT_CFG_KEYS:[Ljava/lang/String;

    array-length v7, v6

    const/4 v8, 0x0

    :goto_be
    if-ge v8, v7, :cond_d2

    aget-object v10, v6, v8

    .line 877
    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    if-eqz v11, :cond_cf

    .line 878
    invoke-static {v11}, Lcom/eblannft/core/Store;->scalarCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_cf
    add-int/lit8 v8, v8, 0x1

    goto :goto_be

    .line 880
    :cond_d2
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v4, v4, 0x1

    const/16 v5, 0x40

    if-lt v4, v5, :cond_dc

    goto :goto_e0

    :cond_dc
    :goto_dc
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_14

    :cond_e0
    :goto_e0
    return-object v0
.end method

.method private clearDeletedIdsForEntry(Lorg/json/JSONObject;)V
    .registers 14

    if-nez p1, :cond_3

    goto :goto_50

    .line 512
    :cond_3
    const-string v0, "saved_id"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 513
    const-string v0, "unique_id"

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long p1, v3, v1

    if-gtz p1, :cond_1a

    cmp-long p1, v5, v1

    if-gtz p1, :cond_1a

    goto :goto_50

    .line 515
    :cond_1a
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v0, "deleted_gift_ids"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_25

    goto :goto_50

    .line 517
    :cond_25
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    const/4 v8, 0x0

    .line 518
    :goto_2b
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_4b

    .line 519
    invoke-static {p1, v8}, Lcom/eblannft/core/Store;->arrayLong(Lorg/json/JSONArray;I)J

    move-result-wide v9

    cmp-long v11, v9, v1

    if-lez v11, :cond_48

    cmp-long v11, v9, v3

    if-eqz v11, :cond_48

    cmp-long v11, v9, v5

    if-eqz v11, :cond_48

    .line 520
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_48
    add-int/lit8 v8, v8, 0x1

    goto :goto_2b

    .line 522
    :cond_4b
    :try_start_4b
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    invoke-virtual {p1, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_50
    .catchall {:try_start_4b .. :try_end_50} :catchall_50

    :catchall_50
    :goto_50
    return-void
.end method

.method private collect(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .registers 9

    .line 268
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 269
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 270
    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v2, 0x0

    .line 271
    const-string v3, ""

    if-eqz p1, :cond_26

    const/4 v4, 0x0

    .line 272
    :goto_16
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_26

    invoke-virtual {p1, v4, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v1, v5}, Lcom/eblannft/core/Store;->addUnique(Ljava/util/ArrayList;Ljava/util/HashSet;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_16

    .line 274
    :cond_26
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    invoke-virtual {p1, p2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/eblannft/core/Store;->addUnique(Ljava/util/ArrayList;Ljava/util/HashSet;Ljava/lang/String;)V

    .line 275
    new-array p1, v2, [Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1
.end method

.method private static collectDeletedIds(Lorg/json/JSONObject;Ljava/util/Set;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_29

    if-nez p1, :cond_5

    goto :goto_29

    .line 166
    :cond_5
    const-string v0, "deleted_gift_ids"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_e

    goto :goto_29

    :cond_e
    const/4 v0, 0x0

    .line 168
    :goto_f
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 169
    invoke-static {p0, v0}, Lcom/eblannft/core/Store;->arrayLong(Lorg/json/JSONArray;I)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_26

    .line 170
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_29
    :goto_29
    return-void
.end method

.method private static filterDeletedGifts(Lorg/json/JSONObject;Ljava/util/Set;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_35

    if-eqz p1, :cond_35

    .line 192
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_35

    .line 193
    :cond_b
    const-string v0, "gift_library"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-nez v1, :cond_14

    goto :goto_35

    .line 195
    :cond_14
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const/4 v3, 0x0

    .line 196
    :goto_1a
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_32

    .line 197
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_2f

    .line 198
    invoke-static {v4, p1}, Lcom/eblannft/core/Store;->giftMatchesIds(Lorg/json/JSONObject;Ljava/util/Set;)Z

    move-result v5

    if-nez v5, :cond_2f

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2f
    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    .line 200
    :cond_32
    :try_start_32
    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_35

    :catchall_35
    :cond_35
    :goto_35
    return-void
.end method

.method private static firstToken(Lorg/json/JSONArray;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 732
    const-string v0, ""

    if-eqz p0, :cond_19

    :try_start_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_19

    const/4 v1, 0x0

    .line 733
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_19

    .line 734
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_18

    if-nez v1, :cond_19

    return-object p0

    :catchall_18
    nop

    :cond_19
    if-eqz p1, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object p1, v0

    :goto_1d
    return-object p1
.end method

.method private static giftMatchesIds(Lorg/json/JSONObject;Ljava/util/Set;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_38

    if-eqz p1, :cond_38

    .line 175
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_38

    .line 176
    :cond_c
    const-string v1, "saved_id"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 177
    const-string v1, "unique_id"

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long p0, v4, v2

    if-lez p0, :cond_28

    .line 178
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_36

    :cond_28
    cmp-long p0, v6, v2

    if-lez p0, :cond_38

    .line 179
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_38

    :cond_36
    const/4 p0, 0x1

    return p0

    :cond_38
    :goto_38
    return v0
.end method

.method public static inspect(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    .line 947
    const-string v0, "("

    .line 0
    const-string v1, "gifts="

    .line 947
    :try_start_4
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 948
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_bb

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_17

    goto/16 :goto_bb

    .line 949
    :cond_17
    new-instance p0, Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/eblannft/core/Store;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 950
    const-string v2, "gift_library"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 951
    const-string v3, "nft_usernames"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 952
    const-string v4, "nft_numbers"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v2, :cond_37

    const/4 v2, 0x0

    goto :goto_3b

    .line 953
    :cond_37
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    :goto_3b
    const-string v6, "wear_active"

    .line 954
    invoke-virtual {p0, v6, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const-string v7, "nft_username_enabled"

    .line 955
    invoke-virtual {p0, v7, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v3, :cond_4b

    const/4 v3, 0x0

    goto :goto_4f

    .line 956
    :cond_4b
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    :goto_4f
    const-string v8, "nft_number_enabled"

    .line 957
    invoke-virtual {p0, v8, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-nez v4, :cond_59

    const/4 v4, 0x0

    goto :goto_5d

    .line 958
    :cond_59
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v4

    :goto_5d
    const-string v9, "local_rating_value"

    .line 959
    invoke-virtual {p0, v9, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v9, "cache_user_id"

    const-wide/16 v10, 0x0

    .line 960
    invoke-virtual {p0, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " wear="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " username="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ") number="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ") rating="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " cache_uid="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 948
    :cond_bb
    :goto_bb
    const-string p0, "missing"
    :try_end_bd
    .catchall {:try_start_4 .. :try_end_bd} :catchall_be

    return-object p0

    :catchall_be
    move-exception p0

    .line 962
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "inspect FAIL: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static putIfObj(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 3

    if-eqz p2, :cond_5

    .line 727
    :try_start_2
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_5

    :catchall_5
    :cond_5
    return-void
.end method

.method private readBestEffort()Ljava/lang/String;
    .registers 11

    .line 120
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".bak"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 121
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 122
    new-array v3, v2, [Ljava/io/File;

    iget-object v4, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const/4 v4, 0x1

    aput-object v0, v3, v4

    const/4 v0, 0x2

    aput-object v1, v3, v0

    .line 123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 124
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 125
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    const/4 v6, 0x0

    :goto_5a
    if-ge v6, v2, :cond_8f

    .line 129
    aget-object v7, v3, v6

    if-eqz v7, :cond_8c

    .line 131
    :try_start_60
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_8c

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_6d

    goto :goto_8c

    .line 132
    :cond_6d
    invoke-static {v7}, Lcom/eblannft/core/Store;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_8c

    .line 133
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_7e

    goto :goto_8c

    .line 134
    :cond_7e
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 135
    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    invoke-static {v9, v4}, Lcom/eblannft/core/Store;->collectDeletedIds(Lorg/json/JSONObject;Ljava/util/Set;)V
    :try_end_8c
    .catchall {:try_start_60 .. :try_end_8c} :catchall_8c

    :catchall_8c
    :cond_8c
    :goto_8c
    add-int/lit8 v6, v6, 0x1

    goto :goto_5a

    :cond_8f
    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v3, v2

    const/4 v5, -0x1

    const/4 v6, 0x0

    .line 143
    :goto_94
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_b8

    .line 145
    :try_start_9a
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/json/JSONObject;

    .line 146
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/io/File;

    .line 147
    invoke-static {v7, v4}, Lcom/eblannft/core/Store;->filterDeletedGifts(Lorg/json/JSONObject;Ljava/util/Set;)V

    .line 148
    invoke-static {v7}, Lcom/eblannft/core/Store;->richness(Lorg/json/JSONObject;)I

    move-result v9
    :try_end_ad
    .catchall {:try_start_9a .. :try_end_ad} :catchall_b5

    if-le v9, v5, :cond_b5

    .line 149
    :try_start_af
    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_b3
    .catchall {:try_start_af .. :try_end_b3} :catchall_b4

    move-object v3, v8

    :catchall_b4
    move v5, v9

    :catchall_b5
    :cond_b5
    add-int/lit8 v6, v6, 0x1

    goto :goto_94

    :cond_b8
    if-eqz v2, :cond_ea

    if-eqz v3, :cond_ea

    .line 152
    iget-object v0, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v3, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ea

    .line 156
    :try_start_c4
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".promo"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 157
    invoke-static {v0, v2}, Lcom/eblannft/core/Store;->writeFile(Ljava/io/File;Ljava/lang/String;)V

    .line 158
    iget-object v1, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_ea
    .catchall {:try_start_c4 .. :try_end_ea} :catchall_ea

    :catchall_ea
    :cond_ea
    return-object v2
.end method

.method private static readFile(Ljava/io/File;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1048
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 1050
    :try_start_5
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 1051
    new-array v1, v1, [B

    .line 1053
    :goto_e
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1a

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_e

    .line 1054
    :cond_1a
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_29

    .line 1056
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-object v1

    :catchall_29
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 1057
    throw p0
.end method

.method private static richness(Lorg/json/JSONObject;)I
    .registers 4

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 101
    :cond_4
    :try_start_4
    const-string v1, "gift_library"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_13

    .line 102
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_3e

    mul-int/lit8 v1, v1, 0x4

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    .line 103
    :goto_14
    :try_start_14
    const-string v2, "nft_username_enabled"

    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1e

    add-int/lit8 v1, v1, 0x2

    .line 104
    :cond_1e
    const-string v2, "nft_number_enabled"

    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_28

    add-int/lit8 v1, v1, 0x2

    .line 105
    :cond_28
    const-string v2, "local_rating_enabled"

    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_32

    add-int/lit8 v1, v1, 0x1

    .line 106
    :cond_32
    const-string v2, "wear_active"

    invoke-virtual {p0, v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_38
    .catchall {:try_start_14 .. :try_end_38} :catchall_3d

    if-eqz p0, :cond_3c

    add-int/lit8 v1, v1, 0x1

    :cond_3c
    return v1

    :catchall_3d
    move v0, v1

    :catchall_3e
    return v0
.end method

.method private static scalarCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 6

    .line 889
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 890
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    if-nez v1, :cond_c

    goto :goto_38

    .line 892
    :cond_c
    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    .line 893
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 894
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_32

    .line 895
    sget-object v4, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_32

    instance-of v4, v3, Ljava/lang/String;

    if-nez v4, :cond_32

    instance-of v4, v3, Ljava/lang/Number;

    if-nez v4, :cond_32

    instance-of v4, v3, Ljava/lang/Boolean;

    if-eqz v4, :cond_c

    .line 897
    :cond_32
    :try_start_32
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_c

    :catchall_36
    nop

    goto :goto_c

    :cond_38
    :goto_38
    return-object v0
.end method

.method private static toArr([Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 6

    .line 350
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    if-eqz p0, :cond_1b

    .line 351
    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_1b

    aget-object v3, p0, v2

    if-eqz v3, :cond_18

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_18

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_1b
    return-object v0
.end method

.method private static toJsonArray([Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 6

    .line 904
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    if-eqz p0, :cond_1b

    .line 905
    array-length v1, p0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_1b

    aget-object v3, p0, v2

    if-eqz v3, :cond_18

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_18

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_1b
    return-object v0
.end method

.method private static writeFile(Ljava/io/File;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1061
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1063
    :try_start_5
    const-string p0, "UTF-8"

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 1064
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_1c

    .line 1067
    :try_start_11
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_18

    .line 1069
    :catchall_18
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_1c
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 1070
    throw p0
.end method

.method private writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1011
    iget-boolean v0, p0, Lcom/eblannft/core/Store;->writeBlocked:Z

    const-string v1, ".recover"

    if-eqz v0, :cond_4b

    .line 1013
    invoke-virtual {p0}, Lcom/eblannft/core/Store;->reload()Ljava/lang/String;

    move-result-object v0

    .line 1014
    iget-boolean v2, p0, Lcom/eblannft/core/Store;->writeBlocked:Z

    if-eqz v2, :cond_4b

    .line 1015
    :try_start_e
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/eblannft/core/Store;->writeFile(Ljava/io/File;Ljava/lang/String;)V
    :try_end_33
    .catchall {:try_start_e .. :try_end_33} :catchall_33

    .line 1016
    :catchall_33
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " BLOCKED (cache unreadable at load; wrote .recover, live file kept) "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1019
    :cond_4b
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1020
    iget-boolean v2, p0, Lcom/eblannft/core/Store;->loadedFromDisk:Z

    if-nez v2, :cond_96

    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/eblannft/core/Store;->richness(Lorg/json/JSONObject;)I

    move-result v2

    if-nez v2, :cond_96

    invoke-direct {p0}, Lcom/eblannft/core/Store;->anyDataFileExists()Z

    move-result v2

    if-eqz v2, :cond_96

    .line 1022
    :try_start_63
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v0}, Lcom/eblannft/core/Store;->writeFile(Ljava/io/File;Ljava/lang/String;)V
    :try_end_82
    .catchall {:try_start_63 .. :try_end_82} :catchall_82

    .line 1023
    :catchall_82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " BLOCKED (empty root would wipe existing cache; wrote .recover)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1025
    :cond_96
    iget-wide v1, p0, Lcom/eblannft/core/Store;->writeVersion:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/eblannft/core/Store;->writeVersion:J

    .line 1026
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1027
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".bak"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1028
    invoke-static {v1, v0}, Lcom/eblannft/core/Store;->writeFile(Ljava/io/File;Ljava/lang/String;)V

    .line 1029
    iget-object v0, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_f4

    .line 1031
    :try_start_e4
    iget-object v0, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-static {v0}, Lcom/eblannft/core/Store;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 1032
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1033
    invoke-static {v2, v0}, Lcom/eblannft/core/Store;->writeFile(Ljava/io/File;Ljava/lang/String;)V
    :try_end_f2
    .catchall {:try_start_e4 .. :try_end_f2} :catchall_f3

    goto :goto_f4

    :catchall_f3
    nop

    .line 1036
    :cond_f4
    :goto_f4
    iget-object v0, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_109

    .line 1039
    :try_start_fc
    iget-object v2, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    iget-object v2, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0
    :try_end_107
    .catchall {:try_start_fc .. :try_end_107} :catchall_108

    goto :goto_109

    :catchall_108
    nop

    :cond_109
    :goto_109
    if-eqz v0, :cond_10e

    const/4 v1, 0x1

    .line 1041
    iput-boolean v1, p0, Lcom/eblannft/core/Store;->loadedFromDisk:Z

    :cond_10e
    if-eqz v0, :cond_126

    .line 1042
    iget-object v0, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " OK -> "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    goto :goto_131

    :cond_126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " rename FAIL"

    :goto_131
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public declared-synchronized addGiftEntries(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    monitor-enter p0

    .line 374
    :try_start_1
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 375
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "gift_library"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_1c

    .line 376
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "gift_library"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1c
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 378
    :goto_1e
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_35

    .line 379
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_32

    .line 380
    invoke-direct {p0, v3}, Lcom/eblannft/core/Store;->clearDeletedIdsForEntry(Lorg/json/JSONObject;)V

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    :cond_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    .line 382
    :cond_35
    const-string v0, "addGifts"

    invoke-direct {p0, v0}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " added="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " total="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_60
    .catchall {:try_start_1 .. :try_end_60} :catchall_62

    monitor-exit p0

    return-object p1

    :catchall_62
    move-exception p1

    .line 383
    :try_start_63
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addGifts FAIL: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_7a
    .catchall {:try_start_63 .. :try_end_7a} :catchall_7c

    monitor-exit p0

    return-object p1

    :catchall_7c
    move-exception p1

    :try_start_7d
    monitor-exit p0
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_7c

    throw p1
.end method

.method public declared-synchronized addGiftEntry(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "addGift FAIL: "

    monitor-enter p0

    .line 360
    :try_start_3
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 361
    invoke-direct {p0, v1}, Lcom/eblannft/core/Store;->clearDeletedIdsForEntry(Lorg/json/JSONObject;)V

    .line 362
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "gift_library"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_21

    .line 363
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "gift_library"

    invoke-virtual {v2, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 364
    :cond_21
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 365
    const-string v1, "addGift"

    invoke-direct {p0, v1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " total="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_47

    monitor-exit p0

    return-object p1

    :catchall_47
    move-exception p1

    .line 366
    :try_start_48
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_59
    .catchall {:try_start_48 .. :try_end_59} :catchall_5b

    monitor-exit p0

    return-object p1

    :catchall_5b
    move-exception p1

    :try_start_5c
    monitor-exit p0
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw p1
.end method

.method public declared-synchronized applyIncomingTransfer(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    monitor-enter p0

    .line 540
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 541
    invoke-direct {p0, v0}, Lcom/eblannft/core/Store;->clearDeletedIdsForEntry(Lorg/json/JSONObject;)V

    .line 542
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "gift_library"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-nez p1, :cond_1f

    .line 543
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "gift_library"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 544
    :cond_1f
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 545
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "applied_transfers"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_38

    .line 546
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "applied_transfers"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 547
    :cond_38
    invoke-virtual {v0, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 548
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p2

    const/16 v1, 0x1f4

    if-le p2, v1, :cond_66

    .line 549
    new-instance p2, Lorg/json/JSONArray;

    invoke-direct {p2}, Lorg/json/JSONArray;-><init>()V

    .line 550
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    sub-int/2addr v2, v1

    :goto_4d
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_5f

    const-string v1, ""

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_4d

    .line 551
    :cond_5f
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "applied_transfers"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 553
    :cond_66
    const-string p2, "xfer-in"

    invoke-direct {p0, p2}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " total="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_87
    .catchall {:try_start_1 .. :try_end_87} :catchall_89

    monitor-exit p0

    return-object p1

    :catchall_89
    move-exception p1

    .line 554
    :try_start_8a
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "applyXfer FAIL: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_a1
    .catchall {:try_start_8a .. :try_end_a1} :catchall_a3

    monitor-exit p0

    return-object p1

    :catchall_a3
    move-exception p1

    :try_start_a4
    monitor-exit p0
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_a3

    throw p1
.end method

.method public declared-synchronized buildSyncSnapshot(J)Lorg/json/JSONObject;
    .registers 13

    monitor-enter p0

    .line 778
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_1ae

    .line 780
    :try_start_6
    const-string v1, "plugin_id"

    const-string v2, "eblannft"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 781
    const-string v1, "updated_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 782
    const-string v1, "hide_official_gifts"

    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "hide_official_gifts_local"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 784
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "wear_active"

    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v2, 0x1

    const-wide/16 v5, 0x0

    if-eqz v1, :cond_42

    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "wear_collectible_id"

    .line 785
    invoke-virtual {v1, v3, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v1, v7, v5

    if-lez v1, :cond_42

    const/4 v1, 0x1

    goto :goto_43

    :cond_42
    const/4 v1, 0x0

    .line 786
    :goto_43
    const-string v3, "wear_active"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 787
    const-string v3, "wear_collectible_id"

    if-eqz v1, :cond_55

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "wear_collectible_id"

    invoke-virtual {v7, v8, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    goto :goto_56

    :cond_55
    move-wide v7, v5

    :goto_56
    invoke-virtual {v0, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 788
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v7, "wear_status_data"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 789
    const-string v7, "wear_status_data"

    if-eqz v1, :cond_6c

    if-eqz v3, :cond_6c

    invoke-static {v3}, Lcom/eblannft/core/Store;->scalarCopy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_71

    :cond_6c
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :goto_71
    invoke-virtual {v0, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 791
    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getNftUsernames()[Ljava/lang/String;

    move-result-object v1

    .line 792
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 793
    const-string v7, "enabled"

    iget-object v8, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v9, "nft_username_enabled"

    invoke-virtual {v8, v9, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_8e

    array-length v8, v1

    if-lez v8, :cond_8e

    const/4 v8, 0x1

    goto :goto_8f

    :cond_8e
    const/4 v8, 0x0

    :goto_8f
    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 794
    const-string v7, "tokens"

    invoke-static {v1}, Lcom/eblannft/core/Store;->toJsonArray([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v3, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 795
    const-string v1, "price_ton"

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "nft_username_price_ton"

    const-string v9, "0"

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 796
    const-string v1, "price_usd"

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "nft_username_price_usd"

    const-string v9, "0"

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 797
    const-string v1, "purchase_date"

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "nft_username_purchase_date"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 798
    const-string v1, "username_state"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 800
    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getNftNumbers()[Ljava/lang/String;

    move-result-object v1

    .line 801
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 802
    const-string v7, "enabled"

    iget-object v8, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v9, "nft_number_enabled"

    invoke-virtual {v8, v9, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_e7

    array-length v8, v1

    if-lez v8, :cond_e7

    const/4 v8, 0x1

    goto :goto_e8

    :cond_e7
    const/4 v8, 0x0

    :goto_e8
    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 803
    const-string v7, "tokens"

    invoke-static {v1}, Lcom/eblannft/core/Store;->toJsonArray([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v3, v7, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 804
    const-string v1, "price_ton"

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "nft_number_price_ton"

    const-string v9, "0"

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 805
    const-string v1, "price_usd"

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "nft_number_price_usd"

    const-string v9, "0"

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 806
    const-string v1, "purchase_date"

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "nft_number_purchase_date"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 807
    const-string v1, "number_state"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 809
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 810
    const-string v3, "enabled"

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "local_rating_enabled"

    invoke-virtual {v7, v8, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    invoke-virtual {v1, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 811
    const-string v3, "value"

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "local_rating_value"

    invoke-virtual {v7, v8, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v1, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 812
    const-string v3, "level"

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "local_rating_level"

    invoke-virtual {v7, v8, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    invoke-virtual {v1, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 813
    const-string v3, "next_goal"

    iget-object v7, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v8, "local_rating_next_goal"

    invoke-virtual {v7, v8, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 814
    const-string v3, "rating_state"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 816
    const-string v1, "gifts"

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/Store;->buildSyncGifts(J)Lorg/json/JSONArray;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 817
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string p2, "deleted_gift_ids"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_18b

    .line 818
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-lez p2, :cond_18b

    const-string p2, "deleted_gift_ids"

    new-instance v1, Lorg/json/JSONArray;

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 819
    :cond_18b
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string p2, "gift_deletion_epoch"

    invoke-virtual {p1, p2, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    cmp-long v1, p1, v5

    if-lez v1, :cond_1ac

    .line 821
    const-string v1, "gift_deletion_epoch"

    invoke-virtual {v0, v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 822
    const-string p1, "authoritative_gift_state"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_1a1
    .catchall {:try_start_6 .. :try_end_1a1} :catchall_1a2

    goto :goto_1ac

    :catchall_1a2
    move-exception p1

    .line 825
    :try_start_1a3
    const-string p2, "error"

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1ac
    .catchall {:try_start_1a3 .. :try_end_1ac} :catchall_1ac

    .line 827
    :catchall_1ac
    :cond_1ac
    :goto_1ac
    monitor-exit p0

    return-object v0

    :catchall_1ae
    move-exception p1

    :try_start_1af
    monitor-exit p0
    :try_end_1b0
    .catchall {:try_start_1af .. :try_end_1b0} :catchall_1ae

    throw p1
.end method

.method public declared-synchronized craftGifts(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    monitor-enter p0

    .line 458
    :try_start_1
    new-instance v0, Lorg/json/JSONArray;

    if-nez p1, :cond_7

    const-string p1, "[]"

    :cond_7
    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 459
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 460
    :goto_11
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const-wide/16 v4, 0x0

    if-ge v2, v3, :cond_2b

    .line 461
    invoke-static {v0, v2}, Lcom/eblannft/core/Store;->arrayLong(Lorg/json/JSONArray;I)J

    move-result-wide v6

    cmp-long v3, v6, v4

    if-lez v3, :cond_28

    .line 462
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 464
    :cond_2b
    invoke-virtual {p1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_fa

    invoke-virtual {p1}, Ljava/util/HashSet;->size()I

    move-result v0

    const/4 v2, 0x4

    if-le v0, v2, :cond_3a

    goto/16 :goto_fa

    .line 465
    :cond_3a
    new-instance v0, Lorg/json/JSONObject;

    if-nez p2, :cond_40

    const-string p2, "{}"

    :cond_40
    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 466
    const-string p2, "b64"

    const-string v2, ""

    invoke-virtual {v0, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_f6

    .line 467
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v2, 0x10

    if-ge p2, v2, :cond_57

    goto/16 :goto_f6

    .line 469
    :cond_57
    iget-object p2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "gift_library"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 470
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    if-eqz p2, :cond_a5

    const/4 v3, 0x0

    .line 473
    :goto_67
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v1, v6, :cond_a4

    .line 474
    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 475
    invoke-static {v6, p1}, Lcom/eblannft/core/Store;->giftMatchesIds(Lorg/json/JSONObject;Ljava/util/Set;)Z

    move-result v7

    if-eqz v7, :cond_9c

    add-int/lit8 v3, v3, 0x1

    .line 477
    const-string v7, "saved_id"

    invoke-virtual {v6, v7, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 478
    const-string v9, "unique_id"

    invoke-virtual {v6, v9, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    cmp-long v6, v7, v4

    if-lez v6, :cond_90

    .line 479
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_90
    cmp-long v6, v9, v4

    if-lez v6, :cond_a1

    .line 480
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    :cond_9c
    if-eqz v6, :cond_a1

    .line 482
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_a1
    :goto_a1
    add-int/lit8 v1, v1, 0x1

    goto :goto_67

    :cond_a4
    move v1, v3

    :cond_a5
    if-gtz v1, :cond_ab

    .line 486
    const-string p1, "craftGifts: ingredients not found"
    :try_end_a9
    .catchall {:try_start_1 .. :try_end_a9} :catchall_fe

    monitor-exit p0

    return-object p1

    .line 487
    :cond_ab
    :try_start_ab
    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->appendDeletedIds(Ljava/util/Set;)V

    .line 488
    invoke-direct {p0, v0}, Lcom/eblannft/core/Store;->clearDeletedIdsForEntry(Lorg/json/JSONObject;)V

    .line 489
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 490
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string p2, "gift_library"

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 491
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string p2, "gift_deletion_epoch"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-virtual {p1, p2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 492
    const-string p1, "craftGifts"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " burned="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " total="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_f4
    .catchall {:try_start_ab .. :try_end_f4} :catchall_fe

    monitor-exit p0

    return-object p1

    .line 467
    :cond_f6
    :goto_f6
    :try_start_f6
    const-string p1, "craftGifts: invalid result"
    :try_end_f8
    .catchall {:try_start_f6 .. :try_end_f8} :catchall_fe

    monitor-exit p0

    return-object p1

    .line 464
    :cond_fa
    :goto_fa
    :try_start_fa
    const-string p1, "craftGifts: need 1..4 ids"
    :try_end_fc
    .catchall {:try_start_fa .. :try_end_fc} :catchall_fe

    monitor-exit p0

    return-object p1

    :catchall_fe
    move-exception p1

    .line 493
    :try_start_ff
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "craftGifts FAIL: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_116
    .catchall {:try_start_ff .. :try_end_116} :catchall_118

    monitor-exit p0

    return-object p1

    :catchall_118
    move-exception p1

    :try_start_119
    monitor-exit p0
    :try_end_11a
    .catchall {:try_start_119 .. :try_end_11a} :catchall_118

    throw p1
.end method

.method public declared-synchronized exportProfileSectionsJson()Ljava/lang/String;
    .registers 9

    monitor-enter p0

    .line 598
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_1d5

    .line 601
    :try_start_6
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 602
    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "gift_library"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 603
    const-string v3, "gift_library"

    if-eqz v2, :cond_18

    goto :goto_1d

    :cond_18
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    :goto_1d
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 604
    const-string v2, "inject_active"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "inject_active"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 605
    const-string v2, "wear_active"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "wear_active"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 606
    const-string v2, "wear_collectible_id"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "wear_collectible_id"

    const-wide/16 v6, 0x0

    invoke-virtual {v3, v4, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 607
    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "wear_status_data"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 608
    const-string v3, "wear_status_data"

    if-eqz v2, :cond_57

    goto :goto_5c

    :cond_57
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    :goto_5c
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 609
    const-string v2, "cached_gift_id"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "cached_gift_id"

    invoke-virtual {v3, v4, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 610
    const-string v2, "build_config"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "build_config"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/eblannft/core/Store;->putIfObj(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 611
    const-string v2, "identity_config"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "identity_config"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/eblannft/core/Store;->putIfObj(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 612
    const-string v2, "value_config"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "value_config"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/eblannft/core/Store;->putIfObj(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 613
    const-string v2, "gift_stars_config"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "gift_stars_config"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/eblannft/core/Store;->putIfObj(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 614
    const-string v2, "nft_gifts"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 617
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 618
    const-string v2, "enabled"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_username_enabled"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 619
    const-string v2, "tokens"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getNftUsernames()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/eblannft/core/Store;->toJsonArray([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 620
    const-string v2, "selected"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_username"

    const-string v6, ""

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 621
    const-string v2, "price_ton"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_username_price_ton"

    const-string v6, "10.8"

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 622
    const-string v2, "price_usd"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_username_price_usd"

    const-string v6, "14.68"

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 623
    const-string v2, "purchase_date"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_username_purchase_date"

    const-string v6, ""

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 624
    const-string v2, "template_b64"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_collectible_template_b64"

    const-string v6, ""

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 625
    const-string v2, "nft_usernames"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 628
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 629
    const-string v2, "enabled"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_number_enabled"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 630
    const-string v2, "tokens"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getNftNumbers()[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/eblannft/core/Store;->toJsonArray([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 631
    const-string v2, "selected"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_number"

    const-string v6, ""

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 632
    const-string v2, "price_ton"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_number_price_ton"

    const-string v6, "10.8"

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 633
    const-string v2, "price_usd"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_number_price_usd"

    const-string v6, "14.68"

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 634
    const-string v2, "purchase_date"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_number_purchase_date"

    const-string v6, ""

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 635
    const-string v2, "template_b64"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "nft_number_collectible_template_b64"

    const-string v6, ""

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 636
    const-string v2, "nft_number"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 639
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 640
    const-string v2, "enabled"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "local_rating_enabled"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 641
    const-string v2, "value"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "local_rating_value"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 642
    const-string v2, "level"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "local_rating_level"

    const/4 v5, 0x1

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 643
    const-string v2, "next_goal"

    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "local_rating_next_goal"

    const/16 v5, 0x1388

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 644
    const-string v2, "local_rating"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1c4
    .catchall {:try_start_6 .. :try_end_1c4} :catchall_1c5

    goto :goto_1cf

    :catchall_1c5
    move-exception v1

    .line 646
    :try_start_1c6
    const-string v2, "error"

    invoke-static {v1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1cf
    .catchall {:try_start_1c6 .. :try_end_1cf} :catchall_1cf

    .line 648
    :catchall_1cf
    :goto_1cf
    :try_start_1cf
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1d3
    .catchall {:try_start_1cf .. :try_end_1d3} :catchall_1d5

    monitor-exit p0

    return-object v0

    :catchall_1d5
    move-exception v0

    :try_start_1d6
    monitor-exit p0
    :try_end_1d7
    .catchall {:try_start_1d6 .. :try_end_1d7} :catchall_1d5

    throw v0
.end method

.method public getAllGiftEntries()[Lorg/json/JSONObject;
    .registers 6

    .line 224
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 225
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "gift_library"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_23

    const/4 v3, 0x0

    .line 227
    :goto_11
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_23

    .line 228
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_20

    .line 229
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_20
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 232
    :cond_23
    new-array v1, v2, [Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/json/JSONObject;

    return-object v0
.end method

.method public getGiftCount()I
    .registers 3

    .line 218
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "gift_library"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    return v0

    .line 219
    :cond_c
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    return v0
.end method

.method public getInjectableEntries()[Lorg/json/JSONObject;
    .registers 8

    .line 237
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 238
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "gift_library"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3d

    const/4 v3, 0x0

    .line 240
    :goto_11
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_3d

    .line 241
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_3a

    .line 242
    const-string v5, "inject"

    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_26

    goto :goto_3a

    .line 243
    :cond_26
    const-string v5, "b64"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3a

    .line 244
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_37

    goto :goto_3a

    .line 245
    :cond_37
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3a
    :goto_3a
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 248
    :cond_3d
    new-array v1, v2, [Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/json/JSONObject;

    return-object v0
.end method

.method public getLastSyncServer()Ljava/lang/String;
    .registers 4

    .line 340
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "last_sync_server"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLocalRatingLevel()I
    .registers 4

    .line 286
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "local_rating_level"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getLocalRatingNextGoal()I
    .registers 4

    .line 287
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "local_rating_next_goal"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getLocalRatingValue()I
    .registers 4

    .line 285
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "local_rating_value"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getLocalVerificationMode()I
    .registers 4

    .line 290
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "local_verification_mode"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNftNumbers()[Ljava/lang/String;
    .registers 3

    .line 264
    const-string v0, "nft_numbers"

    const-string v1, "nft_number"

    invoke-direct {p0, v0, v1}, Lcom/eblannft/core/Store;->collect(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNftUsernames()[Ljava/lang/String;
    .registers 3

    .line 263
    const-string v0, "nft_usernames"

    const-string v1, "nft_username"

    invoke-direct {p0, v0, v1}, Lcom/eblannft/core/Store;->collect(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getWearCollectibleId()J
    .registers 5

    .line 258
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "wear_collectible_id"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getWearStatusData()Lorg/json/JSONObject;
    .registers 3

    .line 259
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "wear_status_data"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public getWriteVersion()J
    .registers 3

    .line 38
    iget-wide v0, p0, Lcom/eblannft/core/Store;->writeVersion:J

    return-wide v0
.end method

.method public declared-synchronized giftLibraryJson()Ljava/lang/String;
    .registers 4

    monitor-enter p0

    .line 742
    :try_start_1
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "gift_library"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_e

    .line 743
    const-string v0, "[]"

    goto :goto_12

    :cond_e
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    .line 744
    :goto_12
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const v2, 0xea60

    if-le v1, v2, :cond_33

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
    :try_end_33
    .catchall {:try_start_1 .. :try_end_33} :catchall_35

    :cond_33
    monitor-exit p0

    return-object v0

    :catchall_35
    move-exception v0

    :try_start_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    throw v0
.end method

.method public declared-synchronized importProfileSections(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    monitor-enter p0

    .line 656
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 657
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    if-eqz p2, :cond_2a

    .line 659
    const-string v2, ","

    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v2, p2

    const/4 v3, 0x0

    :goto_16
    if-ge v3, v2, :cond_2a

    aget-object v4, p2, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_27

    invoke-virtual {p1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    .line 663
    :cond_2a
    const-string p2, "nft_gifts"

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    const/4 v2, 0x1

    if-eqz p2, :cond_cf

    .line 664
    const-string p2, "nft_gifts"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_cf

    .line 666
    const-string v3, "gift_library"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 667
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "gift_library"

    if-eqz v3, :cond_48

    goto :goto_4d

    :cond_48
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    :goto_4d
    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 668
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "inject_active"

    const-string v5, "inject_active"

    invoke-virtual {p2, v5, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 669
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "wear_active"

    const-string v5, "wear_active"

    invoke-virtual {p2, v5, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 670
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "wear_collectible_id"

    const-string v5, "wear_collectible_id"

    const-wide/16 v6, 0x0

    invoke-virtual {p2, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    invoke-virtual {v3, v4, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 671
    const-string v3, "wear_status_data"

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_88

    .line 672
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "wear_status_data"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 673
    :cond_88
    const-string v3, "cached_gift_id"

    invoke-virtual {p2, v3, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v5, v3, v6

    if-lez v5, :cond_99

    .line 674
    iget-object v5, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v6, "cached_gift_id"

    invoke-virtual {v5, v6, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 675
    :cond_99
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "build_config"

    const-string v5, "build_config"

    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/eblannft/core/Store;->putIfObj(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 676
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "identity_config"

    const-string v5, "identity_config"

    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/eblannft/core/Store;->putIfObj(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 677
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "value_config"

    const-string v5, "value_config"

    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/eblannft/core/Store;->putIfObj(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 678
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "gift_stars_config"

    const-string v5, "gift_stars_config"

    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {v3, v4, p2}, Lcom/eblannft/core/Store;->putIfObj(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;)V

    const/4 p2, 0x1

    goto :goto_d0

    :cond_cf
    const/4 p2, 0x0

    .line 682
    :goto_d0
    const-string v3, "nft_usernames"

    invoke-virtual {p1, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_154

    .line 683
    const-string v3, "nft_usernames"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_154

    .line 685
    const-string v4, "tokens"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 686
    iget-object v5, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v6, "nft_usernames"

    if-eqz v4, :cond_ee

    move-object v7, v4

    goto :goto_f3

    :cond_ee
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    :goto_f3
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 687
    iget-object v5, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v6, "nft_username"

    const-string v7, "selected"

    const-string v8, ""

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lcom/eblannft/core/Store;->firstToken(Lorg/json/JSONArray;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 688
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "nft_username_enabled"

    const-string v6, "enabled"

    invoke-virtual {v3, v6, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 689
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "nft_username_price_ton"

    const-string v6, "price_ton"

    const-string v7, "10.8"

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 690
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "nft_username_price_usd"

    const-string v6, "price_usd"

    const-string v7, "14.68"

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 691
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "nft_username_purchase_date"

    const-string v6, "purchase_date"

    const-string v7, ""

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 692
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "nft_collectible_template_b64"

    const-string v6, "template_b64"

    const-string v7, ""

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 p2, p2, 0x1

    .line 696
    :cond_154
    const-string v3, "nft_number"

    invoke-virtual {p1, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d8

    .line 697
    const-string v3, "nft_number"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1d8

    .line 699
    const-string v4, "tokens"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 700
    iget-object v5, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v6, "nft_numbers"

    if-eqz v4, :cond_172

    move-object v7, v4

    goto :goto_177

    :cond_172
    new-instance v7, Lorg/json/JSONArray;

    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    :goto_177
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 701
    iget-object v5, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v6, "nft_number"

    const-string v7, "selected"

    const-string v8, ""

    invoke-virtual {v3, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lcom/eblannft/core/Store;->firstToken(Lorg/json/JSONArray;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 702
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "nft_number_enabled"

    const-string v6, "enabled"

    invoke-virtual {v3, v6, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 703
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "nft_number_price_ton"

    const-string v6, "price_ton"

    const-string v7, "10.8"

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 704
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "nft_number_price_usd"

    const-string v6, "price_usd"

    const-string v7, "14.68"

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 705
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "nft_number_purchase_date"

    const-string v6, "purchase_date"

    const-string v7, ""

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 706
    iget-object v4, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v5, "nft_number_collectible_template_b64"

    const-string v6, "template_b64"

    const-string v7, ""

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 p2, p2, 0x1

    .line 710
    :cond_1d8
    const-string v3, "local_rating"

    invoke-virtual {p1, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_225

    .line 711
    const-string p1, "local_rating"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_225

    .line 713
    const-string v0, "value"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 714
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "local_rating_value"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 715
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "local_rating_level"

    const-string v5, "level"

    invoke-virtual {p1, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 716
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "local_rating_next_goal"

    const-string v5, "next_goal"

    const/16 v6, 0x1388

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 717
    iget-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v4, "local_rating_enabled"

    const-string v5, "enabled"

    invoke-virtual {p1, v5, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_220

    if-lez v0, :cond_220

    const/4 v1, 0x1

    :cond_220
    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    add-int/lit8 p2, p2, 0x1

    :cond_225
    if-nez p2, :cond_22b

    .line 721
    const-string p1, "importProfile: nothing to import"
    :try_end_229
    .catchall {:try_start_1 .. :try_end_229} :catchall_24a

    monitor-exit p0

    return-object p1

    .line 722
    :cond_22b
    :try_start_22b
    const-string p1, "importProfile"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " sections="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_248
    .catchall {:try_start_22b .. :try_end_248} :catchall_24a

    monitor-exit p0

    return-object p1

    :catchall_24a
    move-exception p1

    .line 723
    :try_start_24b
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "importProfile FAIL: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_262
    .catchall {:try_start_24b .. :try_end_262} :catchall_264

    monitor-exit p0

    return-object p1

    :catchall_264
    move-exception p1

    :try_start_265
    monitor-exit p0
    :try_end_266
    .catchall {:try_start_265 .. :try_end_266} :catchall_264

    throw p1
.end method

.method public isHideOfficialGifts()Z
    .registers 4

    .line 291
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "hide_official_gifts_local"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isLocalRatingActive()Z
    .registers 4

    .line 289
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "local_rating_enabled"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getLocalRatingValue()I

    move-result v0

    if-lez v0, :cond_13

    const/4 v0, 0x1

    return v0

    :cond_13
    return v2
.end method

.method public isNftNumberEnabled()Z
    .registers 4

    .line 284
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "nft_number_enabled"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isNftNumberEnabledRaw()Z
    .registers 4

    .line 262
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "nft_number_enabled"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isNftUsernameEnabled()Z
    .registers 4

    .line 283
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "nft_username_enabled"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isNftUsernameEnabledRaw()Z
    .registers 4

    .line 261
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "nft_username_enabled"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isPickerWarnShown()Z
    .registers 4

    .line 252
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "picker_warn_shown"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public declared-synchronized isTransferApplied(Ljava/lang/String;)Z
    .registers 6

    monitor-enter p0

    const/4 v0, 0x0

    if-eqz p1, :cond_35

    .line 528
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_35

    .line 529
    :cond_b
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "applied_transfers"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_32

    if-nez v1, :cond_17

    .line 530
    monitor-exit p0

    return v0

    :cond_17
    const/4 v2, 0x0

    .line 531
    :goto_18
    :try_start_18
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_30

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_28
    .catchall {:try_start_18 .. :try_end_28} :catchall_32

    if-eqz v3, :cond_2d

    monitor-exit p0

    const/4 p1, 0x1

    return p1

    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 532
    :cond_30
    monitor-exit p0

    return v0

    :catchall_32
    move-exception p1

    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw p1

    .line 528
    :cond_35
    :goto_35
    monitor-exit p0

    return v0
.end method

.method public isWearActive()Z
    .registers 4

    .line 257
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "wear_active"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public load()Ljava/lang/String;
    .registers 4

    .line 52
    :try_start_0
    invoke-direct {p0}, Lcom/eblannft/core/Store;->readBestEffort()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 54
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lcom/eblannft/core/Store;->loadedFromDisk:Z

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lcom/eblannft/core/Store;->writeBlocked:Z

    goto :goto_1a

    .line 60
    :cond_14
    invoke-direct {p0}, Lcom/eblannft/core/Store;->anyDataFileExists()Z

    move-result v0

    iput-boolean v0, p0, Lcom/eblannft/core/Store;->writeBlocked:Z
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1f

    .line 66
    :goto_1a
    invoke-virtual {p0}, Lcom/eblannft/core/Store;->summary()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catchall_1f
    move-exception v0

    .line 63
    invoke-direct {p0}, Lcom/eblannft/core/Store;->anyDataFileExists()Z

    move-result v1

    iput-boolean v1, p0, Lcom/eblannft/core/Store;->writeBlocked:Z

    .line 64
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "load FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public markPickerWarnShown()V
    .registers 4

    .line 254
    :try_start_0
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "picker_warn_shown"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "pickerwarn"

    invoke-virtual {p0, v0}, Lcom/eblannft/core/Store;->saveRoot(Ljava/lang/String;)Ljava/lang/String;
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_d

    :catchall_d
    return-void
.end method

.method public rawJson()Ljava/lang/String;
    .registers 4

    .line 911
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 912
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xfa0

    if-le v1, v2, :cond_26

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

    :cond_26
    return-object v0
.end method

.method public declared-synchronized reload()Ljava/lang/String;
    .registers 5

    const-string v0, "reloaded "

    const-string v1, "reload FAIL (kept previous root): "

    monitor-enter p0

    .line 73
    :try_start_5
    invoke-direct {p0}, Lcom/eblannft/core/Store;->readBestEffort()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_18

    .line 75
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const/4 v2, 0x1

    .line 76
    iput-boolean v2, p0, Lcom/eblannft/core/Store;->loadedFromDisk:Z

    const/4 v2, 0x0

    .line 77
    iput-boolean v2, p0, Lcom/eblannft/core/Store;->writeBlocked:Z

    .line 79
    :cond_18
    invoke-virtual {p0}, Lcom/eblannft/core/Store;->summary()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_2b

    monitor-exit p0

    return-object v0

    :catchall_2b
    move-exception v0

    .line 81
    :try_start_2c
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3d
    .catchall {:try_start_2c .. :try_end_3d} :catchall_3f

    monitor-exit p0

    return-object v0

    :catchall_3f
    move-exception v0

    :try_start_40
    monitor-exit p0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_3f

    throw v0
.end method

.method public declared-synchronized removeGiftById(J)Ljava/lang/String;
    .registers 7

    monitor-enter p0

    .line 413
    :try_start_1
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-lez v3, :cond_13

    .line 414
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 415
    :cond_13
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/eblannft/core/Store;->removeGiftsByIds(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_1d

    monitor-exit p0

    return-object p1

    :catchall_1d
    move-exception p1

    :try_start_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw p1
.end method

.method public declared-synchronized removeGiftsByIds(Ljava/lang/String;)Ljava/lang/String;
    .registers 13

    monitor-enter p0

    .line 422
    :try_start_1
    new-instance v0, Lorg/json/JSONArray;

    if-nez p1, :cond_7

    const-string p1, "[]"

    :cond_7
    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 423
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 424
    :goto_11
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const-wide/16 v4, 0x0

    if-ge v2, v3, :cond_2b

    .line 425
    invoke-static {v0, v2}, Lcom/eblannft/core/Store;->arrayLong(Lorg/json/JSONArray;I)J

    move-result-wide v6

    cmp-long v3, v6, v4

    if-lez v3, :cond_28

    .line 426
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 428
    :cond_2b
    invoke-virtual {p1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_35

    const-string p1, "removeGifts: no ids"
    :try_end_33
    .catchall {:try_start_1 .. :try_end_33} :catchall_ba

    monitor-exit p0

    return-object p1

    .line 429
    :cond_35
    :try_start_35
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "gift_library"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 430
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    if-eqz v0, :cond_83

    const/4 v3, 0x0

    .line 433
    :goto_45
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v1, v6, :cond_82

    .line 434
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 435
    invoke-static {v6, p1}, Lcom/eblannft/core/Store;->giftMatchesIds(Lorg/json/JSONObject;Ljava/util/Set;)Z

    move-result v7

    if-eqz v7, :cond_7a

    add-int/lit8 v3, v3, 0x1

    .line 437
    const-string v7, "saved_id"

    invoke-virtual {v6, v7, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 438
    const-string v9, "unique_id"

    invoke-virtual {v6, v9, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    cmp-long v6, v7, v4

    if-lez v6, :cond_6e

    .line 439
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_6e
    cmp-long v6, v9, v4

    if-lez v6, :cond_7f

    .line 440
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_7f

    :cond_7a
    if-eqz v6, :cond_7f

    .line 443
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_7f
    :goto_7f
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    :cond_82
    move v1, v3

    .line 446
    :cond_83
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "gift_library"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 447
    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->appendDeletedIds(Ljava/util/Set;)V

    .line 448
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v0, "gift_deletion_epoch"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {p1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 449
    const-string p1, "removeGifts"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " removed="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_b8
    .catchall {:try_start_35 .. :try_end_b8} :catchall_ba

    monitor-exit p0

    return-object p1

    :catchall_ba
    move-exception p1

    .line 450
    :try_start_bb
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removeGifts FAIL: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_d2
    .catchall {:try_start_bb .. :try_end_d2} :catchall_d4

    monitor-exit p0

    return-object p1

    :catchall_d4
    move-exception p1

    :try_start_d5
    monitor-exit p0
    :try_end_d6
    .catchall {:try_start_d5 .. :try_end_d6} :catchall_d4

    throw p1
.end method

.method public declared-synchronized replaceGiftEntry(JLjava/lang/String;)Ljava/lang/String;
    .registers 14

    monitor-enter p0

    .line 392
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 393
    invoke-direct {p0, v0}, Lcom/eblannft/core/Store;->clearDeletedIdsForEntry(Lorg/json/JSONObject;)V

    .line 394
    iget-object p3, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "gift_library"

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3

    .line 395
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    const/4 v2, 0x0

    if-eqz p3, :cond_4b

    const/4 v3, 0x0

    .line 398
    :goto_1a
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_4a

    .line 399
    invoke-virtual {p3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_27

    goto :goto_47

    :cond_27
    const-wide/16 v5, 0x0

    cmp-long v7, p1, v5

    if-lez v7, :cond_44

    .line 401
    const-string v7, "saved_id"

    invoke-virtual {v4, v7, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v9, v7, p1

    if-eqz v9, :cond_41

    const-string v7, "unique_id"

    invoke-virtual {v4, v7, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v7, v5, p1

    if-nez v7, :cond_44

    :cond_41
    add-int/lit8 v3, v3, 0x1

    goto :goto_47

    .line 402
    :cond_44
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :goto_47
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_4a
    move v2, v3

    .line 405
    :cond_4b
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 406
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string p2, "gift_library"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 407
    const-string p1, "replaceGift"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " removed="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " total="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_80
    .catchall {:try_start_1 .. :try_end_80} :catchall_82

    monitor-exit p0

    return-object p1

    :catchall_82
    move-exception p1

    .line 408
    :try_start_83
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "replaceGift FAIL: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_9a
    .catchall {:try_start_83 .. :try_end_9a} :catchall_9c

    monitor-exit p0

    return-object p1

    :catchall_9c
    move-exception p1

    :try_start_9d
    monitor-exit p0
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_9c

    throw p1
.end method

.method public declared-synchronized saveRoot(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "saveRoot FAIL: "

    const-string v1, "saveRoot["

    monitor-enter p0

    .line 989
    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "]"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_1e

    monitor-exit p0

    return-object p1

    :catchall_1e
    move-exception p1

    .line 990
    :try_start_1f
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_30
    .catchall {:try_start_1f .. :try_end_30} :catchall_32

    monitor-exit p0

    return-object p1

    :catchall_32
    move-exception p1

    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw p1
.end method

.method public declared-synchronized saveWear(JLorg/json/JSONObject;)Ljava/lang/String;
    .registers 11

    const-string v0, "saveWear cid="

    const-string v1, "saveWear FAIL: "

    monitor-enter p0

    .line 974
    :try_start_5
    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "wear_active"

    const-wide/16 v4, 0x0

    cmp-long v6, p1, v4

    if-lez v6, :cond_11

    const/4 v4, 0x1

    goto :goto_12

    :cond_11
    const/4 v4, 0x0

    :goto_12
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 975
    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "wear_collectible_id"

    invoke-virtual {v2, v3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz p3, :cond_25

    .line 976
    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "wear_status_data"

    invoke-virtual {v2, v3, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 977
    :cond_25
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_36
    .catchall {:try_start_5 .. :try_end_36} :catchall_38

    monitor-exit p0

    return-object p1

    :catchall_38
    move-exception p1

    .line 979
    :try_start_39
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_4a
    .catchall {:try_start_39 .. :try_end_4a} :catchall_4c

    monitor-exit p0

    return-object p1

    :catchall_4c
    move-exception p1

    :try_start_4d
    monitor-exit p0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    throw p1
.end method

.method public selfTestPersist()Ljava/lang/String;
    .registers 11

    .line 920
    const-string v0, "marker"

    .line 0
    const-string v1, "selftest "

    .line 920
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/eblannft/core/Store;->dataDir:Ljava/lang/String;

    const-string v4, "dex_store_selftest.json.tmp"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 921
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/eblannft/core/Store;->dataDir:Ljava/lang/String;

    const-string v5, "dex_store_selftest.json"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 923
    :try_start_16
    iget-wide v4, p0, Lcom/eblannft/core/Store;->uid:J

    const-wide/16 v6, 0x3e8

    rem-long/2addr v4, v6

    add-long/2addr v4, v6

    .line 924
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 925
    invoke-virtual {v6, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 926
    const-string v7, "uid"

    iget-wide v8, p0, Lcom/eblannft/core/Store;->uid:J

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 927
    const-string v7, "note"

    const-string v8, "phase1 round-trip"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 929
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/eblannft/core/Store;->writeFile(Ljava/io/File;Ljava/lang/String;)V

    .line 930
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_42

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 931
    :cond_42
    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_4b

    .line 932
    const-string v0, "selftest FAIL: rename"

    return-object v0

    .line 934
    :cond_4b
    new-instance v2, Lorg/json/JSONObject;

    invoke-static {v3}, Lcom/eblannft/core/Store;->readFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide/16 v6, -0x1

    .line 935
    invoke-virtual {v2, v0, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v0, v6, v4

    if-nez v0, :cond_61

    .line 937
    const-string v0, "OK"

    goto :goto_63

    :cond_61
    const-string v0, "MISMATCH"

    .line 938
    :goto_63
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " marker="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " path="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_88
    .catchall {:try_start_16 .. :try_end_88} :catchall_89

    return-object v0

    :catchall_89
    move-exception v0

    .line 940
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "selftest FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized setGiftInject(JZ)Ljava/lang/String;
    .registers 13

    monitor-enter p0

    .line 560
    :try_start_1
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "gift_library"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_f

    .line 561
    const-string p1, "setInject: no library"
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_5c

    monitor-exit p0

    return-object p1

    :cond_f
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 563
    :goto_11
    :try_start_11
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_3d

    .line 564
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_3a

    .line 565
    const-string v4, "saved_id"

    const-wide/16 v5, 0x0

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v4, v7, p1

    if-eqz v4, :cond_33

    const-string v4, "unique_id"

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v6, v4, p1

    if-nez v6, :cond_3a

    :cond_33
    const-string v4, "inject"

    invoke-virtual {v3, v4, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    add-int/lit8 v2, v2, 0x1

    :cond_3a
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 567
    :cond_3d
    const-string p1, "setInject"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " matched="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_5a
    .catchall {:try_start_11 .. :try_end_5a} :catchall_5c

    monitor-exit p0

    return-object p1

    :catchall_5c
    move-exception p1

    .line 568
    :try_start_5d
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "setInject FAIL: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_74
    .catchall {:try_start_5d .. :try_end_74} :catchall_76

    monitor-exit p0

    return-object p1

    :catchall_76
    move-exception p1

    :try_start_77
    monitor-exit p0
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_76

    throw p1
.end method

.method public declared-synchronized setHideOfficialGifts(Z)Ljava/lang/String;
    .registers 5

    const-string v0, "setHideGifts FAIL: "

    monitor-enter p0

    .line 333
    :try_start_3
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "hide_official_gifts_local"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 334
    const-string p1, "setHideGifts"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit p0

    return-object p1

    :catchall_12
    move-exception p1

    .line 335
    :try_start_13
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_24
    .catchall {:try_start_13 .. :try_end_24} :catchall_26

    monitor-exit p0

    return-object p1

    :catchall_26
    move-exception p1

    :try_start_27
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p1
.end method

.method public declared-synchronized setLastSyncServer(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "setLastSyncServer FAIL: "

    monitor-enter p0

    .line 344
    :try_start_3
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "last_sync_server"

    if-nez p1, :cond_b

    const-string p1, ""

    :cond_b
    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 345
    const-string p1, "setLastSyncServer"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_16

    monitor-exit p0

    return-object p1

    :catchall_16
    move-exception p1

    .line 346
    :try_start_17
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_28
    .catchall {:try_start_17 .. :try_end_28} :catchall_2a

    monitor-exit p0

    return-object p1

    :catchall_2a
    move-exception p1

    :try_start_2b
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw p1
.end method

.method public declared-synchronized setLocalVerificationMode(I)Ljava/lang/String;
    .registers 7

    const-string v0, "verifMode="

    const-string v1, "setVerif FAIL: "

    monitor-enter p0

    .line 296
    :try_start_5
    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "local_verification_mode"

    const/4 v4, 0x1

    if-eq p1, v4, :cond_12

    const/4 v4, 0x2

    if-ne p1, v4, :cond_10

    goto :goto_12

    :cond_10
    const/4 v4, 0x0

    goto :goto_13

    :cond_12
    :goto_12
    move v4, p1

    :goto_13
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 297
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_29

    monitor-exit p0

    return-object p1

    :catchall_29
    move-exception p1

    .line 298
    :try_start_2a
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_3b
    .catchall {:try_start_2a .. :try_end_3b} :catchall_3d

    monitor-exit p0

    return-object p1

    :catchall_3d
    move-exception p1

    :try_start_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw p1
.end method

.method public declared-synchronized setNftNumber(Z[Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "setNumber FAIL: "

    monitor-enter p0

    .line 314
    :try_start_3
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "nft_number_enabled"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 315
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "nft_numbers"

    invoke-static {p2}, Lcom/eblannft/core/Store;->toArr([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 316
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "nft_number"

    if-eqz p2, :cond_22

    array-length v2, p2

    if-lez v2, :cond_22

    const/4 v2, 0x0

    aget-object p2, p2, v2

    goto :goto_24

    :cond_22
    const-string p2, ""

    :goto_24
    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 317
    const-string p1, "setNumber"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_2f

    monitor-exit p0

    return-object p1

    :catchall_2f
    move-exception p1

    .line 318
    :try_start_30
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_41
    .catchall {:try_start_30 .. :try_end_41} :catchall_43

    monitor-exit p0

    return-object p1

    :catchall_43
    move-exception p1

    :try_start_44
    monitor-exit p0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_43

    throw p1
.end method

.method public declared-synchronized setNftUsername(Z[Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "setUsername FAIL: "

    monitor-enter p0

    .line 305
    :try_start_3
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "nft_username_enabled"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 306
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "nft_usernames"

    invoke-static {p2}, Lcom/eblannft/core/Store;->toArr([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 307
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "nft_username"

    if-eqz p2, :cond_22

    array-length v2, p2

    if-lez v2, :cond_22

    const/4 v2, 0x0

    aget-object p2, p2, v2

    goto :goto_24

    :cond_22
    const-string p2, ""

    :goto_24
    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 308
    const-string p1, "setUsername"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_2f

    monitor-exit p0

    return-object p1

    :catchall_2f
    move-exception p1

    .line 309
    :try_start_30
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_41
    .catchall {:try_start_30 .. :try_end_41} :catchall_43

    monitor-exit p0

    return-object p1

    :catchall_43
    move-exception p1

    :try_start_44
    monitor-exit p0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_43

    throw p1
.end method

.method public declared-synchronized setRating(ZIII)Ljava/lang/String;
    .registers 8

    const-string v0, "setRating FAIL: "

    monitor-enter p0

    .line 323
    :try_start_3
    iget-object v1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v2, "local_rating_enabled"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 324
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "local_rating_value"

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 325
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string p2, "local_rating_level"

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 326
    iget-object p1, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string p2, "local_rating_next_goal"

    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 327
    const-string p1, "setRating"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_27

    monitor-exit p0

    return-object p1

    :catchall_27
    move-exception p1

    .line 328
    :try_start_28
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_39
    .catchall {:try_start_28 .. :try_end_39} :catchall_3b

    monitor-exit p0

    return-object p1

    :catchall_3b
    move-exception p1

    :try_start_3c
    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3b

    throw p1
.end method

.method public declared-synchronized settingsJson()Ljava/lang/String;
    .registers 6

    monitor-enter p0

    .line 749
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_9d

    .line 751
    :try_start_6
    const-string v1, "username_enabled"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->isNftUsernameEnabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 752
    const-string v1, "username_tokens"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getNftUsernames()[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/eblannft/core/Store;->toArr([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 753
    const-string v1, "number_enabled"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->isNftNumberEnabled()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 754
    const-string v1, "number_tokens"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getNftNumbers()[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/eblannft/core/Store;->toArr([Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 755
    const-string v1, "rating_enabled"

    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "local_rating_enabled"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 756
    const-string v1, "rating_value"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getLocalRatingValue()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 757
    const-string v1, "rating_level"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getLocalRatingLevel()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 758
    const-string v1, "rating_next_goal"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getLocalRatingNextGoal()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 759
    const-string v1, "verification_mode"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getLocalVerificationMode()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 760
    const-string v1, "hide_official_gifts"

    iget-object v2, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v3, "hide_official_gifts_local"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 761
    const-string v1, "wear_active"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->isWearActive()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 762
    const-string v1, "wear_collectible_id"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getWearCollectibleId()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 763
    const-string v1, "gift_count"

    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getGiftCount()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_8c
    .catchall {:try_start_6 .. :try_end_8c} :catchall_8d

    goto :goto_97

    :catchall_8d
    move-exception v1

    .line 765
    :try_start_8e
    const-string v2, "error"

    invoke-static {v1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_97
    .catchall {:try_start_8e .. :try_end_97} :catchall_97

    .line 767
    :catchall_97
    :goto_97
    :try_start_97
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_9b
    .catchall {:try_start_97 .. :try_end_9b} :catchall_9d

    monitor-exit p0

    return-object v0

    :catchall_9d
    move-exception v0

    :try_start_9e
    monitor-exit p0
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_9d

    throw v0
.end method

.method public summary()Ljava/lang/String;
    .registers 12

    .line 204
    iget-object v0, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/eblannft/core/Store;->cacheFile:Ljava/io/File;

    .line 205
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    iget-boolean v2, p0, Lcom/eblannft/core/Store;->loadedFromDisk:Z

    .line 207
    iget-boolean v3, p0, Lcom/eblannft/core/Store;->writeBlocked:Z

    if-eqz v3, :cond_15

    const-string v3, " WRITE-BLOCKED"

    goto :goto_17

    :cond_15
    const-string v3, ""

    .line 208
    :goto_17
    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getGiftCount()I

    move-result v4

    .line 209
    invoke-virtual {p0}, Lcom/eblannft/core/Store;->isWearActive()Z

    move-result v5

    .line 210
    invoke-virtual {p0}, Lcom/eblannft/core/Store;->isNftUsernameEnabled()Z

    move-result v6

    .line 211
    invoke-virtual {p0}, Lcom/eblannft/core/Store;->isNftNumberEnabled()Z

    move-result v7

    .line 212
    invoke-virtual {p0}, Lcom/eblannft/core/Store;->getLocalRatingValue()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "file="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, " exists="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " loaded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " gifts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " wear="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " username="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " number="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " rating="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized updateGiftEntry(JLjava/lang/String;)Ljava/lang/String;
    .registers 13

    monitor-enter p0

    .line 575
    :try_start_1
    iget-object v0, p0, Lcom/eblannft/core/Store;->root:Lorg/json/JSONObject;

    const-string v1, "gift_library"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_f

    .line 576
    const-string p1, "updateGift: no library"
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_75

    monitor-exit p0

    return-object p1

    .line 577
    :cond_f
    :try_start_f
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 p3, 0x0

    const/4 v2, 0x0

    .line 579
    :goto_16
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge p3, v3, :cond_56

    .line 580
    invoke-virtual {v0, p3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_23

    goto :goto_53

    .line 582
    :cond_23
    const-string v4, "saved_id"

    const-wide/16 v5, 0x0

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v4, v7, p1

    if-eqz v4, :cond_39

    const-string v4, "unique_id"

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v6, v4, p1

    if-nez v6, :cond_53

    .line 583
    :cond_39
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    .line 584
    :goto_3d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_51

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3d

    :cond_51
    add-int/lit8 v2, v2, 0x1

    :cond_53
    :goto_53
    add-int/lit8 p3, p3, 0x1

    goto :goto_16

    .line 588
    :cond_56
    const-string p1, "updateGift"

    invoke-direct {p0, p1}, Lcom/eblannft/core/Store;->writeRootAtomic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " matched="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_73
    .catchall {:try_start_f .. :try_end_73} :catchall_75

    monitor-exit p0

    return-object p1

    :catchall_75
    move-exception p1

    .line 589
    :try_start_76
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "updateGift FAIL: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_8d
    .catchall {:try_start_76 .. :try_end_8d} :catchall_8f

    monitor-exit p0

    return-object p1

    :catchall_8f
    move-exception p1

    :try_start_90
    monitor-exit p0
    :try_end_91
    .catchall {:try_start_90 .. :try_end_91} :catchall_8f

    throw p1
.end method
