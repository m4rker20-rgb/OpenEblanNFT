.class final Lcom/eblannft/core/Identity;
.super Ljava/lang/Object;
.source "Identity.java"


# static fields
.field private static final TL_COLLECTIBLE:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_emojiStatusCollectible"

.field private static final TL_USERNAME:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_username"

.field private static final USERNAME_ALT_LISTS:[Ljava/lang/String;


# instance fields
.field applyCalls:J

.field applyHits:J

.field applySkips:J

.field private volatile cachedBotVerification:Ljava/lang/Object;

.field private volatile cachedStatus:Ljava/lang/Object;

.field lastError:Ljava/lang/String;

.field private volatile myId:J

.field private volatile numberActive:Z

.field private volatile numberPrimary:Ljava/lang/String;

.field private volatile ratingActive:Z

.field private ratingLevel:I

.field private ratingNextGoal:I

.field private ratingValue:I

.field private volatile usernameActive:Z

.field private volatile usernameTokens:[Ljava/lang/String;

.field private volatile verificationMode:I

.field private volatile wearActive:Z

.field private wearCollectibleId:J

.field private wsd:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x2

    .line 24
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "active_usernames"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "editable_usernames"

    aput-object v2, v0, v1

    sput-object v0, Lcom/eblannft/core/Identity;->USERNAME_ALT_LISTS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(J)V
    .registers 6

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    .line 37
    const-string v0, ""

    iput-object v0, p0, Lcom/eblannft/core/Identity;->numberPrimary:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 46
    iput-wide v1, p0, Lcom/eblannft/core/Identity;->applyCalls:J

    iput-wide v1, p0, Lcom/eblannft/core/Identity;->applyHits:J

    iput-wide v1, p0, Lcom/eblannft/core/Identity;->applySkips:J

    .line 47
    iput-object v0, p0, Lcom/eblannft/core/Identity;->lastError:Ljava/lang/String;

    .line 49
    iput-wide p1, p0, Lcom/eblannft/core/Identity;->myId:J

    return-void
.end method

.method private applyNumberTo(Ljava/lang/Object;)Z
    .registers 10

    .line 332
    iget-boolean v0, p0, Lcom/eblannft/core/Identity;->numberActive:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_64

    iget-object v0, p0, Lcom/eblannft/core/Identity;->numberPrimary:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_64

    .line 335
    :cond_e
    const-string v0, "phone"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 336
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_21

    iget-object v3, p0, Lcom/eblannft/core/Identity;->numberPrimary:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    return v1

    .line 337
    :cond_21
    iget-object v2, p0, Lcom/eblannft/core/Identity;->numberPrimary:Ljava/lang/String;

    invoke-static {p1, v0, v2}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    .line 342
    :try_start_27
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v3

    array-length v4, v3

    :goto_30
    if-ge v1, v4, :cond_63

    aget-object v5, v3, v1

    .line 343
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v6

    const-class v7, Ljava/lang/String;

    if-eq v6, v7, :cond_3d

    goto :goto_60

    .line 344
    :cond_3d
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 345
    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_53

    const-string v7, "number"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_60

    .line 346
    :cond_53
    invoke-virtual {v5}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/eblannft/core/Identity;->numberPrimary:Ljava/lang/String;

    invoke-static {p1, v5, v6}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5
    :try_end_5d
    .catchall {:try_start_27 .. :try_end_5d} :catchall_63

    if-eqz v5, :cond_60

    const/4 v2, 0x1

    :cond_60
    :goto_60
    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    :catchall_63
    :cond_63
    return v2

    :cond_64
    :goto_64
    return v1
.end method

.method private applyUsernameTo(Ljava/lang/Object;)Z
    .registers 14

    .line 235
    iget-boolean v0, p0, Lcom/eblannft/core/Identity;->usernameActive:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_86

    iget-object v0, p0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    array-length v0, v0

    if-nez v0, :cond_c

    goto/16 :goto_86

    .line 240
    :cond_c
    const-string v0, "username"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 241
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_23

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    return v1

    .line 243
    :cond_23
    const-string v2, "usernames"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x1

    if-nez v3, :cond_3a

    .line 245
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 246
    invoke-static {p1, v2, v5}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    move-object v3, v5

    const/4 v2, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v2, 0x0

    .line 248
    :goto_3b
    instance-of v5, v3, Ljava/util/List;

    if-eqz v5, :cond_53

    .line 250
    check-cast v3, Ljava/util/List;

    .line 251
    iget-object v5, p0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    array-length v6, v5

    const/4 v7, 0x0

    :goto_45
    if-ge v7, v6, :cond_53

    aget-object v8, v5, v7

    invoke-direct {p0, v3, v8}, Lcom/eblannft/core/Identity;->ensureUsernameInList(Ljava/util/List;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_50

    const/4 v2, 0x1

    :cond_50
    add-int/lit8 v7, v7, 0x1

    goto :goto_45

    .line 253
    :cond_53
    sget-object v3, Lcom/eblannft/core/Identity;->USERNAME_ALT_LISTS:[Ljava/lang/String;

    array-length v5, v3

    const/4 v6, 0x0

    :goto_57
    if-ge v6, v5, :cond_7a

    aget-object v7, v3, v6

    .line 254
    invoke-static {p1, v7}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 255
    instance-of v8, v7, Ljava/util/List;

    if-eqz v8, :cond_77

    .line 257
    check-cast v7, Ljava/util/List;

    .line 258
    iget-object v8, p0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    array-length v9, v8

    const/4 v10, 0x0

    :goto_69
    if-ge v10, v9, :cond_77

    aget-object v11, v8, v10

    invoke-direct {p0, v7, v11}, Lcom/eblannft/core/Identity;->ensureStringInList(Ljava/util/List;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_74

    const/4 v2, 0x1

    :cond_74
    add-int/lit8 v10, v10, 0x1

    goto :goto_69

    :cond_77
    add-int/lit8 v6, v6, 0x1

    goto :goto_57

    .line 261
    :cond_7a
    iget-object v3, p0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    aget-object v1, v3, v1

    invoke-static {p1, v0, v1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_85

    return v4

    :cond_85
    return v2

    :cond_86
    :goto_86
    return v1
.end method

.method private applyVerificationTo(Ljava/lang/Object;)Z
    .registers 13

    .line 313
    iget v0, p0, Lcom/eblannft/core/Identity;->verificationMode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_c

    iget v0, p0, Lcom/eblannft/core/Identity;->verificationMode:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_c

    return v1

    .line 314
    :cond_c
    iget-object v0, p0, Lcom/eblannft/core/Identity;->cachedBotVerification:Ljava/lang/Object;

    .line 316
    const-string v3, "bot_verification_icon"

    const-string v4, "verified"

    const-string v5, "bot_verification"

    if-eqz v0, :cond_37

    invoke-static {p1, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_37

    .line 317
    invoke-static {p1, v3}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6

    iget v8, p0, Lcom/eblannft/core/Identity;->verificationMode:I

    invoke-static {v8}, Lcom/eblannft/core/Verification;->iconFor(I)J

    move-result-wide v8

    cmp-long v10, v6, v8

    if-nez v10, :cond_37

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 318
    invoke-static {p1, v4}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_37

    return v1

    .line 322
    :cond_37
    iget v1, p0, Lcom/eblannft/core/Identity;->verificationMode:I

    invoke-static {v1}, Lcom/eblannft/core/Verification;->iconFor(I)J

    move-result-wide v6

    invoke-static {p1, v3, v6, v7}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result v1

    if-eqz v0, :cond_50

    .line 323
    invoke-static {p1, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v0, :cond_50

    invoke-static {p1, v5, v0}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    const/4 v1, 0x1

    .line 325
    :cond_50
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v4}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, v4, v0}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_65

    return v2

    :cond_65
    return v1
.end method

.method private applyWearTo(Ljava/lang/Object;)Z
    .registers 8

    .line 225
    iget-boolean v0, p0, Lcom/eblannft/core/Identity;->wearActive:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2a

    iget-wide v2, p0, Lcom/eblannft/core/Identity;->wearCollectibleId:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_e

    goto :goto_2a

    .line 226
    :cond_e
    iget-object v0, p0, Lcom/eblannft/core/Identity;->cachedStatus:Ljava/lang/Object;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/eblannft/core/Identity;->cachedStatus:Ljava/lang/Object;

    goto :goto_19

    :cond_15
    invoke-direct {p0}, Lcom/eblannft/core/Identity;->buildStatus()Ljava/lang/Object;

    move-result-object v0

    :goto_19
    if-nez v0, :cond_1c

    return v1

    .line 228
    :cond_1c
    const-string v2, "emoji_status"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_25

    return v1

    .line 229
    :cond_25
    invoke-static {p1, v2, v0}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2a
    :goto_2a
    return v1
.end method

.method private declared-synchronized buildStatus()Ljava/lang/Object;
    .registers 7

    const-string v0, "build: "

    monitor-enter p0

    .line 200
    :try_start_3
    iget-object v1, p0, Lcom/eblannft/core/Identity;->cachedStatus:Ljava/lang/Object;

    if-eqz v1, :cond_b

    iget-object v0, p0, Lcom/eblannft/core/Identity;->cachedStatus:Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_72

    monitor-exit p0

    return-object v0

    :cond_b
    const/4 v1, 0x0

    .line 202
    :try_start_c
    const-string v2, "org.telegram.tgnet.TLRPC$TL_emojiStatusCollectible"

    invoke-static {v2}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    if-nez v2, :cond_1a

    .line 203
    const-string v2, "no TL_emojiStatusCollectible"

    iput-object v2, p0, Lcom/eblannft/core/Identity;->lastError:Ljava/lang/String;
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_5c

    monitor-exit p0

    return-object v1

    .line 204
    :cond_1a
    :try_start_1a
    invoke-virtual {v2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v2

    .line 205
    const-string v3, "collectible_id"

    iget-wide v4, p0, Lcom/eblannft/core/Identity;->wearCollectibleId:J

    invoke-static {v2, v3, v4, v5}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 206
    const-string v3, "until"

    const-wide/16 v4, 0x0

    invoke-static {v2, v3, v4, v5}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 207
    iget-object v3, p0, Lcom/eblannft/core/Identity;->wsd:Lorg/json/JSONObject;

    if-eqz v3, :cond_58

    .line 208
    const-string v3, "center_color"

    invoke-direct {p0, v2, v3}, Lcom/eblannft/core/Identity;->setNum(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "edge_color"

    invoke-direct {p0, v2, v3}, Lcom/eblannft/core/Identity;->setNum(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    const-string v3, "pattern_color"

    invoke-direct {p0, v2, v3}, Lcom/eblannft/core/Identity;->setNum(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "text_color"

    invoke-direct {p0, v2, v3}, Lcom/eblannft/core/Identity;->setNum(Ljava/lang/Object;Ljava/lang/String;)V

    .line 210
    const-string v3, "document_id"

    invoke-direct {p0, v2, v3}, Lcom/eblannft/core/Identity;->setNum(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "pattern_document_id"

    invoke-direct {p0, v2, v3}, Lcom/eblannft/core/Identity;->setNum(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    const-string v3, "title"

    invoke-direct {p0, v2, v3}, Lcom/eblannft/core/Identity;->setStr(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "slug"

    invoke-direct {p0, v2, v3}, Lcom/eblannft/core/Identity;->setStr(Ljava/lang/Object;Ljava/lang/String;)V

    .line 213
    :cond_58
    iput-object v2, p0, Lcom/eblannft/core/Identity;->cachedStatus:Ljava/lang/Object;
    :try_end_5a
    .catchall {:try_start_1a .. :try_end_5a} :catchall_5c

    .line 214
    monitor-exit p0

    return-object v2

    :catchall_5c
    move-exception v2

    .line 216
    :try_start_5d
    invoke-static {v2}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/Identity;->lastError:Ljava/lang/String;
    :try_end_70
    .catchall {:try_start_5d .. :try_end_70} :catchall_72

    .line 217
    monitor-exit p0

    return-object v1

    :catchall_72
    move-exception v0

    :try_start_73
    monitor-exit p0
    :try_end_74
    .catchall {:try_start_73 .. :try_end_74} :catchall_72

    throw v0
.end method

.method private createTlUsername(Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    const/4 v0, 0x0

    .line 296
    :try_start_1
    const-string v1, "org.telegram.tgnet.TLRPC$TL_username"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_a

    return-object v0

    .line 298
    :cond_a
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    .line 299
    const-string v2, "username"

    invoke-static {v1, v2, p1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 300
    const-string p1, "active"

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, p1, v2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 301
    const-string p1, "editable"

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, p1, v2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 302
    const-string p1, "flags"

    const-wide/16 v2, 0x2

    invoke-static {v1, p1, v2, v3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z
    :try_end_28
    .catchall {:try_start_1 .. :try_end_28} :catchall_29

    return-object v1

    :catchall_29
    move-exception p1

    .line 305
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tlusername: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/Identity;->lastError:Ljava/lang/String;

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

    .line 286
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_2a

    :cond_a
    const/4 v1, 0x0

    .line 287
    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_25

    .line 288
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_22

    .line 289
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_22

    return v0

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 291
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

    .line 266
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_54

    :cond_a
    const/4 v1, 0x0

    .line 267
    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_45

    .line 268
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_18

    goto :goto_42

    .line 270
    :cond_18
    const-string v3, "username"

    invoke-static {v2, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/eblannft/core/Identity;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/eblannft/core/Identity;->normalizeUsername(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 271
    invoke-virtual {v3, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_42

    .line 272
    const-string p1, "active"

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, p1, p2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 273
    const-string p1, "editable"

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2, p1, p2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 274
    const-string p1, "flags"

    const-wide/16 v3, 0x2

    invoke-static {v2, p1, v3, v4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    return v0

    :cond_42
    :goto_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 278
    :cond_45
    invoke-direct {p0, p2}, Lcom/eblannft/core/Identity;->createTlUsername(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_50

    .line 280
    :try_start_4c
    invoke-interface {p1, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return v2

    .line 281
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

.method private isSelf(Ljava/lang/Object;)Z
    .registers 10

    .line 187
    const-string v0, "id"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    cmp-long v7, v1, v5

    if-lez v7, :cond_16

    .line 188
    iget-wide v5, p0, Lcom/eblannft/core/Identity;->myId:J

    cmp-long p1, v1, v5

    if-nez p1, :cond_15

    return v3

    :cond_15
    return v4

    .line 189
    :cond_16
    const-string v1, "user"

    invoke-static {p1, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2d

    .line 191
    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v0

    cmp-long p1, v0, v5

    if-lez p1, :cond_2d

    .line 192
    iget-wide v5, p0, Lcom/eblannft/core/Identity;->myId:J

    cmp-long p1, v0, v5

    if-nez p1, :cond_2d

    return v3

    :cond_2d
    return v4
.end method

.method static normalizeNumber(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 379
    const-string v0, ""

    if-nez p0, :cond_6

    move-object p0, v0

    goto :goto_c

    :cond_6
    const-string v1, "[^0-9]+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 380
    :goto_c
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    return-object v0

    .line 381
    :cond_13
    const-string v1, "888"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1c

    return-object v0

    .line 382
    :cond_1c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x7

    if-lt v1, v2, :cond_2d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xf

    if-le v1, v2, :cond_2c

    goto :goto_2d

    :cond_2c
    return-object p0

    :cond_2d
    :goto_2d
    return-object v0
.end method

.method private static normalizeNumbers([Ljava/lang/String;)[Ljava/lang/String;
    .registers 7

    .line 387
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    if-eqz p0, :cond_25

    .line 388
    array-length v2, p0

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_25

    aget-object v4, p0, v3

    .line 389
    invoke-static {v4}, Lcom/eblannft/core/Identity;->normalizeNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 390
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_22

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1f

    goto :goto_22

    .line 391
    :cond_1f
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_22
    :goto_22
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 393
    :cond_25
    new-array p0, v1, [Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method static normalizeUsername(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 358
    const-string v0, ""

    if-nez p0, :cond_6

    move-object p0, v0

    goto :goto_a

    :cond_6
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 359
    :goto_a
    const-string v1, "@"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 360
    :cond_17
    const-string v1, "[^A-Za-z0-9_]+"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 361
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x20

    if-le v0, v1, :cond_2a

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2a
    return-object p0
.end method

.method private static normalizeUsernames([Ljava/lang/String;)[Ljava/lang/String;
    .registers 9

    .line 366
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 367
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    if-eqz p0, :cond_32

    .line 368
    array-length v3, p0

    const/4 v4, 0x0

    :goto_f
    if-ge v4, v3, :cond_32

    aget-object v5, p0, v4

    .line 369
    invoke-static {v5}, Lcom/eblannft/core/Identity;->normalizeUsername(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 370
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1e

    goto :goto_2f

    .line 371
    :cond_1e
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    .line 372
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_29

    goto :goto_2f

    .line 373
    :cond_29
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2f
    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    .line 375
    :cond_32
    new-array p0, v2, [Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method private setNum(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 8

    .line 221
    iget-object v0, p0, Lcom/eblannft/core/Identity;->wsd:Lorg/json/JSONObject;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, p2, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-eqz v0, :cond_f

    invoke-static {p1, p2, v3, v4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    :cond_f
    return-void
.end method

.method private setStr(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 5

    .line 222
    iget-object v0, p0, Lcom/eblannft/core/Identity;->wsd:Lorg/json/JSONObject;

    const-string v1, ""

    invoke-virtual {v0, p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_13

    invoke-static {p1, p2, v0}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    :cond_13
    return-void
.end method

.method private static strOf(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    if-nez p0, :cond_5

    .line 355
    const-string p0, ""

    return-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method applyAll(Ljava/lang/Object;)Z
    .registers 11

    const/4 v0, 0x0

    if-eqz p1, :cond_9f

    .line 153
    iget-wide v1, p0, Lcom/eblannft/core/Identity;->myId:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_9f

    invoke-virtual {p0}, Lcom/eblannft/core/Identity;->hasOverrides()Z

    move-result v1

    if-nez v1, :cond_13

    goto/16 :goto_9f

    .line 156
    :cond_13
    invoke-direct {p0, p1}, Lcom/eblannft/core/Identity;->isSelf(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    return v0

    .line 157
    :cond_1a
    iget-wide v1, p0, Lcom/eblannft/core/Identity;->applyCalls:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/eblannft/core/Identity;->applyCalls:J

    .line 160
    :try_start_21
    invoke-direct {p0, p1}, Lcom/eblannft/core/Identity;->applyWearTo(Ljava/lang/Object;)Z

    move-result v1

    .line 161
    invoke-direct {p0, p1}, Lcom/eblannft/core/Identity;->applyUsernameTo(Ljava/lang/Object;)Z

    move-result v2

    const/4 v5, 0x1

    if-eqz v2, :cond_2d

    const/4 v1, 0x1

    .line 162
    :cond_2d
    invoke-direct {p0, p1}, Lcom/eblannft/core/Identity;->applyNumberTo(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34

    const/4 v1, 0x1

    .line 164
    :cond_34
    const-string v2, "user"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_53

    if-eq v2, p1, :cond_53

    .line 166
    invoke-direct {p0, v2}, Lcom/eblannft/core/Identity;->applyWearTo(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_45

    const/4 v1, 0x1

    .line 167
    :cond_45
    invoke-direct {p0, v2}, Lcom/eblannft/core/Identity;->applyUsernameTo(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4c

    const/4 v1, 0x1

    .line 168
    :cond_4c
    invoke-direct {p0, v2}, Lcom/eblannft/core/Identity;->applyNumberTo(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_53

    const/4 v1, 0x1

    .line 171
    :cond_53
    iget-boolean v6, p0, Lcom/eblannft/core/Identity;->ratingActive:Z

    if-eqz v6, :cond_64

    iget v6, p0, Lcom/eblannft/core/Identity;->ratingValue:I

    iget v7, p0, Lcom/eblannft/core/Identity;->ratingLevel:I

    iget v8, p0, Lcom/eblannft/core/Identity;->ratingNextGoal:I

    invoke-static {p1, v6, v7, v8}, Lcom/eblannft/core/Rating;->apply(Ljava/lang/Object;III)Z

    move-result v6

    if-eqz v6, :cond_64

    const/4 v1, 0x1

    .line 173
    :cond_64
    iget v6, p0, Lcom/eblannft/core/Identity;->verificationMode:I

    if-eqz v6, :cond_7a

    .line 174
    invoke-direct {p0, p1}, Lcom/eblannft/core/Identity;->applyVerificationTo(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6f

    const/4 v1, 0x1

    :cond_6f
    if-eqz v2, :cond_7a

    if-eq v2, p1, :cond_7a

    .line 175
    invoke-direct {p0, v2}, Lcom/eblannft/core/Identity;->applyVerificationTo(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    goto :goto_7b

    :cond_7a
    move v5, v1

    :goto_7b
    if-eqz v5, :cond_83

    .line 177
    iget-wide v1, p0, Lcom/eblannft/core/Identity;->applyHits:J

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/eblannft/core/Identity;->applyHits:J

    return v5

    :cond_83
    iget-wide v1, p0, Lcom/eblannft/core/Identity;->applySkips:J

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/eblannft/core/Identity;->applySkips:J
    :try_end_88
    .catchall {:try_start_21 .. :try_end_88} :catchall_89

    return v5

    :catchall_89
    move-exception p1

    .line 180
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "applyAll: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/Identity;->lastError:Ljava/lang/String;

    :cond_9f
    :goto_9f
    return v0
.end method

.method applyToCachedUser(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 126
    :cond_4
    iget-boolean v1, p0, Lcom/eblannft/core/Identity;->wearActive:Z

    const-string v2, "emoji_status"

    if-eqz v1, :cond_23

    .line 127
    iget-object v1, p0, Lcom/eblannft/core/Identity;->cachedStatus:Ljava/lang/Object;

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/eblannft/core/Identity;->cachedStatus:Ljava/lang/Object;

    goto :goto_15

    :cond_11
    invoke-direct {p0}, Lcom/eblannft/core/Identity;->buildStatus()Ljava/lang/Object;

    move-result-object v1

    :goto_15
    if-eqz v1, :cond_22

    .line 128
    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v1, :cond_22

    invoke-static {p1, v2, v1}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_22
    return v0

    .line 131
    :cond_23
    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2f

    const/4 v0, 0x0

    invoke-static {p1, v2, v0}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2f
    return v0
.end method

.method configure(ZJLorg/json/JSONObject;Z[Ljava/lang/String;Z[Ljava/lang/String;ZIIII)V
    .registers 14

    .line 59
    iput-boolean p9, p0, Lcom/eblannft/core/Identity;->ratingActive:Z

    .line 60
    iput p10, p0, Lcom/eblannft/core/Identity;->ratingValue:I

    .line 61
    iput p11, p0, Lcom/eblannft/core/Identity;->ratingLevel:I

    .line 62
    iput p12, p0, Lcom/eblannft/core/Identity;->ratingNextGoal:I

    .line 63
    invoke-virtual {p0, p13}, Lcom/eblannft/core/Identity;->setVerificationMode(I)V

    .line 64
    iput-boolean p1, p0, Lcom/eblannft/core/Identity;->wearActive:Z

    .line 65
    iput-wide p2, p0, Lcom/eblannft/core/Identity;->wearCollectibleId:J

    .line 66
    iput-object p4, p0, Lcom/eblannft/core/Identity;->wsd:Lorg/json/JSONObject;

    const/4 p4, 0x0

    .line 67
    iput-object p4, p0, Lcom/eblannft/core/Identity;->cachedStatus:Ljava/lang/Object;

    if-eqz p1, :cond_1f

    const-wide/16 p9, 0x0

    cmp-long p1, p2, p9

    if-lez p1, :cond_1f

    .line 68
    invoke-direct {p0}, Lcom/eblannft/core/Identity;->buildStatus()Ljava/lang/Object;

    .line 70
    :cond_1f
    invoke-static {p6}, Lcom/eblannft/core/Identity;->normalizeUsernames([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    const/4 p1, 0x1

    const/4 p2, 0x0

    if-eqz p5, :cond_30

    .line 71
    iget-object p3, p0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    array-length p3, p3

    if-lez p3, :cond_30

    const/4 p3, 0x1

    goto :goto_31

    :cond_30
    const/4 p3, 0x0

    :goto_31
    iput-boolean p3, p0, Lcom/eblannft/core/Identity;->usernameActive:Z

    .line 73
    invoke-static {p8}, Lcom/eblannft/core/Identity;->normalizeNumbers([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 74
    array-length p4, p3

    if-lez p4, :cond_3d

    aget-object p3, p3, p2

    goto :goto_3f

    :cond_3d
    const-string p3, ""

    :goto_3f
    iput-object p3, p0, Lcom/eblannft/core/Identity;->numberPrimary:Ljava/lang/String;

    if-eqz p7, :cond_4c

    .line 75
    iget-object p3, p0, Lcom/eblannft/core/Identity;->numberPrimary:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_4c

    goto :goto_4d

    :cond_4c
    const/4 p1, 0x0

    :goto_4d
    iput-boolean p1, p0, Lcom/eblannft/core/Identity;->numberActive:Z

    return-void
.end method

.method describe()Ljava/lang/String;
    .registers 18

    move-object/from16 v0, p0

    .line 136
    iget-wide v1, v0, Lcom/eblannft/core/Identity;->myId:J

    iget-boolean v3, v0, Lcom/eblannft/core/Identity;->wearActive:Z

    iget-wide v4, v0, Lcom/eblannft/core/Identity;->wearCollectibleId:J

    iget-object v6, v0, Lcom/eblannft/core/Identity;->cachedStatus:Ljava/lang/Object;

    const/4 v7, 0x0

    if-eqz v6, :cond_f

    const/4 v6, 0x1

    goto :goto_10

    :cond_f
    const/4 v6, 0x0

    :goto_10
    iget-boolean v8, v0, Lcom/eblannft/core/Identity;->usernameActive:Z

    iget-object v9, v0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    array-length v9, v9

    .line 138
    iget-object v10, v0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    array-length v10, v10

    if-lez v10, :cond_2e

    iget-object v10, v0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    aget-object v7, v10, v7

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, ":"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_30

    :cond_2e
    const-string v7, ""

    :goto_30
    iget-boolean v10, v0, Lcom/eblannft/core/Identity;->numberActive:Z

    iget-object v11, v0, Lcom/eblannft/core/Identity;->numberPrimary:Ljava/lang/String;

    iget-boolean v12, v0, Lcom/eblannft/core/Identity;->ratingActive:Z

    iget v13, v0, Lcom/eblannft/core/Identity;->ratingValue:I

    iget v14, v0, Lcom/eblannft/core/Identity;->ratingLevel:I

    iget v15, v0, Lcom/eblannft/core/Identity;->verificationMode:I

    new-instance v0, Ljava/lang/StringBuilder;

    move/from16 v16, v15

    const-string v15, "myId="

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " wear="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " cid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " username="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") number="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") rating="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/L"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") verif="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method declared-synchronized disableWear()V
    .registers 4

    monitor-enter p0

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 117
    :try_start_4
    invoke-virtual {p0, v0, v1, v2}, Lcom/eblannft/core/Identity;->setWear(JLorg/json/JSONObject;)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-void

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method getVerificationMode()I
    .registers 2

    .line 85
    iget v0, p0, Lcom/eblannft/core/Identity;->verificationMode:I

    return v0
.end method

.method getWearCid()J
    .registers 3

    .line 120
    iget-wide v0, p0, Lcom/eblannft/core/Identity;->wearCollectibleId:J

    return-wide v0
.end method

.method getWsd()Lorg/json/JSONObject;
    .registers 2

    .line 121
    iget-object v0, p0, Lcom/eblannft/core/Identity;->wsd:Lorg/json/JSONObject;

    return-object v0
.end method

.method hasOverrides()Z
    .registers 2

    .line 78
    iget-boolean v0, p0, Lcom/eblannft/core/Identity;->wearActive:Z

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lcom/eblannft/core/Identity;->usernameActive:Z

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lcom/eblannft/core/Identity;->numberActive:Z

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lcom/eblannft/core/Identity;->ratingActive:Z

    if-nez v0, :cond_17

    iget v0, p0, Lcom/eblannft/core/Identity;->verificationMode:I

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    return v0

    :cond_17
    :goto_17
    const/4 v0, 0x1

    return v0
.end method

.method isWearActive()Z
    .registers 2

    .line 119
    iget-boolean v0, p0, Lcom/eblannft/core/Identity;->wearActive:Z

    return v0
.end method

.method pollCounters()Ljava/lang/String;
    .registers 10

    .line 145
    iget-wide v0, p0, Lcom/eblannft/core/Identity;->applyCalls:J

    iget-wide v2, p0, Lcom/eblannft/core/Identity;->applyHits:J

    iget-wide v4, p0, Lcom/eblannft/core/Identity;->applySkips:J

    .line 146
    iget-object v6, p0, Lcom/eblannft/core/Identity;->lastError:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_11

    const-string v6, ""

    goto :goto_22

    :cond_11
    iget-object v6, p0, Lcom/eblannft/core/Identity;->lastError:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, " err="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_22
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "calls="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hits="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " skips="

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

.method setMyId(J)V
    .registers 3

    .line 52
    iput-wide p1, p0, Lcom/eblannft/core/Identity;->myId:J

    return-void
.end method

.method declared-synchronized setNumbers(Z[Ljava/lang/String;)V
    .registers 5

    monitor-enter p0

    .line 104
    :try_start_1
    invoke-static {p2}, Lcom/eblannft/core/Identity;->normalizeNumbers([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 105
    array-length v0, p2

    const/4 v1, 0x0

    if-lez v0, :cond_c

    aget-object p2, p2, v1

    goto :goto_e

    :cond_c
    const-string p2, ""

    :goto_e
    iput-object p2, p0, Lcom/eblannft/core/Identity;->numberPrimary:Ljava/lang/String;

    if-eqz p1, :cond_1b

    .line 106
    iget-object p1, p0, Lcom/eblannft/core/Identity;->numberPrimary:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1b

    const/4 v1, 0x1

    :cond_1b
    iput-boolean v1, p0, Lcom/eblannft/core/Identity;->numberActive:Z
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 107
    monitor-exit p0

    return-void

    :catchall_1f
    move-exception p1

    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw p1
.end method

.method declared-synchronized setRating(ZIII)V
    .registers 5

    monitor-enter p0

    .line 110
    :try_start_1
    iput-boolean p1, p0, Lcom/eblannft/core/Identity;->ratingActive:Z

    .line 111
    iput p2, p0, Lcom/eblannft/core/Identity;->ratingValue:I

    .line 112
    iput p3, p0, Lcom/eblannft/core/Identity;->ratingLevel:I

    .line 113
    iput p4, p0, Lcom/eblannft/core/Identity;->ratingNextGoal:I
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    .line 114
    monitor-exit p0

    return-void

    :catchall_b
    move-exception p1

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p1
.end method

.method declared-synchronized setUsernames(Z[Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    .line 99
    :try_start_1
    invoke-static {p2}, Lcom/eblannft/core/Identity;->normalizeUsernames([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    if-eqz p1, :cond_10

    .line 100
    iget-object p1, p0, Lcom/eblannft/core/Identity;->usernameTokens:[Ljava/lang/String;

    array-length p1, p1

    if-lez p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    iput-boolean p1, p0, Lcom/eblannft/core/Identity;->usernameActive:Z
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_15

    .line 101
    monitor-exit p0

    return-void

    :catchall_15
    move-exception p1

    :try_start_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw p1
.end method

.method declared-synchronized setVerificationMode(I)V
    .registers 3

    monitor-enter p0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_9

    const/4 v0, 0x2

    if-ne p1, v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    .line 82
    :cond_9
    :goto_9
    :try_start_9
    iput p1, p0, Lcom/eblannft/core/Identity;->verificationMode:I

    .line 83
    iget p1, p0, Lcom/eblannft/core/Identity;->verificationMode:I

    if-eqz p1, :cond_16

    iget p1, p0, Lcom/eblannft/core/Identity;->verificationMode:I

    invoke-static {p1}, Lcom/eblannft/core/Verification;->build(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    iput-object p1, p0, Lcom/eblannft/core/Identity;->cachedBotVerification:Ljava/lang/Object;
    :try_end_19
    .catchall {:try_start_9 .. :try_end_19} :catchall_1b

    .line 84
    monitor-exit p0

    return-void

    :catchall_1b
    move-exception p1

    :try_start_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    throw p1
.end method

.method declared-synchronized setWear(JLorg/json/JSONObject;)V
    .registers 7

    monitor-enter p0

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    .line 89
    :goto_a
    :try_start_a
    iput-boolean v0, p0, Lcom/eblannft/core/Identity;->wearActive:Z

    .line 90
    iput-wide p1, p0, Lcom/eblannft/core/Identity;->wearCollectibleId:J

    .line 91
    iput-object p3, p0, Lcom/eblannft/core/Identity;->wsd:Lorg/json/JSONObject;

    const/4 p1, 0x0

    .line 92
    iput-object p1, p0, Lcom/eblannft/core/Identity;->cachedStatus:Ljava/lang/Object;

    .line 93
    iget-boolean p1, p0, Lcom/eblannft/core/Identity;->wearActive:Z

    if-eqz p1, :cond_1a

    invoke-direct {p0}, Lcom/eblannft/core/Identity;->buildStatus()Ljava/lang/Object;
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_1c

    .line 94
    :cond_1a
    monitor-exit p0

    return-void

    :catchall_1c
    move-exception p1

    :try_start_1d
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw p1
.end method
