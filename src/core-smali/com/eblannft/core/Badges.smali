.class final Lcom/eblannft/core/Badges;
.super Ljava/lang/Object;
.source "Badges.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/eblannft/core/Badges$Badge;
    }
.end annotation


# instance fields
.field volatile applyHits:J

.field private volatile chatMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Lcom/eblannft/core/Badges$Badge;",
            ">;"
        }
    .end annotation
.end field

.field private volatile chatSig:Ljava/lang/String;

.field volatile count:I

.field volatile lastError:Ljava/lang/String;

.field private notifier:Lcom/eblannft/core/Notifier;

.field private volatile userMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Lcom/eblannft/core/Badges$Badge;",
            ">;"
        }
    .end annotation
.end field

.field volatile version:J


# direct methods
.method constructor <init>()V
    .registers 4

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/Badges;->userMap:Ljava/util/HashMap;

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/eblannft/core/Badges;->chatMap:Ljava/util/HashMap;

    const-wide/16 v0, 0x0

    .line 44
    iput-wide v0, p0, Lcom/eblannft/core/Badges;->version:J

    const/4 v2, 0x0

    .line 45
    iput v2, p0, Lcom/eblannft/core/Badges;->count:I

    .line 46
    iput-wide v0, p0, Lcom/eblannft/core/Badges;->applyHits:J

    .line 47
    const-string v0, ""

    iput-object v0, p0, Lcom/eblannft/core/Badges;->lastError:Ljava/lang/String;

    .line 50
    iput-object v0, p0, Lcom/eblannft/core/Badges;->chatSig:Ljava/lang/String;

    return-void
.end method

.method private static badgeForId(Ljava/util/HashMap;J)Lcom/eblannft/core/Badges$Badge;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Lcom/eblannft/core/Badges$Badge;",
            ">;J)",
            "Lcom/eblannft/core/Badges$Badge;"
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 156
    :cond_8
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/eblannft/core/Badges$Badge;

    return-object p0
.end method

