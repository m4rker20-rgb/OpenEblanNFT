.class final Lcom/eblannft/core/Rating;
.super Ljava/lang/Object;
.source "Rating.java"


# static fields
.field private static final RATING_CLASSES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x3

    .line 14
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "org.telegram.tgnet.tl.TL_stars$Tl_starsRating"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "org.telegram.tgnet.tl.TL_stars$TL_starsRating"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "org.telegram.tgnet.TLRPC$TL_starsRating"

    aput-object v2, v0, v1

    sput-object v0, Lcom/eblannft/core/Rating;->RATING_CLASSES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static apply(Ljava/lang/Object;III)Z
    .registers 16

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 26
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "stars_rating"

    invoke-static {v1, v2}, Lcom/eblannft/core/Refl;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const-string v3, "starsRating"

    if-nez v1, :cond_32

    .line 27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, v3}, Lcom/eblannft/core/Refl;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    if-eqz v1, :cond_1d

    goto :goto_32

    .line 28
    :cond_1d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v4, "userfull"

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_32

    return v0

    .line 31
    :cond_32
    :goto_32
    invoke-static {p0, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3c

    .line 32
    invoke-static {p0, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    :cond_3c
    const-wide/32 v4, 0x20000

    .line 35
    const-string v6, "flags2"

    if-eqz v1, :cond_65

    const-string v7, "stars"

    .line 36
    invoke-static {v1, v7}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v7

    int-to-long v9, p1

    cmp-long v11, v7, v9

    if-nez v11, :cond_65

    const-string v7, "level"

    .line 37
    invoke-static {v1, v7}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v7

    int-to-long v9, p2

    cmp-long v11, v7, v9

    if-nez v11, :cond_65

    .line 38
    invoke-static {p0, v6}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v7

    and-long/2addr v7, v4

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-eqz v11, :cond_65

    return v0

    :cond_65
    const/4 v7, 0x1

    if-nez v1, :cond_7b

    .line 42
    invoke-static {p1, p2, p3}, Lcom/eblannft/core/Rating;->createRatingObj(III)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_82

    .line 44
    invoke-static {p0, v2, p1}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_81

    .line 45
    invoke-static {p0, v3, p1}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_82

    goto :goto_81

    .line 48
    :cond_7b
    invoke-static {v1, p1, p2, p3}, Lcom/eblannft/core/Rating;->applyToRatingObj(Ljava/lang/Object;III)Z

    move-result p1

    if-eqz p1, :cond_82

    :cond_81
    :goto_81
    const/4 v0, 0x1

    .line 52
    :cond_82
    invoke-static {p0, v6}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide p1

    or-long v1, p1, v4

    cmp-long p3, v1, p1

    if-eqz p3, :cond_93

    .line 54
    invoke-static {p0, v6, v1, v2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result p0

    if-eqz p0, :cond_93

    return v7

    :cond_93
    return v0
.end method

.method private static applyToRatingObj(Ljava/lang/Object;III)Z
    .registers 10

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 73
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 74
    const-string v2, "starsrating"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "stars"

    const-string v3, "level"

    if-nez v1, :cond_32

    .line 75
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, v3}, Lcom/eblannft/core/Refl;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    if-nez v1, :cond_32

    .line 76
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, v2}, Lcom/eblannft/core/Refl;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    if-eqz v1, :cond_31

    goto :goto_32

    :cond_31
    return v0

    .line 78
    :cond_32
    :goto_32
    invoke-static {p2, p3, p1}, Lcom/eblannft/core/Rating;->computeFloor(III)J

    move-result-wide v0

    int-to-long v4, p2

    .line 80
    invoke-static {p0, v3, v4, v5}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result p2

    .line 81
    const-string v3, "current_level_stars"

    invoke-static {p0, v3, v0, v1}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result v3

    const-string v4, "currentLevelStars"

    invoke-static {p0, v4, v0, v1}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result v0

    or-int/2addr v0, v3

    const/4 v1, 0x1

    if-eqz v0, :cond_4c

    const/4 p2, 0x1

    :cond_4c
    int-to-long v3, p1

    .line 82
    invoke-static {p0, v2, v3, v4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_54

    const/4 p2, 0x1

    :cond_54
    int-to-long v2, p3

    .line 83
    const-string p1, "next_level_stars"

    invoke-static {p0, p1, v2, v3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result p1

    const-string p3, "nextLevelStars"

    invoke-static {p0, p3, v2, v3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result p3

    or-int/2addr p1, p3

    if-eqz p1, :cond_65

    const/4 p2, 0x1

    .line 84
    :cond_65
    const-string p1, "flags"

    invoke-static {p0, p1}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    or-long/2addr v4, v2

    cmp-long p3, v4, v2

    if-eqz p3, :cond_79

    .line 86
    invoke-static {p0, p1, v4, v5}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result p0

    if-eqz p0, :cond_79

    return v1

    :cond_79
    return p2
.end method

.method static computeFloor(III)J
    .registers 7

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    if-le p0, v2, :cond_23

    if-gt p1, v2, :cond_8

    goto :goto_23

    .line 93
    :cond_8
    invoke-static {p0, v2}, Ljava/lang/Math;->max(II)I

    move-result p0

    div-int p0, p1, p0

    invoke-static {p0, v2}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-long v2, p0

    int-to-long p0, p1

    sub-long/2addr p0, v2

    .line 94
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    int-to-long v0, p2

    cmp-long p2, p0, v0

    if-lez p2, :cond_22

    .line 95
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    :cond_22
    return-wide p0

    :cond_23
    :goto_23
    return-wide v0
.end method

.method private static createRatingObj(III)Ljava/lang/Object;
    .registers 7

    .line 59
    sget-object v0, Lcom/eblannft/core/Rating;->RATING_CLASSES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_1a

    aget-object v3, v0, v2

    .line 60
    invoke-static {v3}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    if-nez v3, :cond_f

    goto :goto_17

    .line 63
    :cond_f
    :try_start_f
    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3

    .line 64
    invoke-static {v3, p0, p1, p2}, Lcom/eblannft/core/Rating;->applyToRatingObj(Ljava/lang/Object;III)Z
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_17

    return-object v3

    :catchall_17
    :goto_17
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_1a
    const/4 p0, 0x0

    return-object p0
.end method
