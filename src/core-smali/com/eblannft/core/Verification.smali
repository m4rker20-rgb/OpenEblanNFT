.class final Lcom/eblannft/core/Verification;
.super Ljava/lang/Object;
.source "Verification.java"


# static fields
.field static final HOLD_DESC:Ljava/lang/String; = "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0432\u0435\u0440\u0438\u0444\u0438\u0446\u0438\u0440\u043e\u0432\u0430\u043d \u043e\u0440\u0433\u0430\u043d\u0438\u0437\u0430\u0446\u0438\u0435\u0439 \u00abHold\u00bb."

.field static final HOLD_ICON:J = 0x575105ab00001b5aL

.field static final MAJOR_DESC:Ljava/lang/String; = "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0432\u0435\u0440\u0438\u0444\u0438\u0446\u0438\u0440\u043e\u0432\u0430\u043d \u043e\u0440\u0433\u0430\u043d\u0438\u0437\u0430\u0446\u0438\u0435\u0439 \u00abMajor\u00bb."

.field static final MAJOR_ICON:J = 0x53807462000013c1L

.field private static final TL_BOT_VERIF:Ljava/lang/String; = "org.telegram.tgnet.tl.TL_bots$botVerification"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static build(I)Ljava/lang/Object;
    .registers 3

    .line 28
    invoke-static {p0}, Lcom/eblannft/core/Verification;->iconFor(I)J

    move-result-wide v0

    invoke-static {p0}, Lcom/eblannft/core/Verification;->descFor(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/eblannft/core/Verification;->build(JLjava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static build(JLjava/lang/String;)Ljava/lang/Object;
    .registers 8

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-gtz v3, :cond_10

    if-eqz p2, :cond_f

    .line 34
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_10

    :cond_f
    return-object v0

    .line 35
    :cond_10
    const-string v3, "org.telegram.tgnet.tl.TL_bots$botVerification"

    invoke-static {v3}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    if-nez v3, :cond_19

    return-object v0

    .line 38
    :cond_19
    :try_start_19
    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3

    .line 39
    const-string v4, "bot_id"

    invoke-static {v3, v4, v1, v2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 40
    const-string v1, "icon"

    invoke-static {v3, v1, p0, p1}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 41
    const-string p0, "description"

    if-nez p2, :cond_2d

    const-string p2, ""

    :cond_2d
    invoke-static {v3, p0, p2}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_30
    .catchall {:try_start_19 .. :try_end_30} :catchall_31

    return-object v3

    :catchall_31
    return-object v0
.end method

.method static descFor(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    .line 24
    const-string p0, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0432\u0435\u0440\u0438\u0444\u0438\u0446\u0438\u0440\u043e\u0432\u0430\u043d \u043e\u0440\u0433\u0430\u043d\u0438\u0437\u0430\u0446\u0438\u0435\u0439 \u00abHold\u00bb."

    return-object p0

    :cond_6
    const/4 v0, 0x2

    if-ne p0, v0, :cond_c

    const-string p0, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0432\u0435\u0440\u0438\u0444\u0438\u0446\u0438\u0440\u043e\u0432\u0430\u043d \u043e\u0440\u0433\u0430\u043d\u0438\u0437\u0430\u0446\u0438\u0435\u0439 \u00abMajor\u00bb."

    return-object p0

    :cond_c
    const-string p0, ""

    return-object p0
.end method

.method static iconFor(I)J
    .registers 3

    const/4 v0, 0x1

    if-ne p0, v0, :cond_9

    const-wide v0, 0x575105ab00001b5aL    # 4.093667514485554E112

    return-wide v0

    :cond_9
    const/4 v0, 0x2

    if-ne p0, v0, :cond_12

    const-wide v0, 0x53807462000013c1L    # 1.716155067032983E94

    return-wide v0

    :cond_12
    const-wide/16 v0, 0x0

    return-wide v0
.end method