.method private static chatSignature(Ljava/util/HashMap;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Lcom/eblannft/core/Badges$Badge;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 181
    invoke-virtual {p0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, ""

    return-object p0

    .line 182
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 183
    invoke-virtual {p0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 184
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/eblannft/core/Badges$Badge;

    iget-wide v3, v1, Lcom/eblannft/core/Badges$Badge;->icon:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x7c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_16

    .line 186
    :cond_42
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private stamp(Ljava/lang/Object;Lcom/eblannft/core/Badges$Badge;)Z
    .registers 12

    .line 192
    invoke-virtual {p2}, Lcom/eblannft/core/Badges$Badge;->bv()Ljava/lang/Object;

    move-result-object v0

    .line 193
    const-string v1, "bot_verification_icon"

    const-string v2, "verified"

    const-string v3, "bot_verification"

    if-eqz v0, :cond_2a

    invoke-static {p1, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_2a

    .line 194
    invoke-static {p1, v1}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v4

    iget-wide v6, p2, Lcom/eblannft/core/Badges$Badge;->icon:J

    cmp-long v8, v4, v6

    if-nez v8, :cond_2a

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 195
    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    const/4 p1, 0x0

    return p1

    .line 199
    :cond_2a
    iget-wide v4, p2, Lcom/eblannft/core/Badges$Badge;->icon:J

    invoke-static {p1, v1, v4, v5}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result p2

    const/4 v1, 0x1

    if-eqz v0, :cond_40

    .line 200
    invoke-static {p1, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v0, :cond_40

    .line 201
    invoke-static {p1, v3, v0}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    const/4 p2, 0x1

    .line 203
    :cond_40
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 204
    invoke-static {p1, v2, v0}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_55

    return v1

    :cond_55
    return p2
.end method


# virtual methods
.method apply(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 122
    :cond_4
    iget-object v1, p0, Lcom/eblannft/core/Badges;->userMap:Ljava/util/HashMap;

    .line 123
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d

    return v0

    .line 125
    :cond_d
    const-string v2, "id"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v1, v3, v4}, Lcom/eblannft/core/Badges;->badgeForId(Ljava/util/HashMap;J)Lcom/eblannft/core/Badges$Badge;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_21

    .line 126
    invoke-direct {p0, p1, v3}, Lcom/eblannft/core/Badges;->stamp(Ljava/lang/Object;Lcom/eblannft/core/Badges$Badge;)Z

    move-result v3

    if-eqz v3, :cond_21

    const/4 v0, 0x1

    .line 127
    :cond_21
    const-string v3, "user"

    invoke-static {p1, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_3c

    if-eq v3, p1, :cond_3c

    .line 129
    invoke-static {v3, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v1, v5, v6}, Lcom/eblannft/core/Badges;->badgeForId(Ljava/util/HashMap;J)Lcom/eblannft/core/Badges$Badge;

    move-result-object p1

    if-eqz p1, :cond_3c

    .line 130
    invoke-direct {p0, v3, p1}, Lcom/eblannft/core/Badges;->stamp(Ljava/lang/Object;Lcom/eblannft/core/Badges$Badge;)Z

    move-result p1

    if-eqz p1, :cond_3c

    goto :goto_3d

    :cond_3c
    move v4, v0

    :goto_3d
    if-eqz v4, :cond_46

    .line 132
    iget-wide v0, p0, Lcom/eblannft/core/Badges;->applyHits:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/Badges;->applyHits:J

    :cond_46
    return v4
.end method

.method applyChat(Ljava/lang/Object;)Z
    .registers 11

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 141
    :cond_4
    iget-object v1, p0, Lcom/eblannft/core/Badges;->chatMap:Ljava/util/HashMap;

    .line 142
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d

    return v0

    .line 143
    :cond_d
    const-string v2, "id"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-nez v6, :cond_1a

    return v0

    .line 145
    :cond_1a
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/eblannft/core/Badges$Badge;

    if-nez v4, :cond_31

    neg-long v4, v2

    .line 146
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/eblannft/core/Badges$Badge;

    :cond_31
    const-wide v7, -0xe8d4a51000L

    if-nez v4, :cond_44

    sub-long v4, v7, v2

    .line 147
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/eblannft/core/Badges$Badge;

    :cond_44
    if-nez v4, :cond_54

    if-gez v6, :cond_54

    add-long/2addr v2, v7

    .line 148
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/eblannft/core/Badges$Badge;

    :cond_54
    if-nez v4, :cond_57

    return v0

    .line 150
    :cond_57
    invoke-direct {p0, p1, v4}, Lcom/eblannft/core/Badges;->stamp(Ljava/lang/Object;Lcom/eblannft/core/Badges$Badge;)Z

    move-result p1

    if-eqz p1, :cond_64

    .line 151
    iget-wide v0, p0, Lcom/eblannft/core/Badges;->applyHits:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/Badges;->applyHits:J

    :cond_64
    return p1
.end method

.method bindNotifier(Lcom/eblannft/core/Notifier;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcom/eblannft/core/Badges;->notifier:Lcom/eblannft/core/Notifier;

    return-void
.end method

.method hasUser(J)Z
    .registers 7

    .line 57
    iget-object v0, p0, Lcom/eblannft/core/Badges;->userMap:Ljava/util/HashMap;

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-eqz v3, :cond_14

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

.method iconForEntity(Ljava/lang/Object;)J
    .registers 12

    const-wide/16 v0, 0x0

    if-nez p1, :cond_5

    return-wide v0

    .line 163
    :cond_5
    const-string v2, "id"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-nez v4, :cond_10

    return-wide v0

    .line 165
    :cond_10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    .line 166
    const-string v5, "Chat"

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_30

    const-string v5, "Channel"

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_29

    goto :goto_30

    .line 175
    :cond_29
    iget-object p1, p0, Lcom/eblannft/core/Badges;->userMap:Ljava/util/HashMap;

    invoke-static {p1, v2, v3}, Lcom/eblannft/core/Badges;->badgeForId(Ljava/util/HashMap;J)Lcom/eblannft/core/Badges$Badge;

    move-result-object p1

    goto :goto_6d

    .line 169
    :cond_30
    :goto_30
    iget-object p1, p0, Lcom/eblannft/core/Badges;->chatMap:Ljava/util/HashMap;

    .line 170
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/eblannft/core/Badges$Badge;

    if-nez v5, :cond_49

    neg-long v5, v2

    .line 171
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/eblannft/core/Badges$Badge;

    :cond_49
    const-wide v6, -0xe8d4a51000L

    if-nez v5, :cond_5c

    sub-long v8, v6, v2

    .line 172
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/eblannft/core/Badges$Badge;

    :cond_5c
    if-nez v5, :cond_6c

    if-gez v4, :cond_6c

    add-long/2addr v2, v6

    .line 173
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/eblannft/core/Badges$Badge;

    goto :goto_6d

    :cond_6c
    move-object p1, v5

    :goto_6d
    if-eqz p1, :cond_71

    .line 177
    iget-wide v0, p1, Lcom/eblannft/core/Badges$Badge;->icon:J

    :cond_71
    return-wide v0
.end method

.method isEmpty()Z
    .registers 2

    .line 54
    iget-object v0, p0, Lcom/eblannft/core/Badges;->userMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/eblannft/core/Badges;->chatMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method poll()Ljava/lang/String;
    .registers 11

    .line 209
    iget v0, p0, Lcom/eblannft/core/Badges;->count:I

    iget-object v1, p0, Lcom/eblannft/core/Badges;->userMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    iget-object v2, p0, Lcom/eblannft/core/Badges;->chatMap:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    iget-wide v3, p0, Lcom/eblannft/core/Badges;->version:J

    iget-wide v5, p0, Lcom/eblannft/core/Badges;->applyHits:J

    .line 211
    iget-object v7, p0, Lcom/eblannft/core/Badges;->lastError:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1d

    const-string v7, ""

    goto :goto_2e

    :cond_1d
    iget-object v7, p0, Lcom/eblannft/core/Badges;->lastError:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, " err="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_2e
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "badges="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, "(u="

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " c="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") v="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " hits="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method size()I
    .registers 3

    .line 55
    iget-object v0, p0, Lcom/eblannft/core/Badges;->userMap:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    iget-object v1, p0, Lcom/eblannft/core/Badges;->chatMap:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method declared-synchronized updateFromJson(Ljava/lang/String;)Z
    .registers 25

    move-object/from16 v1, p0

    monitor-enter p0

    .line 64
    :try_start_3
    new-instance v0, Lorg/json/JSONObject;

    move-object/from16 v3, p1

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 65
    const-string v3, "badges"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 66
    iget-object v3, v1, Lcom/eblannft/core/Badges;->userMap:Ljava/util/HashMap;

    iget-object v4, v1, Lcom/eblannft/core/Badges;->chatMap:Ljava/util/HashMap;

    .line 67
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 68
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    const/4 v7, 0x1

    if-eqz v0, :cond_125

    const/4 v8, 0x0

    .line 70
    :goto_22
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_125

    .line 71
    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_32

    :goto_2e
    const/16 v16, 0x0

    goto/16 :goto_121

    .line 73
    :cond_32
    const-string v10, "enabled"

    invoke-virtual {v9, v10, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_3b

    goto :goto_2e

    .line 74
    :cond_3b
    const-string v10, "entity_type"

    const-string v11, "user"

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_57

    .line 75
    const-string v11, "chat"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_55

    const-string v11, "channel"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_57

    :cond_55
    const/4 v10, 0x1

    goto :goto_58

    :cond_57
    const/4 v10, 0x0

    .line 76
    :goto_58
    const-string v11, "entity_id"

    const-wide/16 v12, 0x0

    invoke-virtual {v9, v11, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    cmp-long v11, v14, v12

    if-nez v11, :cond_9c

    .line 78
    const-string v11, "key"
    :try_end_66
    .catchall {:try_start_3 .. :try_end_66} :catchall_15e

    const/16 v16, 0x0

    :try_start_68
    const-string v2, ""

    invoke-virtual {v9, v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_72

    const/4 v11, -0x1

    goto :goto_78

    :cond_72
    const/16 v11, 0x3a

    .line 79
    invoke-virtual {v2, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11
    :try_end_78
    .catchall {:try_start_68 .. :try_end_78} :catchall_15c

    :goto_78
    if-lez v11, :cond_9e

    add-int/lit8 v11, v11, 0x1

    .line 81
    :try_start_7c
    invoke-virtual {v2, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_7c .. :try_end_88} :catch_88
    .catchall {:try_start_7c .. :try_end_88} :catchall_15c

    .line 82
    :catch_88
    :try_start_88
    const-string v11, "chat"

    invoke-virtual {v2, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_98

    const-string v11, "channel"

    invoke-virtual {v2, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9e

    :cond_98
    move-wide/from16 v18, v14

    const/4 v10, 0x1

    goto :goto_a0

    :cond_9c
    const/16 v16, 0x0

    :cond_9e
    move-wide/from16 v18, v14

    .line 85
    :goto_a0
    const-string v2, "icon_emoji_id"

    invoke-virtual {v9, v2, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    cmp-long v2, v14, v12

    if-gtz v2, :cond_b0

    .line 86
    const-string v2, "icon"

    invoke-virtual {v9, v2, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    :cond_b0
    move-wide/from16 v20, v14

    .line 87
    const-string v2, "text"

    const-string v11, ""

    invoke-virtual {v9, v2, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_c6

    .line 88
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_c3

    goto :goto_c6

    :cond_c3
    :goto_c3
    move-object/from16 v22, v2

    goto :goto_cf

    :cond_c6
    :goto_c6
    const-string v2, "description"

    const-string v11, ""

    invoke-virtual {v9, v2, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_c3

    :goto_cf
    cmp-long v2, v18, v12

    if-eqz v2, :cond_121

    cmp-long v9, v20, v12

    if-lez v9, :cond_121

    if-eqz v22, :cond_121

    .line 89
    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_e0

    goto :goto_121

    :cond_e0
    if-nez v10, :cond_e5

    if-gtz v2, :cond_e5

    goto :goto_121

    :cond_e5
    if-eqz v10, :cond_e9

    move-object v2, v4

    goto :goto_ea

    :cond_e9
    move-object v2, v3

    :goto_ea
    if-eqz v10, :cond_ee

    move-object v9, v6

    goto :goto_ef

    :cond_ee
    move-object v9, v5

    :goto_ef
    if-eqz v2, :cond_fc

    .line 93
    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/eblannft/core/Badges$Badge;

    goto :goto_fd

    :cond_fc
    const/4 v2, 0x0

    .line 94
    :goto_fd
    new-instance v17, Lcom/eblannft/core/Badges$Badge;

    invoke-direct/range {v17 .. v22}, Lcom/eblannft/core/Badges$Badge;-><init>(JJLjava/lang/String;)V

    move-object/from16 v11, v17

    move-object/from16 v10, v22

    if-eqz v2, :cond_11a

    .line 95
    iget-wide v12, v2, Lcom/eblannft/core/Badges$Badge;->icon:J

    cmp-long v14, v12, v20

    if-nez v14, :cond_11a

    iget-object v12, v2, Lcom/eblannft/core/Badges$Badge;->text:Ljava/lang/String;

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_11a

    iget-object v2, v2, Lcom/eblannft/core/Badges$Badge;->cachedBv:Ljava/lang/Object;

    iput-object v2, v11, Lcom/eblannft/core/Badges$Badge;->cachedBv:Ljava/lang/Object;

    .line 96
    :cond_11a
    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v9, v2, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_121
    :goto_121
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_22

    :cond_125
    const/16 v16, 0x0

    .line 99
    iput-object v5, v1, Lcom/eblannft/core/Badges;->userMap:Ljava/util/HashMap;

    iput-object v6, v1, Lcom/eblannft/core/Badges;->chatMap:Ljava/util/HashMap;

    .line 100
    invoke-virtual {v5}, Ljava/util/HashMap;->size()I

    move-result v0

    invoke-virtual {v6}, Ljava/util/HashMap;->size()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v1, Lcom/eblannft/core/Badges;->count:I

    .line 101
    iget-wide v2, v1, Lcom/eblannft/core/Badges;->version:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, v1, Lcom/eblannft/core/Badges;->version:J

    .line 105
    invoke-static {v6}, Lcom/eblannft/core/Badges;->chatSignature(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object v0

    .line 106
    iget-object v2, v1, Lcom/eblannft/core/Badges;->chatSig:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15a

    .line 107
    iput-object v0, v1, Lcom/eblannft/core/Badges;->chatSig:Ljava/lang/String;

    .line 108
    iget-object v0, v1, Lcom/eblannft/core/Badges;->notifier:Lcom/eblannft/core/Notifier;

    if-eqz v0, :cond_15a

    invoke-virtual {v6}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0
    :try_end_153
    .catchall {:try_start_88 .. :try_end_153} :catchall_15c

    if-nez v0, :cond_15a

    .line 109
    :try_start_155
    iget-object v0, v1, Lcom/eblannft/core/Badges;->notifier:Lcom/eblannft/core/Notifier;

    invoke-virtual {v0}, Lcom/eblannft/core/Notifier;->reloadDialogs()V
    :try_end_15a
    .catchall {:try_start_155 .. :try_end_15a} :catchall_15a

    .line 112
    :catchall_15a
    :cond_15a
    monitor-exit p0

    return v7

    :catchall_15c
    move-exception v0

    goto :goto_161

    :catchall_15e
    move-exception v0

    const/16 v16, 0x0

    .line 114
    :goto_161
    :try_start_161
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "update: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/Badges;->lastError:Ljava/lang/String;
    :try_end_17a
    .catchall {:try_start_161 .. :try_end_17a} :catchall_17c

    .line 115
    monitor-exit p0

    return v16

    :catchall_17c
    move-exception v0

    :try_start_17d
    monitor-exit p0
    :try_end_17e
    .catchall {:try_start_17d .. :try_end_17e} :catchall_17c

    throw v0
.end method
