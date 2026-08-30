.class final Lcom/eblannft/core/Notifier;
.super Ljava/lang/Object;
.source "Notifier.java"


# static fields
.field private static final AU:Ljava/lang/String; = "org.telegram.messenger.AndroidUtilities"

.field private static final MC:Ljava/lang/String; = "org.telegram.messenger.MessagesController"

.field private static final NC:Ljava/lang/String; = "org.telegram.messenger.NotificationCenter"

.field private static final UC:Ljava/lang/String; = "org.telegram.messenger.UserConfig"

.field private static final USER:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$User"


# instance fields
.field private final identity:Lcom/eblannft/core/Identity;

.field lastError:Ljava/lang/String;

.field private volatile lastPostMs:J

.field private final myId:J

.field posts:J

.field refreshes:J


# direct methods
.method static bridge synthetic -$$Nest$fgetmyId(Lcom/eblannft/core/Notifier;)J
    .registers 3

    iget-wide v0, p0, Lcom/eblannft/core/Notifier;->myId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mdoRefresh(Lcom/eblannft/core/Notifier;)V
    .registers 1

    invoke-direct {p0}, Lcom/eblannft/core/Notifier;->doRefresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpost(Lcom/eblannft/core/Notifier;Ljava/lang/Object;I[Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/eblannft/core/Notifier;->post(Ljava/lang/Object;I[Ljava/lang/Object;)V

    return-void
.end method

.method constructor <init>(JLcom/eblannft/core/Identity;)V
    .registers 6

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 21
    iput-wide v0, p0, Lcom/eblannft/core/Notifier;->refreshes:J

    .line 22
    iput-wide v0, p0, Lcom/eblannft/core/Notifier;->posts:J

    .line 23
    iput-wide v0, p0, Lcom/eblannft/core/Notifier;->lastPostMs:J

    .line 24
    const-string v0, ""

    iput-object v0, p0, Lcom/eblannft/core/Notifier;->lastError:Ljava/lang/String;

    .line 26
    iput-wide p1, p0, Lcom/eblannft/core/Notifier;->myId:J

    iput-object p3, p0, Lcom/eblannft/core/Notifier;->identity:Lcom/eblannft/core/Identity;

    return-void
.end method

.method private doRefresh()V
    .registers 13

    .line 90
    iget-wide v0, p0, Lcom/eblannft/core/Notifier;->refreshes:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/Notifier;->refreshes:J

    .line 91
    const-string v0, "org.telegram.messenger.UserConfig"

    const-string v1, "selectedAccount"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    .line 93
    new-array v3, v1, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v4, v5, v2

    const-string v4, "org.telegram.messenger.MessagesController"

    const-string v6, "getInstance"

    invoke-static {v4, v6, v3, v5}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_2b

    const/4 v5, 0x0

    goto :goto_41

    .line 95
    :cond_2b
    new-array v5, v1, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v2

    iget-wide v7, p0, Lcom/eblannft/core/Notifier;->myId:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    new-array v8, v1, [Ljava/lang/Object;

    aput-object v7, v8, v2

    const-string v7, "getUser"

    invoke-static {v3, v7, v5, v8}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    :goto_41
    const/4 v7, 0x2

    if-eqz v5, :cond_85

    .line 97
    iget-object v8, p0, Lcom/eblannft/core/Notifier;->identity:Lcom/eblannft/core/Identity;

    invoke-virtual {v8, v5}, Lcom/eblannft/core/Identity;->applyToCachedUser(Ljava/lang/Object;)Z

    .line 98
    const-string v8, "org.telegram.tgnet.TLRPC$User"

    invoke-static {v8}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    if-eqz v8, :cond_85

    const/4 v9, 0x3

    .line 100
    new-array v10, v9, [Ljava/lang/Class;

    aput-object v8, v10, v2

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v1

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v11, v10, v7

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v5, v9, v2

    sget-object v11, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v11, v9, v1

    sget-object v11, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v11, v9, v7

    const-string v11, "putUser"

    invoke-static {v3, v11, v10, v9}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_85

    .line 103
    new-array v9, v7, [Ljava/lang/Class;

    aput-object v8, v9, v2

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v9, v1

    new-array v8, v7, [Ljava/lang/Object;

    aput-object v5, v8, v2

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v10, v8, v1

    invoke-static {v3, v11, v9, v8}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    :cond_85
    new-array v8, v1, [Ljava/lang/Class;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v9, v8, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v9, v1, [Ljava/lang/Object;

    aput-object v0, v9, v2

    const-string v0, "org.telegram.messenger.NotificationCenter"

    invoke-static {v0, v6, v8, v9}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_9c

    goto :goto_10a

    .line 112
    :cond_9c
    const-string v8, "UPDATE_MASK_EMOJI_STATUS"

    const/high16 v9, 0x80000

    invoke-static {v4, v8, v9}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v8

    const-string v9, "UPDATE_MASK_NAME"

    invoke-static {v4, v9, v7}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    or-int/2addr v4, v8

    .line 113
    const-string v8, "updateInterfaces"

    invoke-static {v0, v8, v2}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v9, v1, [Ljava/lang/Object;

    aput-object v4, v9, v2

    invoke-direct {p0, v6, v8, v9}, Lcom/eblannft/core/Notifier;->post(Ljava/lang/Object;I[Ljava/lang/Object;)V

    if-eqz v5, :cond_cb

    .line 114
    const-string v4, "userEmojiStatusUpdated"

    invoke-static {v0, v4, v2}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    new-array v8, v1, [Ljava/lang/Object;

    aput-object v5, v8, v2

    invoke-direct {p0, v6, v4, v8}, Lcom/eblannft/core/Notifier;->post(Ljava/lang/Object;I[Ljava/lang/Object;)V

    .line 115
    :cond_cb
    const-string v4, "mainUserInfoChanged"

    invoke-static {v0, v4, v2}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    new-array v5, v2, [Ljava/lang/Object;

    invoke-direct {p0, v6, v4, v5}, Lcom/eblannft/core/Notifier;->post(Ljava/lang/Object;I[Ljava/lang/Object;)V

    .line 122
    new-array v4, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    iget-wide v8, p0, Lcom/eblannft/core/Notifier;->myId:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v8, v1, [Ljava/lang/Object;

    aput-object v5, v8, v2

    const-string v5, "getUserFull"

    invoke-static {v3, v5, v4, v8}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_10a

    .line 124
    iget-object v4, p0, Lcom/eblannft/core/Notifier;->identity:Lcom/eblannft/core/Identity;

    invoke-virtual {v4, v3}, Lcom/eblannft/core/Identity;->applyAll(Ljava/lang/Object;)Z

    .line 125
    const-string v4, "userInfoDidLoad"

    invoke-static {v0, v4, v2}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_10a

    .line 126
    iget-wide v4, p0, Lcom/eblannft/core/Notifier;->myId:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    new-array v5, v7, [Ljava/lang/Object;

    aput-object v4, v5, v2

    aput-object v3, v5, v1

    invoke-direct {p0, v6, v0, v5}, Lcom/eblannft/core/Notifier;->post(Ljava/lang/Object;I[Ljava/lang/Object;)V

    :cond_10a
    :goto_10a
    return-void
.end method

.method private post(Ljava/lang/Object;I[Ljava/lang/Object;)V
    .registers 9

    if-gtz p2, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x2

    .line 132
    new-array v1, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-class v2, [Ljava/lang/Object;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    .line 133
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p2, v0, v3

    aput-object p3, v0, v4

    .line 132
    const-string p2, "postNotificationName"

    invoke-static {p1, p2, v1, v0}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method postUserInfo(Ljava/lang/Object;)V
    .registers 9

    if-nez p1, :cond_3

    goto :goto_11

    .line 36
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 37
    iget-wide v2, p0, Lcom/eblannft/core/Notifier;->lastPostMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v6, v2, v4

    if-gez v6, :cond_12

    :goto_11
    return-void

    .line 38
    :cond_12
    iput-wide v0, p0, Lcom/eblannft/core/Notifier;->lastPostMs:J

    .line 39
    new-instance v0, Lcom/eblannft/core/Notifier$1;

    invoke-direct {v0, p0, p1}, Lcom/eblannft/core/Notifier$1;-><init>(Lcom/eblannft/core/Notifier;Ljava/lang/Object;)V

    .line 53
    const-string p1, "org.telegram.messenger.AndroidUtilities"

    invoke-static {p1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_33

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/Runnable;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v4

    const-string v0, "runOnUIThread"

    invoke-static {p1, v0, v2, v1}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 54
    :cond_33
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method refresh()V
    .registers 7

    .line 77
    new-instance v0, Lcom/eblannft/core/Notifier$3;

    invoke-direct {v0, p0}, Lcom/eblannft/core/Notifier$3;-><init>(Lcom/eblannft/core/Notifier;)V

    .line 82
    const-string v1, "org.telegram.messenger.AndroidUtilities"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    if-eqz v2, :cond_1f

    const/4 v2, 0x1

    .line 83
    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Runnable;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    const-string v0, "runOnUIThread"

    invoke-static {v1, v0, v3, v2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 85
    :cond_1f
    :try_start_1f
    invoke-direct {p0}, Lcom/eblannft/core/Notifier;->doRefresh()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    return-void

    :catchall_23
    move-exception v0

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "refreshInline: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/Notifier;->lastError:Ljava/lang/String;

    return-void
.end method

.method reloadDialogs()V
    .registers 7

    .line 61
    new-instance v0, Lcom/eblannft/core/Notifier$2;

    invoke-direct {v0, p0}, Lcom/eblannft/core/Notifier$2;-><init>(Lcom/eblannft/core/Notifier;)V

    .line 72
    const-string v1, "org.telegram.messenger.AndroidUtilities"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    if-eqz v2, :cond_1f

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Runnable;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    const-string v0, "runOnUIThread"

    invoke-static {v1, v0, v3, v2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 73
    :cond_1f
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
