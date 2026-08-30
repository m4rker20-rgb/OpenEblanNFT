.class final Lcom/eblannft/core/GiftCodec;
.super Ljava/lang/Object;
.source "GiftCodec.java"


# static fields
.field private static final SAVED:Ljava/lang/String; = "org.telegram.tgnet.tl.TL_stars$TL_savedStarGift"

.field private static final SERDATA:Ljava/lang/String; = "org.telegram.tgnet.SerializedData"

.field static lastError:Ljava/lang/String; = ""


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static deserialize(Ljava/lang/String;)Ljava/lang/Object;
    .registers 12

    const-string v0, "TLdeser: "

    const/4 v1, 0x0

    .line 26
    :try_start_3
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object p0

    .line 27
    const-string v2, "org.telegram.tgnet.tl.TL_stars$TL_savedStarGift"

    invoke-static {v2}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 28
    const-string v3, "org.telegram.tgnet.SerializedData"

    invoke-static {v3}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    if-eqz v2, :cond_9e

    if-nez v3, :cond_21

    goto/16 :goto_9e

    :cond_21
    const/4 v4, 0x1

    .line 31
    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, [B

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 34
    new-array v5, v4, [Ljava/lang/Object;

    aput-object p0, v5, v7

    invoke-virtual {v3, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 35
    invoke-static {v5}, Lcom/eblannft/core/GiftCodec;->readInt32(Ljava/lang/Object;)I

    move-result v6

    .line 36
    const-string v8, "TLdeserialize"

    const/4 v9, 0x3

    invoke-static {v2, v8, v9}, Lcom/eblannft/core/GiftCodec;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v8
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_a3

    const/4 v10, 0x2

    if-eqz v8, :cond_70

    .line 39
    :try_start_43
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v5, v9, v7

    aput-object v6, v9, v4

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v5, v9, v10

    invoke-virtual {v8, v1, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 40
    invoke-static {v5}, Lcom/eblannft/core/GiftCodec;->hasInnerGift(Ljava/lang/Object;)Z

    move-result v0
    :try_end_59
    .catchall {:try_start_43 .. :try_end_59} :catchall_5c

    if-eqz v0, :cond_70

    return-object v5

    :catchall_5c
    move-exception v5

    .line 41
    :try_start_5d
    invoke-static {v5}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    .line 45
    :cond_70
    new-array v0, v4, [Ljava/lang/Object;

    aput-object p0, v0, v7

    invoke-virtual {v3, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 46
    invoke-static {p0}, Lcom/eblannft/core/GiftCodec;->readInt32(Ljava/lang/Object;)I

    .line 47
    invoke-virtual {v2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    .line 48
    const-string v3, "readParams"

    invoke-static {v2, v3, v10}, Lcom/eblannft/core/GiftCodec;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz v2, :cond_99

    .line 50
    new-array v3, v10, [Ljava/lang/Object;

    aput-object p0, v3, v7

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object p0, v3, v4

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    invoke-static {v0}, Lcom/eblannft/core/GiftCodec;->hasInnerGift(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_99

    return-object v0

    .line 53
    :cond_99
    const-string p0, "no inner gift"

    sput-object p0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    return-object v1

    .line 29
    :cond_9e
    :goto_9e
    const-string p0, "no SAVED/SERDATA cls"

    sput-object p0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;
    :try_end_a2
    .catchall {:try_start_5d .. :try_end_a2} :catchall_a3

    return-object v1

    :catchall_a3
    move-exception p0

    .line 56
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "deserialize: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    return-object v1
.end method

.method private static findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .line 111
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    const/4 v4, 0x1

    if-ge v3, v1, :cond_23

    aget-object v5, v0, v3

    .line 112
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_20

    invoke-static {v5}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v6

    if-ne v6, p2, :cond_20

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    return-object v5

    :cond_20
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 114
    :cond_23
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    :goto_28
    if-ge v2, v0, :cond_43

    aget-object v1, p0, v2

    .line 115
    invoke-virtual {v1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    invoke-static {v1}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v3

    if-ne v3, p2, :cond_40

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    return-object v1

    :cond_40
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_43
    const/4 p0, 0x0

    return-object p0
.end method

.method private static hasInnerGift(Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 106
    :cond_4
    const-string v1, "gift"

    invoke-static {p0, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    return v0
.end method

.method private static readInt32(Ljava/lang/Object;)I
    .registers 5

    const/4 v0, 0x0

    .line 96
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "readInt32"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lcom/eblannft/core/GiftCodec;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez v1, :cond_f

    return v0

    .line 98
    :cond_f
    new-array v2, v3, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v3, v2, v0

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 99
    instance-of v1, p0, Ljava/lang/Number;

    if-eqz v1, :cond_24

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_24

    return p0

    :catchall_24
    :cond_24
    return v0
.end method

.method static serializeUniqueGift(Ljava/lang/Object;)Ljava/lang/String;
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 70
    :cond_4
    :try_start_4
    const-string v1, "org.telegram.tgnet.tl.TL_stars$TL_savedStarGift"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 71
    const-string v2, "org.telegram.tgnet.SerializedData"

    invoke-static {v2}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    if-eqz v1, :cond_a1

    if-nez v2, :cond_16

    goto/16 :goto_a1

    .line 73
    :cond_16
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3

    .line 74
    const-string v4, "gift"

    invoke-static {v3, v4, p0}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_27

    const-string p0, "ser: cannot set gift"

    sput-object p0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    return-object v0

    .line 76
    :cond_27
    const-string p0, "getObjectSize"

    const/4 v4, 0x0

    invoke-static {v1, p0, v4}, Lcom/eblannft/core/GiftCodec;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object p0

    if-eqz p0, :cond_41

    .line 77
    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {p0, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of v5, p0, Ljava/lang/Number;

    if-eqz v5, :cond_41

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_43

    :cond_41
    const/16 p0, 0x2000

    :goto_43
    const/4 v5, 0x1

    .line 78
    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v4

    invoke-virtual {v2, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    const/16 v6, 0x100

    .line 79
    invoke-static {p0, v6}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    new-array v6, v5, [Ljava/lang/Object;

    aput-object p0, v6, v4

    invoke-virtual {v2, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 80
    const-string v2, "serializeToStream"

    invoke-static {v1, v2, v5}, Lcom/eblannft/core/GiftCodec;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez v1, :cond_6d

    .line 81
    const-string p0, "ser: no serializeToStream"

    sput-object p0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    return-object v0

    .line 82
    :cond_6d
    new-array v2, v5, [Ljava/lang/Object;

    aput-object p0, v2, v4

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "toByteArray"

    invoke-static {v1, v2, v4}, Lcom/eblannft/core/GiftCodec;->findMethod(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v1

    if-nez v1, :cond_85

    .line 84
    const-string p0, "ser: no toByteArray"

    sput-object p0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    return-object v0

    .line 85
    :cond_85
    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    if-eqz p0, :cond_9c

    .line 86
    array-length v1, p0

    if-nez v1, :cond_93

    goto :goto_9c

    .line 87
    :cond_93
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 86
    :cond_9c
    :goto_9c
    const-string p0, "ser: empty bytes"

    sput-object p0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    return-object v0

    .line 72
    :cond_a1
    :goto_a1
    const-string p0, "ser: no SAVED/SERDATA cls"

    sput-object p0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;
    :try_end_a5
    .catchall {:try_start_4 .. :try_end_a5} :catchall_a6

    return-object v0

    :catchall_a6
    move-exception p0

    .line 89
    invoke-static {p0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "serialize: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    return-object v0
.end method
