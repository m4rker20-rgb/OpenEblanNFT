.class final Lcom/eblannft/core/GiftHook;
.super Ljava/lang/Object;
.source "GiftHook.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/eblannft/core/GiftHook$Tok;,
        Lcom/eblannft/core/GiftHook$Inj;,
        Lcom/eblannft/core/GiftHook$ForeignCache;
    }
.end annotation


# static fields
.field private static final ACTION_TOKENS:[Ljava/lang/String;

.field private static final AU:Ljava/lang/String; = "org.telegram.messenger.AndroidUtilities"

.field private static final CONN:Ljava/lang/String; = "org.telegram.tgnet.ConnectionsManager"

.field private static final CONN_ALT:Ljava/lang/String; = "org.telegram.messenger.ConnectionsManager"

.field private static final EBLANNFT_TAB_GROUP_ID:I = 0x65626c6e

.field private static final FOREIGN_CACHE_MAX:I = 0x60

.field private static final GIFT_SHEET:Ljava/lang/String; = "org.telegram.ui.Gifts.GiftSheet"

.field private static final HIDE_FIELDS:[Ljava/lang/String;

.field private static final MAX_SANE_STARS:J = 0x4c4b40L

.field private static final MC:Ljava/lang/String; = "org.telegram.messenger.MessagesController"

.field private static final NESTED_FIELDS:[Ljava/lang/String;

.field private static final ORDER_FIELDS:[Ljava/lang/String;

.field private static final PIN_FIELDS:[Ljava/lang/String;

.field private static final RECIPIENT_FIELDS:[Ljava/lang/String;

.field private static final REQ_DELEGATE:Ljava/lang/String; = "org.telegram.tgnet.RequestDelegate"

.field private static final RESALE_BUY_GUARD_TTL_MS:J = 0x1770L

.field private static final SAVED_ID_FIELDS:[Ljava/lang/String;

.field private static final SELF_GIFTS_REFRESH_TTL_MS:J = 0x1d4c0L

.field private static final SEND_GIFT_SHEET:Ljava/lang/String; = "org.telegram.ui.Gifts.SendGiftSheet"

.field private static final STARS_CTRL:Ljava/lang/String; = "org.telegram.ui.Stars.StarsController"

.field private static final STARS_PER_TON:D = 220.0

.field private static final STAR_GIFT_SHEET:Ljava/lang/String; = "org.telegram.ui.Stars.StarGiftSheet"

.field private static final TABS_FACTORY:Ljava/lang/String; = "org.telegram.ui.Gifts.GiftSheet$Tabs$Factory"

.field private static final TL_BOOL_TRUE:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_boolTrue"

.field private static final TL_PEER_CHANNEL:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_peerChannel"

.field private static final TL_PEER_USER:Ljava/lang/String; = "org.telegram.tgnet.TLRPC$TL_peerUser"

.field private static final UC:Ljava/lang/String; = "org.telegram.messenger.UserConfig"

.field private static final UNIQUE_ID_FIELDS:[Ljava/lang/String;

.field private static final UTIL_CALLBACK:Ljava/lang/String; = "org.telegram.messenger.Utilities$Callback"


# instance fields
.field private volatile _asTabsMethod:Ljava/lang/reflect/Method;

.field private volatile _pickerAdapter:Ljava/lang/Object;

.field private volatile _tabCallbackProxy:Ljava/lang/Object;

.field private _tabLabels:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field actionFaked:J

.field actionMatched:J

.field actionSeen:J

.field actionWrapped:J

.field balGuardHits:J

.field buyAdded:J

.field buySeen:J

.field private final dzCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field enriched:J

.field private entries:[Lorg/json/JSONObject;

.field private final foreignCache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Lcom/eblannft/core/GiftHook$ForeignCache;",
            ">;"
        }
    .end annotation
.end field

.field foreignInjectCalls:J

.field foreignInjected:J

.field private final foreignPrepareInFlight:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field foreignSavedSeen:J

.field foreignWrapped:J

.field private final giftFromUids:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field giftsInvalidated:J

.field private volatile haveInjectedSelf:Z

.field private identity:Lcom/eblannft/core/Identity;

.field injectCalls:J

.field private volatile injected:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Inj;",
            ">;"
        }
    .end annotation
.end field

.field injectedTotal:J

.field invalSeen:J

.field invalSkipped:J

.field lastActionName:Ljava/lang/String;

.field lastActionReq:Ljava/lang/String;

.field lastActionStatus:Ljava/lang/String;

.field lastBuyDiag:Ljava/lang/String;

.field lastError:Ljava/lang/String;

.field lastInjectDiag:Ljava/lang/String;

.field private lastInvalAllowedMs:J

.field lastOrderDiag:Ljava/lang/String;

.field lastPinDiag:Ljava/lang/String;

.field lastReq:Ljava/lang/String;

.field lastResellDiag:Ljava/lang/String;

.field lastSendDiag:Ljava/lang/String;

.field lastTransferDiag:Ljava/lang/String;

.field lastTransferTo:J

.field lastWearCid:J

.field lastWearStatus:Ljava/lang/String;

.field maxInjectMs:J

.field private volatile myId:J

.field private notifier:Lcom/eblannft/core/Notifier;

.field private volatile ourIdsBuilt:Z

.field private final ourSavedIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final ourSlugs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final ourUniqueIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field ownerSet:J

.field pickerFills:J

.field private volatile pickerVisualMode:Z

.field private volatile pickerWarnShown:Z

.field pinApplied:J

.field private pinPersistDirty:Z

.field private final pinPersistLock:Ljava/lang/Object;

.field private pinPersistQueued:Z

.field private reqDelegateCls:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field resaleApplied:J

.field private volatile resaleBuyGuardMs:J

.field resellSeen:J

.field resellSet:J

.field private final resolveTried:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private reveal:Lcom/eblannft/core/GiftReveal;

.field savedReqSeen:J

.field selfMatched:J

.field sendDelivered:J

.field sendMatched:J

.field sendReqSeen:J

.field sendSeen:J

.field private final spamBarHidden:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private store:Lcom/eblannft/core/Store;

.field private sync:Lcom/eblannft/core/SyncClient;

.field tabsInjected:J

.field totalInjectMs:J

.field transferMatched:J

.field transferSeen:J

.field private final unhooks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/robv/android/xposed/XC_MethodHook$Unhook;",
            ">;"
        }
    .end annotation
.end field

.field valueSet:J

.field wearApplied:J

.field wearCleared:J

.field wearReqSeen:J

.field wrapped:J


# direct methods
.method static bridge synthetic -$$Nest$fget_pickerAdapter(Lcom/eblannft/core/GiftHook;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/eblannft/core/GiftHook;->_pickerAdapter:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetforeignCache(Lcom/eblannft/core/GiftHook;)Ljava/util/LinkedHashMap;
    .registers 1

    iget-object p0, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetforeignPrepareInFlight(Lcom/eblannft/core/GiftHook;)Ljava/util/HashSet;
    .registers 1

    iget-object p0, p0, Lcom/eblannft/core/GiftHook;->foreignPrepareInFlight:Ljava/util/HashSet;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpickerVisualMode(Lcom/eblannft/core/GiftHook;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/eblannft/core/GiftHook;->pickerVisualMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpinPersistDirty(Lcom/eblannft/core/GiftHook;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/eblannft/core/GiftHook;->pinPersistDirty:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpinPersistLock(Lcom/eblannft/core/GiftHook;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/eblannft/core/GiftHook;->pinPersistLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetreveal(Lcom/eblannft/core/GiftHook;)Lcom/eblannft/core/GiftReveal;
    .registers 1

    iget-object p0, p0, Lcom/eblannft/core/GiftHook;->reveal:Lcom/eblannft/core/GiftReveal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstore(Lcom/eblannft/core/GiftHook;)Lcom/eblannft/core/Store;
    .registers 1

    iget-object p0, p0, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsync(Lcom/eblannft/core/GiftHook;)Lcom/eblannft/core/SyncClient;
    .registers 1

    iget-object p0, p0, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputpickerVisualMode(Lcom/eblannft/core/GiftHook;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/eblannft/core/GiftHook;->pickerVisualMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpinPersistDirty(Lcom/eblannft/core/GiftHook;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/eblannft/core/GiftHook;->pinPersistDirty:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpinPersistQueued(Lcom/eblannft/core/GiftHook;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/eblannft/core/GiftHook;->pinPersistQueued:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mbuyPersist(Lcom/eblannft/core/GiftHook;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;JJZ)V
    .registers 13

    invoke-direct/range {p0 .. p12}, Lcom/eblannft/core/GiftHook;->buyPersist(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;JJZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoResolveSender(Lcom/eblannft/core/GiftHook;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->doResolveSender(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mforeignWrappersFor(Lcom/eblannft/core/GiftHook;JLorg/json/JSONObject;)Ljava/util/List;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/eblannft/core/GiftHook;->foreignWrappersFor(JLorg/json/JSONObject;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minject(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/GiftHook;->inject(Ljava/lang/Object;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minjectForeign(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;JZ)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/eblannft/core/GiftHook;->injectForeign(Ljava/lang/Object;JZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minjectModeTabs(Lcom/eblannft/core/GiftHook;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->injectModeTabs(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minterceptBuy(Lcom/eblannft/core/GiftHook;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->interceptBuy(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minterceptResell(Lcom/eblannft/core/GiftHook;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->interceptResell(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minterceptSendGift(Lcom/eblannft/core/GiftHook;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->interceptSendGift(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minterceptSendSheet(Lcom/eblannft/core/GiftHook;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->interceptSendSheet(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minterceptTransfer(Lcom/eblannft/core/GiftHook;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->interceptTransfer(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minvokeCallbackSuccess(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->invokeCallbackSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minvokeOriginal(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/eblannft/core/GiftHook;->invokeOriginal(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misCallback1(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->isCallback1(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misCallback2(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->isCallback2(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmaybeHideSpamBar(Lcom/eblannft/core/GiftHook;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/GiftHook;->maybeHideSpamBar(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeSkipInvalidate(Lcom/eblannft/core/GiftHook;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->maybeSkipInvalidate(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnewBoolTrue(Lcom/eblannft/core/GiftHook;)Ljava/lang/Object;
    .registers 1

    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->newBoolTrue()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monSend(Lcom/eblannft/core/GiftHook;Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/GiftHook;->onSend(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrebuildPicker(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/eblannft/core/GiftHook;->rebuildPicker(Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreloadProfileGifts(Lcom/eblannft/core/GiftHook;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/GiftHook;->reloadProfileGifts(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresaleBuyGuardActive(Lcom/eblannft/core/GiftHook;)Z
    .registers 1

    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->resaleBuyGuardActive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrunCallback2(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/eblannft/core/GiftHook;->runCallback2(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendGiftDeliver(Lcom/eblannft/core/GiftHook;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Z)V
    .registers 8

    invoke-direct/range {p0 .. p7}, Lcom/eblannft/core/GiftHook;->sendGiftDeliver(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtransferPushRemove(Lcom/eblannft/core/GiftHook;Lorg/json/JSONObject;JLjava/lang/String;J)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/eblannft/core/GiftHook;->transferPushRemove(Lorg/json/JSONObject;JLjava/lang/String;J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smfindSingleNumericMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;
    .registers 2

    invoke-static {p0, p1}, Lcom/eblannft/core/GiftHook;->findSingleNumericMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sminvokeNumeric(Ljava/lang/reflect/Method;Ljava/lang/Object;J)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/eblannft/core/GiftHook;->invokeNumeric(Ljava/lang/reflect/Method;Ljava/lang/Object;J)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 16

    const/16 v0, 0xa

    .line 140
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "saved_id"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "savedId"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "savedID"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "saved_gift_id"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "savedGiftId"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    const-string v2, "savedStarGiftId"

    const/4 v8, 0x5

    aput-object v2, v1, v8

    const-string v2, "msg_id"

    const/4 v9, 0x6

    aput-object v2, v1, v9

    const-string v2, "msgId"

    const/4 v10, 0x7

    aput-object v2, v1, v10

    const-string v2, "message_id"

    const/16 v11, 0x8

    aput-object v2, v1, v11

    const-string v2, "messageId"

    const/16 v12, 0x9

    aput-object v2, v1, v12

    sput-object v1, Lcom/eblannft/core/GiftHook;->SAVED_ID_FIELDS:[Ljava/lang/String;

    .line 141
    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "collectible_id"

    aput-object v2, v1, v3

    const-string v2, "unique_id"

    aput-object v2, v1, v4

    const-string v2, "gift_unique_id"

    aput-object v2, v1, v5

    const-string v2, "giftUniqueId"

    aput-object v2, v1, v6

    sput-object v1, Lcom/eblannft/core/GiftHook;->UNIQUE_ID_FIELDS:[Ljava/lang/String;

    .line 142
    new-array v1, v7, [Ljava/lang/String;

    const-string v2, "stargift"

    aput-object v2, v1, v3

    const-string v2, "stargifts"

    aput-object v2, v1, v4

    const-string v2, "order"

    aput-object v2, v1, v5

    const-string v13, "gifts"

    aput-object v13, v1, v6

    sput-object v1, Lcom/eblannft/core/GiftHook;->NESTED_FIELDS:[Ljava/lang/String;

    const/16 v1, 0xe

    .line 143
    new-array v1, v1, [Ljava/lang/String;

    const-string v13, "hide"

    aput-object v13, v1, v3

    const-string v13, "unhide"

    aput-object v13, v1, v4

    const-string v13, "pin"

    aput-object v13, v1, v5

    const-string v13, "unpin"

    aput-object v13, v1, v6

    aput-object v2, v1, v7

    const-string v13, "reorder"

    aput-object v13, v1, v8

    const-string v13, "sort"

    aput-object v13, v1, v9

    const-string v14, "unsave"

    aput-object v14, v1, v10

    const-string v14, "remove"

    aput-object v14, v1, v11

    const-string v14, "visible"

    aput-object v14, v1, v12

    const-string v14, "show"

    aput-object v14, v1, v0

    const/16 v14, 0xb

    const-string v15, "transfer"

    aput-object v15, v1, v14

    const/16 v14, 0xc

    const-string v15, "convert"

    aput-object v15, v1, v14

    const/16 v14, 0xd

    const-string v15, "upgrade"

    aput-object v15, v1, v14

    sput-object v1, Lcom/eblannft/core/GiftHook;->ACTION_TOKENS:[Ljava/lang/String;

    .line 144
    new-array v1, v8, [Ljava/lang/String;

    const-string v14, "pinned_to_top"

    aput-object v14, v1, v3

    const-string v14, "pinnedToTop"

    aput-object v14, v1, v4

    const-string v14, "pinned"

    aput-object v14, v1, v5

    const-string v14, "is_pinned"

    aput-object v14, v1, v6

    const-string v14, "isPinned"

    aput-object v14, v1, v7

    sput-object v1, Lcom/eblannft/core/GiftHook;->PIN_FIELDS:[Ljava/lang/String;

    .line 145
    new-array v1, v7, [Ljava/lang/String;

    const-string v14, "hidden"

    aput-object v14, v1, v3

    const-string v14, "is_hidden"

    aput-object v14, v1, v4

    const-string v14, "isHidden"

    aput-object v14, v1, v5

    const-string v14, "unsaved"

    aput-object v14, v1, v6

    sput-object v1, Lcom/eblannft/core/GiftHook;->HIDE_FIELDS:[Ljava/lang/String;

    .line 146
    new-array v1, v0, [Ljava/lang/String;

    aput-object v2, v1, v3

    const-string v2, "position"

    aput-object v2, v1, v4

    aput-object v13, v1, v5

    const-string v2, "sort_id"

    aput-object v2, v1, v6

    const-string v2, "sortId"

    aput-object v2, v1, v7

    const-string v2, "rank"

    aput-object v2, v1, v8

    const-string v2, "pinned_order"

    aput-object v2, v1, v9

    const-string v2, "pinnedOrder"

    aput-object v2, v1, v10

    const-string v2, "pinned_index"

    aput-object v2, v1, v11

    const-string v2, "pinnedIndex"

    aput-object v2, v1, v12

    sput-object v1, Lcom/eblannft/core/GiftHook;->ORDER_FIELDS:[Ljava/lang/String;

    .line 149
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "to_id"

    aput-object v1, v0, v3

    const-string v1, "toId"

    aput-object v1, v0, v4

    const-string v1, "to_peer"

    aput-object v1, v0, v5

    const-string v1, "toPeer"

    aput-object v1, v0, v6

    const-string v1, "recipient"

    aput-object v1, v0, v7

    const-string v1, "to_user"

    aput-object v1, v0, v8

    const-string v1, "toUser"

    aput-object v1, v0, v9

    const-string v1, "peer"

    aput-object v1, v0, v10

    const-string v1, "user_id"

    aput-object v1, v0, v11

    const-string v1, "userId"

    aput-object v1, v0, v12

    sput-object v0, Lcom/eblannft/core/GiftHook;->RECIPIENT_FIELDS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(J)V
    .registers 10

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/eblannft/core/GiftHook;->pickerVisualMode:Z

    .line 44
    iput-boolean v0, p0, Lcom/eblannft/core/GiftHook;->pickerWarnShown:Z

    .line 56
    new-array v1, v0, [Lorg/json/JSONObject;

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->entries:[Lorg/json/JSONObject;

    .line 59
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    const-wide/16 v1, 0x0

    .line 68
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->foreignSavedSeen:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->foreignWrapped:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->foreignInjectCalls:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->foreignInjected:J

    .line 71
    new-instance v3, Lcom/eblannft/core/GiftHook$1;

    const/high16 v4, 0x3f400000    # 0.75f

    const/4 v5, 0x1

    const/16 v6, 0x10

    invoke-direct {v3, p0, v6, v4, v5}, Lcom/eblannft/core/GiftHook$1;-><init>(Lcom/eblannft/core/GiftHook;IFZ)V

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    .line 80
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->foreignPrepareInFlight:Ljava/util/HashSet;

    .line 83
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->pinPersistLock:Ljava/lang/Object;

    .line 84
    iput-boolean v0, p0, Lcom/eblannft/core/GiftHook;->pinPersistQueued:Z

    .line 85
    iput-boolean v0, p0, Lcom/eblannft/core/GiftHook;->pinPersistDirty:Z

    .line 89
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->dzCache:Ljava/util/HashMap;

    .line 99
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->sendReqSeen:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->savedReqSeen:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->selfMatched:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->wrapped:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->injectCalls:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->injectedTotal:J

    .line 100
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->enriched:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->ownerSet:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->valueSet:J

    .line 101
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->totalInjectMs:J

    .line 102
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->wearReqSeen:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->wearApplied:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->wearCleared:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->lastWearCid:J

    .line 103
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->actionSeen:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->actionMatched:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->actionWrapped:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->actionFaked:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->pinApplied:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->giftsInvalidated:J

    .line 104
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->transferSeen:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->transferMatched:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->lastTransferTo:J

    .line 105
    const-string v3, ""

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastTransferDiag:Ljava/lang/String;

    .line 106
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->resellSeen:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->resellSet:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->resaleApplied:J

    .line 107
    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastResellDiag:Ljava/lang/String;

    .line 108
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->buySeen:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->buyAdded:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->balGuardHits:J

    .line 109
    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastBuyDiag:Ljava/lang/String;

    .line 110
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->pickerFills:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->tabsInjected:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->sendSeen:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->sendMatched:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->sendDelivered:J

    .line 111
    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    .line 112
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->resaleBuyGuardMs:J

    .line 120
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->invalSeen:J

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->invalSkipped:J

    .line 121
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->lastInvalAllowedMs:J

    .line 122
    iput-boolean v0, p0, Lcom/eblannft/core/GiftHook;->haveInjectedSelf:Z

    .line 124
    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastReq:Ljava/lang/String;

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastWearStatus:Ljava/lang/String;

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastActionReq:Ljava/lang/String;

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastActionStatus:Ljava/lang/String;

    .line 125
    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastPinDiag:Ljava/lang/String;

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastInjectDiag:Ljava/lang/String;

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastActionName:Ljava/lang/String;

    iput-object v3, p0, Lcom/eblannft/core/GiftHook;->lastOrderDiag:Ljava/lang/String;

    .line 129
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->ourSavedIds:Ljava/util/Set;

    .line 130
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->ourUniqueIds:Ljava/util/Set;

    .line 131
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->ourSlugs:Ljava/util/Set;

    .line 132
    iput-boolean v0, p0, Lcom/eblannft/core/GiftHook;->ourIdsBuilt:Z

    .line 137
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/GiftHook;->giftFromUids:Ljava/util/Set;

    .line 138
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/GiftHook;->spamBarHidden:Ljava/util/Set;

    .line 2571
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/GiftHook;->resolveTried:Ljava/util/Set;

    .line 163
    iput-wide p1, p0, Lcom/eblannft/core/GiftHook;->myId:J

    return-void
.end method

.method private acquireGiftsList(Ljava/lang/Object;Z)Ljava/lang/Object;
    .registers 10

    const/4 v0, 0x2

    .line 1928
    new-array v1, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    iget-wide v5, p0, Lcom/eblannft/core/GiftHook;->myId:J

    .line 1929
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v3

    aput-object v5, v0, v4

    .line 1928
    const-string v2, "getProfileGiftsList"

    invoke-static {p1, v2, v1, v0}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_26

    goto :goto_3d

    :cond_26
    if-eqz p2, :cond_3d

    .line 1931
    new-array p2, v4, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v0, p2, v3

    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->myId:J

    .line 1932
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Object;

    aput-object v0, v1, v3

    .line 1931
    invoke-static {p1, v2, p2, v1}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_3d
    :goto_3d
    return-object v0
.end method

.method private addToken(Ljava/lang/Object;Ljava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Tok;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_3

    goto :goto_4d

    .line 2050
    :cond_3
    sget-object v0, Lcom/eblannft/core/GiftHook;->SAVED_ID_FIELDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    const-wide/16 v4, 0x0

    if-ge v3, v1, :cond_1a

    aget-object v6, v0, v3

    invoke-static {p1, v6}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6

    cmp-long v8, v6, v4

    if-lez v8, :cond_17

    goto :goto_1b

    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_1a
    move-wide v6, v4

    .line 2051
    :goto_1b
    sget-object v0, Lcom/eblannft/core/GiftHook;->UNIQUE_ID_FIELDS:[Ljava/lang/String;

    array-length v1, v0

    :goto_1e
    if-ge v2, v1, :cond_2e

    aget-object v3, v0, v2

    invoke-static {p1, v3}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v3, v8, v4

    if-lez v3, :cond_2b

    goto :goto_2f

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :cond_2e
    move-wide v8, v4

    .line 2052
    :goto_2f
    const-string v0, "slug"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3c

    .line 2053
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3e

    :cond_3c
    const-string p1, ""

    :goto_3e
    cmp-long v0, v6, v4

    if-gtz v0, :cond_4e

    cmp-long v0, v8, v4

    if-gtz v0, :cond_4e

    .line 2054
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4d

    goto :goto_4e

    :cond_4d
    :goto_4d
    return-void

    :cond_4e
    :goto_4e
    new-instance v4, Lcom/eblannft/core/GiftHook$Tok;

    move-wide v5, v6

    move-wide v7, v8

    move-object v9, p1

    invoke-direct/range {v4 .. v9}, Lcom/eblannft/core/GiftHook$Tok;-><init>(JJLjava/lang/String;)V

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private applyChannelResale(Ljava/lang/Object;Ljava/util/List;JJ)Z
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Tok;",
            ">;JJ)Z"
        }
    .end annotation

    move-object/from16 v1, p0

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    .line 415
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    const/4 v2, 0x0

    if-nez v0, :cond_c

    return v2

    .line 416
    :cond_c
    invoke-direct/range {p0 .. p1}, Lcom/eblannft/core/GiftHook;->extractChannelSignedId(Ljava/lang/Object;)J

    move-result-wide v3

    const-wide/16 v9, 0x0

    cmp-long v0, v3, v9

    if-ltz v0, :cond_17

    return v2

    .line 418
    :cond_17
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    invoke-virtual {v0, v3, v4}, Lcom/eblannft/core/SyncClient;->getCachedRecord(J)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_20

    return v2

    .line 420
    :cond_20
    const-string v11, "gifts"

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_29

    return v2

    :cond_29
    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 423
    :goto_2b
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_a8

    if-nez v11, :cond_a8

    .line 424
    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-nez v13, :cond_40

    move-wide/from16 v19, v9

    const/16 v16, 0x0

    :cond_3d
    move/from16 p1, v12

    goto :goto_a2

    .line 426
    :cond_40
    const-string v14, "saved_id"

    invoke-virtual {v13, v14, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    const/16 v16, 0x0

    const-string v2, "unique_id"

    invoke-virtual {v13, v2, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v17

    .line 427
    const-string v2, "slug"

    move-wide/from16 v19, v9

    const-string v9, ""

    invoke-virtual {v13, v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 428
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_5c
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/eblannft/core/GiftHook$Tok;

    move/from16 p1, v12

    move-object/from16 v21, v13

    .line 429
    iget-wide v12, v10, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    cmp-long v22, v12, v19

    if-lez v22, :cond_7e

    iget-wide v12, v10, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    cmp-long v22, v12, v14

    if-eqz v22, :cond_9a

    iget-wide v12, v10, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    cmp-long v22, v12, v17

    if-eqz v22, :cond_9a

    :cond_7e
    iget-wide v12, v10, Lcom/eblannft/core/GiftHook$Tok;->uniqueId:J

    cmp-long v22, v12, v19

    if-lez v22, :cond_8a

    iget-wide v12, v10, Lcom/eblannft/core/GiftHook$Tok;->uniqueId:J

    cmp-long v22, v12, v17

    if-eqz v22, :cond_9a

    :cond_8a
    iget-object v12, v10, Lcom/eblannft/core/GiftHook$Tok;->slug:Ljava/lang/String;

    .line 431
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_9d

    iget-object v10, v10, Lcom/eblannft/core/GiftHook$Tok;->slug:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9d

    :cond_9a
    move-object/from16 v11, v21

    goto :goto_a2

    :cond_9d
    move/from16 v12, p1

    move-object/from16 v13, v21

    goto :goto_5c

    :goto_a2
    add-int/lit8 v12, p1, 0x1

    move-wide/from16 v9, v19

    const/4 v2, 0x0

    goto :goto_2b

    :cond_a8
    move-wide/from16 v19, v9

    const/16 v16, 0x0

    if-nez v11, :cond_af

    return v16

    .line 435
    :cond_af
    iget-wide v9, v1, Lcom/eblannft/core/GiftHook;->resellSeen:J

    const-wide/16 v12, 0x1

    add-long/2addr v9, v12

    iput-wide v9, v1, Lcom/eblannft/core/GiftHook;->resellSeen:J

    .line 437
    const-string v0, "resale_config"

    const/4 v9, 0x1

    cmp-long v2, v5, v19

    if-gtz v2, :cond_ca

    cmp-long v10, v7, v19

    if-gtz v10, :cond_ca

    .line 438
    :try_start_c1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v11, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_ec

    .line 440
    :cond_ca
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    if-lez v2, :cond_d6

    .line 441
    const-string v14, "stars"

    invoke-virtual {v10, v14, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_d6
    cmp-long v14, v7, v19

    if-lez v14, :cond_e9

    .line 442
    const-string v14, "nanoton"

    invoke-virtual {v10, v14, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v14, "ton_only"

    if-gtz v2, :cond_e5

    const/4 v2, 0x1

    goto :goto_e6

    :cond_e5
    const/4 v2, 0x0

    :goto_e6
    invoke-virtual {v10, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 443
    :cond_e9
    invoke-virtual {v11, v0, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_ec
    .catchall {:try_start_c1 .. :try_end_ec} :catchall_117

    .line 448
    :goto_ec
    invoke-direct {v1, v3, v4, v11}, Lcom/eblannft/core/GiftHook;->channelWrapperForEntry(JLorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_fd

    .line 449
    const-string v2, "gift"

    invoke-static {v0, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_fd

    invoke-direct {v1, v0, v11}, Lcom/eblannft/core/GiftHook;->applyResale(Ljava/lang/Object;Lorg/json/JSONObject;)V

    .line 450
    :cond_fd
    iget-wide v14, v1, Lcom/eblannft/core/GiftHook;->resellSet:J

    add-long/2addr v14, v12

    iput-wide v14, v1, Lcom/eblannft/core/GiftHook;->resellSet:J

    .line 452
    new-instance v10, Ljava/lang/Thread;

    new-instance v0, Lcom/eblannft/core/GiftHook$6;

    move-wide v2, v3

    move-object v4, v11

    invoke-direct/range {v0 .. v8}, Lcom/eblannft/core/GiftHook$6;-><init>(Lcom/eblannft/core/GiftHook;JLorg/json/JSONObject;JJ)V

    const-string v2, "eblannft-ch-resell"

    invoke-direct {v10, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 464
    invoke-virtual {v10, v9}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 465
    invoke-virtual {v10}, Ljava/lang/Thread;->start()V

    return v9

    :catchall_117
    move-exception v0

    .line 445
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "chResellPatch: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return v16
.end method

.method private applyPinOrderFromRequest(Ljava/lang/Object;)V
    .registers 20

    move-object/from16 v0, p0

    .line 1809
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move-object/from16 v3, p1

    .line 1810
    invoke-direct {v0, v3, v1, v2}, Lcom/eblannft/core/GiftHook;->collectOrderedTokens(Ljava/lang/Object;Ljava/util/List;I)V

    .line 1811
    invoke-direct {v0, v1}, Lcom/eblannft/core/GiftHook;->buildPinDiag(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/eblannft/core/GiftHook;->lastPinDiag:Ljava/lang/String;

    .line 1814
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1815
    invoke-direct {v0}, Lcom/eblannft/core/GiftHook;->injectedList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_22
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/eblannft/core/GiftHook$Inj;

    .line 1816
    invoke-direct {v0, v7, v1}, Lcom/eblannft/core/GiftHook;->tokenPosition(Lcom/eblannft/core/GiftHook$Inj;Ljava/util/List;)I

    move-result v8

    if-lez v8, :cond_36

    const/4 v10, 0x1

    goto :goto_37

    :cond_36
    const/4 v10, 0x0

    :goto_37
    if-eqz v10, :cond_3b

    add-int/lit8 v6, v6, 0x1

    :cond_3b
    if-eqz v10, :cond_3f

    int-to-long v13, v8

    goto :goto_41

    :cond_3f
    const-wide/16 v13, 0x0

    :goto_41
    const-wide/16 v15, 0x0

    .line 1820
    iget-wide v11, v7, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "@"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, " "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1821
    iget-object v8, v7, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    invoke-static {v8, v10}, Lcom/eblannft/core/GiftHook;->setPinned(Ljava/lang/Object;Z)V

    cmp-long v8, v13, v15

    if-eqz v8, :cond_7c

    .line 1823
    sget-object v8, Lcom/eblannft/core/GiftHook;->ORDER_FIELDS:[Ljava/lang/String;

    array-length v11, v8

    const/4 v12, 0x0

    :goto_65
    if-ge v12, v11, :cond_7c

    aget-object v9, v8, v12

    iget-object v15, v7, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    invoke-static {v15, v9}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    if-eqz v15, :cond_77

    iget-object v8, v7, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    invoke-static {v8, v9, v13, v14}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    goto :goto_7c

    :cond_77
    add-int/lit8 v12, v12, 0x1

    const-wide/16 v15, 0x0

    goto :goto_65

    .line 1825
    :cond_7c
    :goto_7c
    iget-object v8, v7, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    const-string v9, "pinned_override"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    .line 1826
    iget-object v11, v7, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    invoke-virtual {v11, v9, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    .line 1827
    iget-object v12, v7, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    const-string v15, "order_hint"

    move-object/from16 v17, v3

    const-wide/16 v2, 0x0

    invoke-virtual {v12, v15, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    if-eqz v8, :cond_9e

    if-ne v11, v10, :cond_9e

    cmp-long v8, v2, v13

    if-eqz v8, :cond_ab

    .line 1829
    :cond_9e
    :try_start_9e
    iget-object v2, v7, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    invoke-virtual {v2, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object v2, v7, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    invoke-virtual {v2, v15, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_a8
    .catchall {:try_start_9e .. :try_end_a8} :catchall_aa

    const/4 v5, 0x1

    goto :goto_ab

    :catchall_aa
    nop

    :cond_ab
    :goto_ab
    move-object/from16 v3, v17

    const/4 v2, 0x0

    goto/16 :goto_22

    :cond_b0
    move-object/from16 v17, v3

    if-eqz v5, :cond_bb

    .line 1834
    iget-object v2, v0, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-eqz v2, :cond_bb

    const-string v2, "persist-queued"

    goto :goto_c2

    :cond_bb
    if-eqz v5, :cond_c0

    const-string v2, "no-store"

    goto :goto_c2

    :cond_c0
    const-string v2, "nochange"

    :goto_c2
    if-eqz v5, :cond_cb

    .line 1835
    iget-object v3, v0, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-eqz v3, :cond_cb

    invoke-direct {v0}, Lcom/eblannft/core/GiftHook;->schedulePinPersist()V

    .line 1836
    :cond_cb
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual/range {v17 .. v17}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "pin[tok="

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " matched="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " pos{"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "} "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/eblannft/core/GiftHook;->lastActionStatus:Ljava/lang/String;

    if-eqz v5, :cond_115

    .line 1837
    iget-wide v1, v0, Lcom/eblannft/core/GiftHook;->pinApplied:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/eblannft/core/GiftHook;->pinApplied:J

    .line 1842
    :cond_115
    invoke-direct {v0}, Lcom/eblannft/core/GiftHook;->invalidateSelfGifts()V

    return-void
.end method

.method private applyResale(Ljava/lang/Object;Lorg/json/JSONObject;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_da

    .line 3056
    invoke-static {v1}, Lcom/eblannft/core/GiftHook;->isUnique(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    goto/16 :goto_da

    .line 3057
    :cond_e
    const-string v2, "resale_config"

    move-object/from16 v3, p2

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_21

    .line 3058
    const-string v5, "stars"

    invoke-virtual {v2, v5, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    goto :goto_22

    :cond_21
    move-wide v5, v3

    :goto_22
    if-eqz v2, :cond_2b

    .line 3059
    const-string v7, "nanoton"

    invoke-virtual {v2, v7, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    goto :goto_2c

    :cond_2b
    move-wide v7, v3

    :goto_2c
    const/4 v9, 0x0

    if-eqz v2, :cond_38

    .line 3060
    const-string v10, "ton_only"

    invoke-virtual {v2, v10, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_38

    const/4 v9, 0x1

    .line 3061
    :cond_38
    const-string v2, "flags"

    invoke-static {v1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v10

    .line 3062
    const-string v12, "resale_ton_only"

    const-string v13, "resell_stars"

    const-string v14, "resell_amount"

    cmp-long v15, v5, v3

    if-gtz v15, :cond_5f

    cmp-long v16, v7, v3

    if-gtz v16, :cond_5f

    const/4 v5, 0x0

    .line 3066
    invoke-static {v1, v14, v5}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 3067
    invoke-static {v1, v13, v3, v4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 3068
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v12, v3}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    const-wide/16 v3, -0x91

    and-long/2addr v3, v10

    .line 3069
    invoke-static {v1, v2, v3, v4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    return-void

    :cond_5f
    const-wide v16, 0x406b800000000000L    # 220.0

    const-wide v18, 0x41cdcd6500000000L    # 1.0E9

    move-wide/from16 v20, v3

    const-wide/16 v3, 0x1

    if-gtz v15, :cond_7c

    long-to-double v5, v7

    div-double v5, v5, v18

    mul-double v5, v5, v16

    .line 3073
    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    :cond_7c
    cmp-long v15, v7, v20

    if-gtz v15, :cond_89

    long-to-double v7, v5

    div-double v7, v7, v16

    mul-double v7, v7, v18

    .line 3074
    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    .line 3075
    :cond_89
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 3076
    const-string v16, "org.telegram.tgnet.tl.TL_stars$TL_starsAmount"

    move-wide/from16 v17, v3

    invoke-static/range {v16 .. v16}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 3077
    const-string v4, "amount"

    if-eqz v3, :cond_a0

    invoke-static {v3, v4, v5, v6}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3078
    :cond_a0
    const-string v3, "org.telegram.tgnet.tl.TL_stars$TL_starsTonAmount"

    invoke-static {v3}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_ae

    .line 3079
    invoke-static {v3, v4, v7, v8}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3080
    :cond_ae
    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_b5

    goto :goto_da

    .line 3081
    :cond_b5
    invoke-static {v1, v14, v15}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 3082
    invoke-static {v1, v13, v5, v6}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    if-eqz v9, :cond_c0

    .line 3083
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_c2

    :cond_c0
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_c2
    invoke-static {v1, v12, v3}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    const-wide/16 v3, 0x10

    or-long/2addr v3, v10

    if-eqz v9, :cond_ce

    const-wide/16 v3, 0x90

    or-long/2addr v3, v10

    goto :goto_d1

    :cond_ce
    const-wide/16 v5, -0x81

    and-long/2addr v3, v5

    .line 3086
    :goto_d1
    invoke-static {v1, v2, v3, v4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 3087
    iget-wide v1, v0, Lcom/eblannft/core/GiftHook;->resaleApplied:J

    add-long v1, v1, v17

    iput-wide v1, v0, Lcom/eblannft/core/GiftHook;->resaleApplied:J

    :cond_da
    :goto_da
    return-void
.end method

.method private applyResaleUpdate(Lcom/eblannft/core/GiftHook$Inj;JJ)Z
    .registers 16

    .line 501
    iget-object v0, p1, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    const/4 v1, 0x0

    .line 503
    const-string v2, "resale_config"

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    cmp-long v6, p2, v4

    if-gtz v6, :cond_1d

    cmp-long v7, p4, v4

    if-gtz v7, :cond_1d

    .line 504
    :try_start_10
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_18
    .catchall {:try_start_10 .. :try_end_18} :catchall_19

    goto :goto_3f

    :catchall_19
    move-exception v0

    move-object p1, v0

    move-object v5, p0

    goto :goto_64

    .line 506
    :cond_1d
    :try_start_1d
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_61

    if-lez v6, :cond_29

    .line 507
    :try_start_24
    const-string v8, "stars"

    invoke-virtual {v7, v8, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_29
    cmp-long v8, p4, v4

    if-lez v8, :cond_3c

    .line 508
    const-string v4, "nanoton"

    invoke-virtual {v7, v4, p4, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "ton_only"

    if-gtz v6, :cond_38

    const/4 v5, 0x1

    goto :goto_39

    :cond_38
    const/4 v5, 0x0

    :goto_39
    invoke-virtual {v7, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_3c
    .catchall {:try_start_24 .. :try_end_3c} :catchall_19

    .line 509
    :cond_3c
    :try_start_3c
    invoke-virtual {v0, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_61

    .line 512
    :goto_3f
    iget-object p1, p1, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    invoke-direct {p0, p1, v0}, Lcom/eblannft/core/GiftHook;->applyResale(Ljava/lang/Object;Lorg/json/JSONObject;)V

    .line 513
    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->resellSet:J

    const-wide/16 v4, 0x1

    add-long/2addr v0, v4

    iput-wide v0, p0, Lcom/eblannft/core/GiftHook;->resellSet:J

    .line 514
    new-instance p1, Ljava/lang/Thread;

    new-instance v4, Lcom/eblannft/core/GiftHook$7;

    move-object v5, p0

    move-wide v6, p2

    move-wide v8, p4

    invoke-direct/range {v4 .. v9}, Lcom/eblannft/core/GiftHook$7;-><init>(Lcom/eblannft/core/GiftHook;JJ)V

    const-string p2, "eblannft-resell"

    invoke-direct {p1, v4, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 523
    invoke-virtual {p1, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 524
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return v3

    :catchall_61
    move-exception v0

    move-object v5, p0

    move-object p1, v0

    .line 511
    :goto_64
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "resellPatch: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v5, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return v1
.end method

.method private applyTonStorage(Ljava/lang/Object;Lorg/json/JSONObject;J)V
    .registers 12

    if-nez p1, :cond_3

    goto :goto_4b

    .line 3103
    :cond_3
    const-string v0, "ton_address"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    move-object v0, v1

    goto :goto_13

    .line 3104
    :cond_f
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 3105
    :goto_13
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, "host_id"

    const-string v4, "gift_address"

    const-string v5, "owner_name"

    const-string v6, "owner_address"

    if-eqz v2, :cond_2f

    .line 3106
    invoke-static {p1, v6, v1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 3107
    invoke-static {p1, v4, v1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 3108
    invoke-static {p1, v5, v1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    const/4 p2, 0x0

    .line 3109
    invoke-static {p1, v3, p2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    return-void

    .line 3112
    :cond_2f
    invoke-static {p1, v6, v0}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 3113
    invoke-static {p1, v5, v0}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 3114
    invoke-direct {p0, p2, p1}, Lcom/eblannft/core/GiftHook;->synthTonAddress(Lorg/json/JSONObject;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v4, p2}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    const-wide/16 v0, 0x0

    cmp-long p2, p3, v0

    if-lez p2, :cond_4b

    .line 3117
    invoke-direct {p0, p3, p4}, Lcom/eblannft/core/GiftHook;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_4b

    .line 3118
    invoke-static {p1, v3, p2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    :cond_4b
    :goto_4b
    return-void
.end method

.method private applyValue(Ljava/lang/Object;Lorg/json/JSONObject;)Z
    .registers 13

    .line 3166
    const-string v0, "amount"

    const-string v1, ""

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8a

    .line 3167
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    goto/16 :goto_8a

    .line 3169
    :cond_17
    :try_start_17
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, ","

    const-string v3, "."

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_27} :catch_8a

    const-wide/16 v4, 0x0

    cmpg-double v0, v2, v4

    if-gtz v0, :cond_2e

    return v1

    :cond_2e
    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    mul-double v2, v2, v4

    .line 3171
    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_3d

    return v1

    .line 3173
    :cond_3d
    const-string v0, "currency"

    const-string v1, "USD"

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_48

    move-object p2, v1

    .line 3175
    :cond_48
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p2

    .line 3176
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_67

    const-string v0, "EUR"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_67

    const-string v0, "RUB"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_67

    goto :goto_68

    :cond_67
    move-object v1, p2

    .line 3178
    :goto_68
    const-string p2, "value_amount"

    invoke-static {p1, p2, v2, v3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result p2

    .line 3179
    const-string v0, "value_currency"

    invoke-static {p1, v0, v1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_77

    const/4 p2, 0x1

    .line 3180
    :cond_77
    const-string v0, "flags"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    const-wide/16 v6, 0x100

    and-long v8, v1, v6

    cmp-long v3, v8, v4

    if-nez v3, :cond_89

    or-long/2addr v1, v6

    .line 3181
    invoke-static {p1, v0, v1, v2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    :cond_89
    return p2

    :catch_8a
    :cond_8a
    :goto_8a
    return v1
.end method

.method private static argTypeList([Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .line 1097
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 1098
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_27

    if-lez v1, :cond_12

    const/16 v2, 0x2c

    .line 1099
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1100
    :cond_12
    aget-object v2, p0, v1

    if-nez v2, :cond_19

    const-string v2, "null"

    goto :goto_21

    :cond_19
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    :goto_21
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_27
    const/16 p0, 0x5d

    .line 1102
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static boolOf(Ljava/lang/Object;)Ljava/lang/Boolean;
    .registers 2

    .line 2883
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_7

    check-cast p0, Ljava/lang/Boolean;

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method private declared-synchronized buildInjected()Ljava/util/List;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Inj;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    monitor-enter p0

    .line 2916
    :try_start_3
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->injected:Ljava/util/List;

    if-eqz v0, :cond_b

    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->injected:Ljava/util/List;
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_102

    monitor-exit p0

    return-object v0

    .line 2920
    :cond_b
    :try_start_b
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 2921
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->entries:[Lorg/json/JSONObject;

    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_15
    const/4 v6, 0x1

    if-ge v5, v3, :cond_40

    aget-object v7, v0, v5

    .line 2922
    const-string v8, "b64"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 2923
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_3d

    invoke-virtual {v2, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    if-nez v8, :cond_31

    goto :goto_36

    :cond_31
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    add-int/2addr v6, v8

    :goto_36
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v2, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3d
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    .line 2925
    :cond_40
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 2926
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 2927
    iget-object v7, v1, Lcom/eblannft/core/GiftHook;->entries:[Lorg/json/JSONObject;

    array-length v8, v7

    const/4 v9, 0x0

    :goto_4e
    if-ge v9, v8, :cond_e9

    aget-object v11, v7, v9

    .line 2928
    const-string v0, "b64"

    const-string v10, ""

    invoke-virtual {v11, v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2929
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    const/4 v12, 0x0

    if-eqz v10, :cond_63

    move-object v10, v12

    goto :goto_69

    :cond_63
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    :goto_69
    if-eqz v10, :cond_73

    .line 2930
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-ne v10, v6, :cond_73

    const/4 v10, 0x1

    goto :goto_74

    :cond_73
    const/4 v10, 0x0

    :goto_74
    if-eqz v10, :cond_7c

    .line 2931
    iget-object v12, v1, Lcom/eblannft/core/GiftHook;->dzCache:Ljava/util/HashMap;

    invoke-virtual {v12, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    :cond_7c
    if-nez v12, :cond_a3

    .line 2933
    invoke-static {v0}, Lcom/eblannft/core/GiftCodec;->deserialize(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_9c

    .line 2934
    sget-object v0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "codec: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    goto :goto_e5

    :cond_9c
    if-eqz v10, :cond_a3

    .line 2935
    iget-object v13, v1, Lcom/eblannft/core/GiftHook;->dzCache:Ljava/util/HashMap;

    invoke-virtual {v13, v0, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a3
    if-eqz v10, :cond_a8

    .line 2937
    invoke-virtual {v3, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_a8
    .catchall {:try_start_b .. :try_end_a8} :catchall_102

    .line 2938
    :cond_a8
    :try_start_a8
    iget-wide v13, v1, Lcom/eblannft/core/GiftHook;->myId:J

    invoke-direct {v1, v12, v11, v13, v14}, Lcom/eblannft/core/GiftHook;->enrich(Ljava/lang/Object;Lorg/json/JSONObject;J)V
    :try_end_ad
    .catchall {:try_start_a8 .. :try_end_ad} :catchall_ae

    goto :goto_c8

    :catchall_ae
    move-exception v0

    :try_start_af
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "enrich: "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    .line 2939
    :goto_c8
    const-string v0, "gift"

    invoke-static {v12, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    if-nez v13, :cond_d3

    const-wide/16 v14, 0x0

    goto :goto_d9

    .line 2940
    :cond_d3
    const-string v0, "id"

    invoke-static {v13, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v14

    .line 2941
    :goto_d9
    new-instance v10, Lcom/eblannft/core/GiftHook$Inj;

    invoke-static {v13}, Lcom/eblannft/core/GiftHook;->isUnique(Ljava/lang/Object;)Z

    move-result v16

    invoke-direct/range {v10 .. v16}, Lcom/eblannft/core/GiftHook$Inj;-><init>(Lorg/json/JSONObject;Ljava/lang/Object;Ljava/lang/Object;JZ)V

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_e5
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_4e

    .line 2943
    :cond_e9
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->dzCache:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v2

    if-le v0, v2, :cond_fe

    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->dzCache:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 2944
    :cond_fe
    iput-object v5, v1, Lcom/eblannft/core/GiftHook;->injected:Ljava/util/List;
    :try_end_100
    .catchall {:try_start_af .. :try_end_100} :catchall_102

    .line 2945
    monitor-exit p0

    return-object v5

    :catchall_102
    move-exception v0

    :try_start_103
    monitor-exit p0
    :try_end_104
    .catchall {:try_start_103 .. :try_end_104} :catchall_102

    throw v0
.end method

.method private buildOwnerPeer(J)Ljava/lang/Object;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_b

    .line 2207
    invoke-direct {p0, p1, p2}, Lcom/eblannft/core/GiftHook;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_b
    const/4 v0, 0x0

    .line 2209
    :try_start_c
    const-string v1, "org.telegram.tgnet.TLRPC$TL_peerChannel"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_15

    return-object v0

    .line 2211
    :cond_15
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    .line 2212
    const-string v2, "channel_id"

    neg-long p1, p1

    invoke-static {v1, v2, p1, p2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z
    :try_end_1f
    .catchall {:try_start_c .. :try_end_1f} :catchall_20

    return-object v1

    :catchall_20
    return-object v0
.end method

.method private buildPeerUser(J)Ljava/lang/Object;
    .registers 6

    const/4 v0, 0x0

    .line 3157
    :try_start_1
    const-string v1, "org.telegram.tgnet.TLRPC$TL_peerUser"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_a

    return-object v0

    .line 3159
    :cond_a
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    .line 3160
    const-string v2, "user_id"

    invoke-static {v1, v2, p1, p2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_14

    return-object v1

    :catchall_14
    return-object v0
.end method

.method private buildPinDiag(Ljava/util/List;)Ljava/lang/String;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Tok;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1959
    const-string v0, "slug"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "toks="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1960
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1961
    :goto_18
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    const-string v5, ","

    const-string v6, ")"

    const-string v7, ",slug="

    if-ge v3, v4, :cond_57

    .line 1962
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/eblannft/core/GiftHook$Tok;

    if-lez v3, :cond_2f

    .line 1963
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1964
    :cond_2f
    const-string v5, "(sid="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v8, v4, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ",uid="

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v8, v4, Lcom/eblannft/core/GiftHook$Tok;->uniqueId:J

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 1965
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v4, v4, Lcom/eblannft/core/GiftHook$Tok;->slug:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    .line 1967
    :cond_57
    const-string p1, "] ours=["

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1969
    :try_start_5c
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->injectedList()Ljava/util/List;

    move-result-object p1

    .line 1970
    :goto_60
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_e9

    .line 1971
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/eblannft/core/GiftHook$Inj;

    if-lez v2, :cond_71

    .line 1972
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1973
    :cond_71
    iget-object v4, v3, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    const-string v8, "saved_id"

    const-wide/16 v9, 0x0

    invoke-virtual {v4, v8, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 1974
    iget-object v4, v3, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    invoke-direct {p0, v4}, Lcom/eblannft/core/GiftHook;->wrapperSavedId(Ljava/lang/Object;)J

    move-result-wide v10

    .line 1975
    iget-object v4, v3, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    const-string v12, ""

    invoke-virtual {v4, v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_91

    .line 1976
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_a1

    :cond_91
    iget-object v12, v3, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    if-eqz v12, :cond_a1

    .line 1977
    iget-object v12, v3, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    invoke-static {v12, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    if-eqz v12, :cond_a1

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1979
    :cond_a1
    const-string v12, "(esid="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ",wsid="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ",gid="

    .line 1980
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-wide v9, v3, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ",uniq="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-boolean v3, v3, Lcom/eblannft/core/GiftHook$Inj;->unique:Z

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1981
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_d8
    .catchall {:try_start_5c .. :try_end_d8} :catchall_db

    add-int/lit8 v2, v2, 0x1

    goto :goto_60

    :catchall_db
    move-exception p1

    .line 1983
    const-string v0, "ERR "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1984
    :cond_e9
    const-string p1, "]"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1985
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private buildSenderUser(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .registers 8

    const/4 v0, 0x0

    .line 2645
    :try_start_1
    const-string v1, "org.telegram.tgnet.TLRPC$TL_user"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_a

    return-object v0

    .line 2647
    :cond_a
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    .line 2648
    const-string v2, "id"

    invoke-static {v1, v2, p1, p2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 2649
    const-string p1, ""

    const/16 p2, 0x20

    .line 2650
    invoke-virtual {p3, p2}, Ljava/lang/String;->indexOf(I)I

    move-result p2

    const/4 v2, 0x1

    if-lez p2, :cond_32

    const/4 p1, 0x0

    .line 2651
    invoke-virtual {p3, p1, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    add-int/2addr p2, v2

    invoke-virtual {p3, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    move-object p3, p1

    move-object p1, p2

    .line 2652
    :cond_32
    const-string p2, "first_name"

    invoke-static {v1, p2, p3}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 2654
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_45

    const-string p2, "last_name"

    invoke-static {v1, p2, p1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    const-wide/16 p1, 0x6

    goto :goto_47

    :cond_45
    const-wide/16 p1, 0x2

    :goto_47
    if-eqz p4, :cond_67

    .line 2656
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    .line 2657
    const-string p4, "@"

    invoke-virtual {p3, p4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_59

    invoke-virtual {p3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    .line 2658
    :cond_59
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-nez p4, :cond_67

    const-string p4, "username"

    invoke-static {v1, p4, p3}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    const-wide/16 p3, 0x8

    or-long/2addr p1, p3

    .line 2660
    :cond_67
    const-string p3, "flags"

    invoke-static {v1, p3, p1, p2}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z
    :try_end_6c
    .catchall {:try_start_1 .. :try_end_6c} :catchall_74

    .line 2664
    :try_start_6c
    const-string p1, "min"

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, p1, p2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z
    :try_end_73
    .catchall {:try_start_6c .. :try_end_73} :catchall_73

    :catchall_73
    return-object v1

    :catchall_74
    return-object v0
.end method

.method private buildTabsUItem(Ljava/util/ArrayList;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;I",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 782
    :try_start_1
    iget-object v1, p0, Lcom/eblannft/core/GiftHook;->_asTabsMethod:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    const/4 v3, 0x4

    const/4 v4, 0x1

    if-nez v1, :cond_3a

    .line 784
    const-string v5, "org.telegram.ui.Gifts.GiftSheet$Tabs$Factory"

    invoke-static {v5}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    if-nez v5, :cond_11

    return-object v0

    .line 786
    :cond_11
    invoke-virtual {v5}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v5

    array-length v6, v5

    const/4 v7, 0x0

    :goto_17
    if-ge v7, v6, :cond_32

    aget-object v8, v5, v7

    .line 787
    invoke-virtual {v8}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "asTabs"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2f

    invoke-static {v8}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v9

    if-ne v9, v3, :cond_2f

    move-object v1, v8

    goto :goto_32

    :cond_2f
    add-int/lit8 v7, v7, 0x1

    goto :goto_17

    :cond_32
    :goto_32
    if-nez v1, :cond_35

    return-object v0

    .line 790
    :cond_35
    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 791
    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->_asTabsMethod:Ljava/lang/reflect/Method;

    :cond_3a
    const v5, 0x65626c6e

    .line 793
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v5, v3, v2

    aput-object p1, v3, v4

    const/4 p1, 0x2

    aput-object p2, v3, p1

    const/4 p1, 0x3

    aput-object p3, v3, p1

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_55
    .catchall {:try_start_1 .. :try_end_55} :catchall_56

    return-object p1

    :catchall_56
    move-exception p1

    .line 794
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "asTabs: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method private buildTextWithEntities(Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x0

    .line 3136
    :try_start_1
    const-string v1, "org.telegram.tgnet.TLRPC$TL_textWithEntities"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_a

    return-object v0

    .line 3138
    :cond_a
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    .line 3139
    const-string v2, "text"

    invoke-static {v1, v2, p1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_1e

    .line 3140
    :try_start_13
    const-string p1, "entities"

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1, p1, v0}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z
    :try_end_1d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_1d

    :catchall_1d
    return-object v1

    :catchall_1e
    return-object v0
.end method

.method private currentBuyDialogId()J
    .registers 6

    const/4 v0, 0x0

    new-array v3, v0, [Ljava/lang/Class;

    new-array v4, v0, [Ljava/lang/Object;

    const-string v1, "org.telegram.ui.LaunchActivity"

    const-string v2, "getLastFragment"

    invoke-static {v1, v2, v3, v4}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_eblok

    const-string v2, "getSafeLastFragment"

    invoke-static {v1, v2, v3, v4}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :cond_eblok
    if-eqz v0, :cond_eblf1

    const-string v1, "org.telegram.ui.ChatActivity"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_eblf2

    invoke-virtual {v1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_eblf3

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    new-array v4, v2, [Ljava/lang/Object;

    const-string v2, "getDialogId"

    invoke-static {v0, v2, v3, v4}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_eblf4

    instance-of v2, v0, Ljava/lang/Number;

    if-eqz v2, :cond_eblf5

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iget-wide v2, v5, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_eblf6

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_eblf7

    return-wide v0

    :cond_eblf1
    const-wide/16 v0, 0x0

    return-wide v0

    :cond_eblf2
    const-wide/16 v0, 0x0

    return-wide v0

    :cond_eblf3
    const-wide/16 v0, 0x0

    return-wide v0

    :cond_eblf4
    const-wide/16 v0, 0x0

    return-wide v0

    :cond_eblf5
    const-wide/16 v0, 0x0

    return-wide v0

    :cond_eblf6
    const-wide/16 v0, 0x0

    return-wide v0

    :cond_eblf7
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private buyPersist(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;JJZ)V
    .registers 29

    move-object/from16 v1, p0

    move-wide/from16 v8, p4

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    if-eqz p12, :cond_d

    move-wide/from16 v6, p10

    goto :goto_10

    .line 1171
    :cond_d
    iget-wide v2, v1, Lcom/eblannft/core/GiftHook;->myId:J

    move-wide v6, v2

    .line 1172
    :goto_10
    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->randomLibId()J

    move-result-wide v2

    .line 1173
    invoke-direct {v1, v2, v3}, Lcom/eblannft/core/GiftHook;->entryWithUniqueId(J)Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->randomLibId()J

    move-result-wide v2

    :cond_1e
    move-wide v3, v2

    .line 1174
    const-string v0, " "

    const-string v12, ""

    invoke-virtual {v11, v0, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "-"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1176
    invoke-static/range {p1 .. p1}, Lcom/eblannft/core/GiftCodec;->deserialize(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_46

    const/4 v2, 0x0

    goto :goto_4c

    .line 1177
    :cond_46
    const-string v13, "gift"

    invoke-static {v2, v13}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1178
    :goto_4c
    const-string v13, ")"

    const-string v14, " ("

    if-nez v2, :cond_72

    .line 1179
    sget-object v0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buy deserialize FAIL slug="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastBuyDiag:Ljava/lang/String;

    return-void

    .line 1182
    :cond_72
    invoke-direct/range {v1 .. v7}, Lcom/eblannft/core/GiftHook;->cleanBoughtGift(Ljava/lang/Object;JLjava/lang/String;J)V

    move-object v7, v1

    .line 1183
    invoke-static {v2}, Lcom/eblannft/core/GiftCodec;->serializeUniqueGift(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1e3

    .line 1184
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_84

    goto/16 :goto_1e3

    .line 1189
    :cond_84
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 1191
    :try_start_89
    const-string v6, "b64"

    invoke-virtual {v2, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1192
    const-string v6, "inject"

    const/4 v13, 0x1

    invoke-virtual {v2, v6, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1193
    const-string v6, "title"

    invoke-virtual {v2, v6, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1194
    const-string v6, "slug"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1195
    const-string v5, "num"

    invoke-virtual {v2, v5, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1196
    const-string v5, "unique_id"

    invoke-virtual {v2, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1197
    const-string v5, "saved_id"

    invoke-virtual {v2, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1198
    const-string v5, "base_gift_id"

    move-wide/from16 v13, p2

    invoke-virtual {v2, v5, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1199
    const-string v5, "gift_kind"

    const-string v6, "resale_bought"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_bb
    .catchall {:try_start_89 .. :try_end_bb} :catchall_1cb

    .line 1206
    const-string v13, " price="

    if-eqz p12, :cond_150

    .line 1207
    iget-object v0, v7, Lcom/eblannft/core/GiftHook;->reveal:Lcom/eblannft/core/GiftReveal;

    const-wide/16 v14, 0x0

    if-eqz v0, :cond_e8

    cmp-long v2, p10, v14

    if-lez v2, :cond_e8

    const/4 v6, 0x1

    move-wide/from16 v4, p8

    move-wide/from16 v2, p10

    .line 1208
    :try_start_ce
    invoke-virtual/range {v0 .. v6}, Lcom/eblannft/core/GiftReveal;->showBoughtFor(Ljava/lang/String;JJZ)V
    :try_end_d1
    .catchall {:try_start_ce .. :try_end_d1} :catchall_d2

    goto :goto_e8

    :catchall_d2
    move-exception v0

    .line 1209
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buySendReveal: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    .line 1211
    :cond_e8
    :goto_e8
    :try_start_e8
    invoke-direct {v7}, Lcom/eblannft/core/GiftHook;->myDisplayName()Ljava/lang/String;

    move-result-object v4
    :try_end_ec
    .catchall {:try_start_e8 .. :try_end_ec} :catchall_105

    :try_start_ec
    const-string v7, ""
    :try_end_ee
    .catchall {:try_start_ec .. :try_end_ee} :catchall_ff

    const/4 v8, 0x1

    move-wide/from16 v5, p10

    move-object v2, v1

    move-object v3, v11

    move-wide/from16 p1, v14

    move-object/from16 v1, p0

    move-wide/from16 v14, p8

    :try_start_f9
    invoke-direct/range {v1 .. v8}, Lcom/eblannft/core/GiftHook;->sendGiftDeliver(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Z)V
    :try_end_fc
    .catchall {:try_start_f9 .. :try_end_fc} :catchall_fd

    goto :goto_122

    :catchall_fd
    move-exception v0

    goto :goto_10d

    :catchall_ff
    move-exception v0

    move-object/from16 v1, p0

    move-wide/from16 v5, p10

    goto :goto_109

    :catchall_105
    move-exception v0

    move-wide/from16 v5, p10

    move-object v1, v7

    :goto_109
    move-wide/from16 p1, v14

    move-wide/from16 v14, p8

    .line 1212
    :goto_10d
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buySendBg: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :goto_122
    cmp-long v0, v5, p1

    if-gez v0, :cond_128

    .line 1213
    const-string v12, "(channel)"

    :cond_128
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "buy->SEND to="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " slug="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastBuyDiag:Ljava/lang/String;

    return-void

    :cond_150
    move-wide/from16 v14, p8

    move-object v5, v1

    move-object v1, v7

    .line 1217
    iget-object v6, v1, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lcom/eblannft/core/Store;->addGiftEntry(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1218
    iget-object v6, v1, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v6}, Lcom/eblannft/core/Store;->getInjectableEntries()[Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/eblannft/core/GiftHook;->configure([Lorg/json/JSONObject;)V

    .line 1219
    iget-wide v6, v1, Lcom/eblannft/core/GiftHook;->buyAdded:J

    const-wide/16 v11, 0x1

    add-long/2addr v6, v11

    iput-wide v6, v1, Lcom/eblannft/core/GiftHook;->buyAdded:J

    .line 1220
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "buy[slug="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " num="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " uid="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastBuyDiag:Ljava/lang/String;

    .line 1221
    invoke-virtual {v1}, Lcom/eblannft/core/GiftHook;->reloadSelfGifts()V

    .line 1223
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->reveal:Lcom/eblannft/core/GiftReveal;

    if-eqz v0, :cond_1ca

    .line 1224
    :try_start_1b0
    const-wide/16 v2, 0x0

    cmp-long v2, p10, v2

    if-lez v2, :cond_eblchat

    move-object v6, v0

    move-object v7, v5

    move-wide/from16 v8, p10

    move-wide v10, v14

    const/4 v12, 0x1

    invoke-virtual/range {v6 .. v12}, Lcom/eblannft/core/GiftReveal;->showBoughtFor(Ljava/lang/String;JJZ)V

    goto :goto_eblchat

    :cond_eblchat
    invoke-virtual {v0, v5, v14, v15}, Lcom/eblannft/core/GiftReveal;->showPurchase(Ljava/lang/String;J)V

    :goto_eblchat
    :try_end_1b3
    .catchall {:try_start_1b0 .. :try_end_1b3} :catchall_1b4

    return-void

    :catchall_1b4
    move-exception v0

    .line 1225
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buyReveal: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :cond_1ca
    return-void

    :catchall_1cb
    move-exception v0

    move-object v1, v7

    .line 1200
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buy entry FAIL: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastBuyDiag:Ljava/lang/String;

    return-void

    :cond_1e3
    :goto_1e3
    move-object v1, v7

    .line 1185
    sget-object v0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buy reserialize FAIL slug="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastBuyDiag:Ljava/lang/String;

    return-void
.end method

.method private cachedUser(J)Ljava/lang/Object;
    .registers 11

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    cmp-long v3, p1, v0

    if-gtz v3, :cond_8

    return-object v2

    .line 2636
    :cond_8
    :try_start_8
    const-string v0, "org.telegram.messenger.UserConfig"

    const-string v1, "selectedAccount"

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 2637
    const-string v1, "org.telegram.messenger.MessagesController"

    const-string v4, "getInstance"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v7, v5, [Ljava/lang/Object;

    aput-object v0, v7, v3

    invoke-static {v1, v4, v6, v7}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2b

    return-object v2

    .line 2639
    :cond_2b
    const-string v1, "getUser"

    new-array v4, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Long;

    aput-object v6, v4, v3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    new-array p2, v5, [Ljava/lang/Object;

    aput-object p1, p2, v3

    invoke-static {v0, v1, v4, p2}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3f
    .catchall {:try_start_8 .. :try_end_3f} :catchall_40

    return-object p1

    :catchall_40
    return-object v2
.end method

.method private channelWrapperForEntry(JLorg/json/JSONObject;)Ljava/lang/Object;
    .registers 7

    const/4 v0, 0x0

    .line 484
    :try_start_1
    iget-object v1, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    monitor-enter v1
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_42

    .line 485
    :try_start_4
    iget-object v2, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/eblannft/core/GiftHook$ForeignCache;

    if-nez p1, :cond_14

    .line 486
    monitor-exit v1

    return-object v0

    .line 487
    :cond_14
    const-string p2, "b64"

    const-string v2, ""

    invoke-virtual {p3, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_24

    .line 488
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2c

    :cond_24
    const-string p2, "payload_b64"

    const-string v2, ""

    invoke-virtual {p3, p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_2c
    if-eqz p2, :cond_3c

    .line 489
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_35

    goto :goto_3c

    :cond_35
    iget-object p1, p1, Lcom/eblannft/core/GiftHook$ForeignCache;->byB64:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_3d

    :cond_3c
    :goto_3c
    move-object p1, v0

    :goto_3d
    monitor-exit v1

    return-object p1

    :catchall_3f
    move-exception p1

    .line 490
    monitor-exit v1
    :try_end_41
    .catchall {:try_start_4 .. :try_end_41} :catchall_3f

    :try_start_41
    throw p1
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_42

    :catchall_42
    return-object v0
.end method

.method private cleanBoughtGift(Ljava/lang/Object;JLjava/lang/String;J)V
    .registers 8

    if-nez p1, :cond_3

    return-void

    .line 1274
    :cond_3
    const-string v0, "id"

    invoke-static {p1, v0, p2, p3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 1275
    const-string p2, "slug"

    invoke-static {p1, p2, p4}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1277
    invoke-direct {p0, p5, p6}, Lcom/eblannft/core/GiftHook;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_16

    .line 1278
    invoke-direct {p0, p1, p2, p5, p6}, Lcom/eblannft/core/GiftHook;->setOwner(Ljava/lang/Object;Ljava/lang/Object;J)Z

    .line 1279
    :cond_16
    const-string p2, "owner_name"

    const-string p3, ""

    invoke-static {p1, p2, p3}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1280
    const-string p2, "owner_address"

    invoke-static {p1, p2, p3}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1281
    const-string p2, "gift_address"

    invoke-static {p1, p2, p3}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1282
    const-string p2, "host_id"

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 1284
    const-string p2, "resell_amount"

    invoke-static {p1, p2, p3}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 1285
    const-string p2, "resale_ton_only"

    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p1, p2, p3}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 1286
    const-string p2, "flags"

    invoke-static {p1, p2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide p3

    const-wide/16 p5, -0x91

    and-long/2addr p3, p5

    .line 1287
    invoke-static {p1, p2, p3, p4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    return-void
.end method

.method private collectOrderedTokens(Ljava/lang/Object;Ljava/util/List;I)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Tok;",
            ">;I)V"
        }
    .end annotation

    if-eqz p1, :cond_38

    const/4 v0, 0x3

    if-le p3, v0, :cond_6

    goto :goto_38

    .line 2035
    :cond_6
    sget-object v0, Lcom/eblannft/core/GiftHook;->NESTED_FIELDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v1, :cond_38

    aget-object v3, v0, v2

    .line 2036
    invoke-static {p1, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_15

    goto :goto_35

    .line 2038
    :cond_15
    instance-of v4, v3, Ljava/util/List;

    if-eqz v4, :cond_2d

    .line 2039
    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_35

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-direct {p0, v4, p2}, Lcom/eblannft/core/GiftHook;->addToken(Ljava/lang/Object;Ljava/util/List;)V

    goto :goto_1f

    .line 2041
    :cond_2d
    invoke-direct {p0, v3, p2}, Lcom/eblannft/core/GiftHook;->addToken(Ljava/lang/Object;Ljava/util/List;)V

    add-int/lit8 v4, p3, 0x1

    .line 2042
    invoke-direct {p0, v3, p2, v4}, Lcom/eblannft/core/GiftHook;->collectOrderedTokens(Ljava/lang/Object;Ljava/util/List;I)V

    :cond_35
    :goto_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_38
    :goto_38
    return-void
.end method

.method private static compareKey([J[J)I
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 2864
    :goto_2
    array-length v2, p0

    if-ge v1, v2, :cond_1b

    array-length v2, p1

    if-ge v1, v2, :cond_1b

    .line 2865
    aget-wide v2, p0, v1

    aget-wide v4, p1, v1

    cmp-long v6, v2, v4

    if-gez v6, :cond_12

    const/4 p0, -0x1

    return p0

    :cond_12
    cmp-long v6, v2, v4

    if-lez v6, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1b
    return v0
.end method

.method private computeWearData(Ljava/lang/Object;)Lorg/json/JSONObject;
    .registers 21

    move-object/from16 v0, p1

    .line 2315
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 2316
    const-string v2, "title"

    invoke-static {v0, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/eblannft/core/GiftHook;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/eblannft/core/GiftHook;->jput(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 2317
    const-string v2, "slug"

    invoke-static {v0, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/eblannft/core/GiftHook;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/eblannft/core/GiftHook;->jput(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 2318
    const-string v2, "id"

    invoke-static {v0, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v3

    const-string v5, "collectible_id"

    invoke-static {v1, v5, v3, v4}, Lcom/eblannft/core/GiftHook;->jput(Lorg/json/JSONObject;Ljava/lang/String;J)V

    .line 2320
    const-string v3, "attributes"

    invoke-static {v0, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 2321
    instance-of v4, v3, Ljava/util/List;

    const-string v5, "document"

    if-eqz v4, :cond_ae

    .line 2322
    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    :cond_42
    :goto_42
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ab

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_4f

    goto :goto_42

    :cond_4f
    const/4 v12, 0x4

    .line 2324
    new-array v13, v12, [Ljava/lang/String;

    const-string v14, "center_color"

    const/4 v15, 0x0

    aput-object v14, v13, v15

    const-string v14, "edge_color"

    const/16 v16, 0x1

    aput-object v14, v13, v16

    const/4 v14, 0x2

    const-string v16, "pattern_color"

    aput-object v16, v13, v14

    const/4 v14, 0x3

    const-string v16, "text_color"

    aput-object v16, v13, v14

    :goto_67
    if-ge v15, v12, :cond_7b

    aget-object v14, v13, v15

    const-wide/16 v16, 0x0

    .line 2325
    invoke-static {v4, v14}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6

    cmp-long v18, v6, v16

    if-eqz v18, :cond_78

    .line 2326
    invoke-static {v1, v14, v6, v7}, Lcom/eblannft/core/GiftHook;->jput(Lorg/json/JSONObject;Ljava/lang/String;J)V

    :cond_78
    add-int/lit8 v15, v15, 0x1

    goto :goto_67

    :cond_7b
    const-wide/16 v16, 0x0

    .line 2328
    invoke-static {v4, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_42

    .line 2330
    invoke-static {v6, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6

    cmp-long v12, v6, v16

    if-lez v12, :cond_42

    .line 2332
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 2333
    const-string v12, "pattern"

    invoke-virtual {v4, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_a5

    cmp-long v4, v10, v16

    if-gtz v4, :cond_a5

    move-wide v10, v6

    goto :goto_42

    :cond_a5
    cmp-long v4, v8, v16

    if-gtz v4, :cond_42

    move-wide v8, v6

    goto :goto_42

    :cond_ab
    const-wide/16 v16, 0x0

    goto :goto_b3

    :cond_ae
    const-wide/16 v16, 0x0

    move-wide/from16 v8, v16

    move-wide v10, v8

    :goto_b3
    cmp-long v2, v8, v16

    if-gtz v2, :cond_d2

    .line 2340
    const-string v2, "sticker"

    invoke-static {v0, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/eblannft/core/GiftHook;->docIdOf(Ljava/lang/Object;)J

    move-result-wide v2

    cmp-long v4, v2, v16

    if-gtz v4, :cond_cd

    .line 2341
    invoke-static {v0, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->docIdOf(Ljava/lang/Object;)J

    move-result-wide v2

    :cond_cd
    cmp-long v0, v2, v16

    if-lez v0, :cond_d2

    move-wide v8, v2

    :cond_d2
    cmp-long v0, v8, v16

    if-lez v0, :cond_db

    .line 2344
    const-string v0, "document_id"

    invoke-static {v1, v0, v8, v9}, Lcom/eblannft/core/GiftHook;->jput(Lorg/json/JSONObject;Ljava/lang/String;J)V

    :cond_db
    cmp-long v0, v10, v16

    if-lez v0, :cond_e4

    .line 2345
    const-string v0, "pattern_document_id"

    invoke-static {v1, v0, v10, v11}, Lcom/eblannft/core/GiftHook;->jput(Lorg/json/JSONObject;Ljava/lang/String;J)V

    :cond_e4
    return-object v1
.end method

.method private static containsSameRef(Ljava/util/List;Ljava/lang/Object;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 2836
    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_13

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p1, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_13
    return v0
.end method

.method private delegateIndex([Ljava/lang/Class;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)I"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1585
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_e

    aget-object v1, p1, v0

    iget-object v2, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    if-ne v1, v2, :cond_b

    return v0

    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    const/4 p1, -0x1

    return p1
.end method

.method private doResolveSender(Ljava/lang/String;)V
    .registers 13

    .line 2595
    const-string v0, "org.telegram.messenger.UserConfig"

    const-string v1, "selectedAccount"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    .line 2596
    new-array v3, v1, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v2

    .line 2597
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v0, v4, v2

    .line 2596
    const-string v0, "org.telegram.tgnet.ConnectionsManager"

    const-string v5, "getInstance"

    invoke-static {v0, v5, v3, v4}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_24

    goto/16 :goto_96

    .line 2599
    :cond_24
    const-string v3, "org.telegram.tgnet.TLRPC$TL_contacts_resolveUsername"

    invoke-static {v3}, Lcom/eblannft/core/Refl;->newInstance(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_2d

    goto :goto_96

    .line 2601
    :cond_2d
    const-string v4, "username"

    invoke-static {v3, v4, p1}, Lcom/eblannft/core/Refl;->setString(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)Z

    .line 2602
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    new-array v4, v1, [Ljava/lang/Class;

    iget-object v5, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    aput-object v5, v4, v2

    new-instance v5, Lcom/eblannft/core/GiftHook$33;

    invoke-direct {v5, p0}, Lcom/eblannft/core/GiftHook$33;-><init>(Lcom/eblannft/core/GiftHook;)V

    invoke-static {p1, v4, v5}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 2621
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    :goto_51
    if-ge v6, v5, :cond_96

    aget-object v7, v4, v6

    .line 2622
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "sendRequest"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_62

    goto :goto_93

    .line 2623
    :cond_62
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    .line 2624
    array-length v9, v8

    const/4 v10, 0x2

    if-ne v9, v10, :cond_93

    aget-object v8, v8, v1

    iget-object v9, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    if-ne v8, v9, :cond_93

    .line 2625
    :try_start_70
    invoke-virtual {v7, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v8, v10, [Ljava/lang/Object;

    aput-object v3, v8, v2

    aput-object p1, v8, v1

    invoke-virtual {v7, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7c
    .catchall {:try_start_70 .. :try_end_7c} :catchall_7d

    goto :goto_96

    :catchall_7d
    move-exception v7

    .line 2626
    invoke-static {v7}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "resolveSend: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :cond_93
    :goto_93
    add-int/lit8 v6, v6, 0x1

    goto :goto_51

    :cond_96
    :goto_96
    return-void
.end method

.method private static docIdOf(Ljava/lang/Object;)J
    .registers 3

    if-nez p0, :cond_5

    const-wide/16 v0, 0x0

    return-wide v0

    .line 2349
    :cond_5
    const-string v0, "id"

    invoke-static {p0, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method private enrich(Ljava/lang/Object;Lorg/json/JSONObject;J)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    .line 2962
    iget-wide v5, v0, Lcom/eblannft/core/GiftHook;->enriched:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    iput-wide v5, v0, Lcom/eblannft/core/GiftHook;->enriched:J

    .line 2963
    const-string v5, "gift"

    invoke-static {v1, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 2971
    const-string v6, "saved_id"

    const-wide/16 v9, 0x0

    invoke-virtual {v2, v6, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    cmp-long v6, v11, v9

    if-gtz v6, :cond_29

    if-eqz v5, :cond_29

    .line 2972
    const-string v6, "id"

    invoke-static {v5, v6}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v11

    .line 2973
    :cond_29
    invoke-direct {v0, v1, v5, v11, v12}, Lcom/eblannft/core/GiftHook;->setSavedIdOnWrapper(Ljava/lang/Object;Ljava/lang/Object;J)V

    .line 2977
    invoke-direct {v0, v3, v4}, Lcom/eblannft/core/GiftHook;->buildOwnerPeer(J)Ljava/lang/Object;

    move-result-object v6

    .line 2978
    invoke-direct {v0, v5, v6, v3, v4}, Lcom/eblannft/core/GiftHook;->setOwner(Ljava/lang/Object;Ljava/lang/Object;J)Z

    move-result v11

    invoke-direct {v0, v1, v6, v3, v4}, Lcom/eblannft/core/GiftHook;->setOwner(Ljava/lang/Object;Ljava/lang/Object;J)Z

    move-result v6

    or-int/2addr v6, v11

    if-eqz v6, :cond_40

    iget-wide v11, v0, Lcom/eblannft/core/GiftHook;->ownerSet:J

    add-long/2addr v11, v7

    iput-wide v11, v0, Lcom/eblannft/core/GiftHook;->ownerSet:J

    .line 2983
    :cond_40
    iget-wide v11, v0, Lcom/eblannft/core/GiftHook;->myId:J

    const/4 v6, 0x0

    cmp-long v13, v3, v11

    if-nez v13, :cond_63

    const-string v11, "upgradable"

    invoke-virtual {v2, v11, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_63

    .line 2984
    const-string v11, "can_upgrade"

    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v11, v12}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 2985
    const-string v11, "upgrade_stars"

    invoke-virtual {v2, v11, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    cmp-long v14, v12, v9

    if-lez v14, :cond_63

    .line 2986
    invoke-static {v1, v11, v12, v13}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 2990
    :cond_63
    const-string v11, "value_config"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    if-eqz v5, :cond_78

    if-eqz v11, :cond_78

    .line 2991
    invoke-direct {v0, v5, v11}, Lcom/eblannft/core/GiftHook;->applyValue(Ljava/lang/Object;Lorg/json/JSONObject;)Z

    move-result v11

    if-eqz v11, :cond_78

    iget-wide v11, v0, Lcom/eblannft/core/GiftHook;->valueSet:J

    add-long/2addr v11, v7

    iput-wide v11, v0, Lcom/eblannft/core/GiftHook;->valueSet:J

    .line 2994
    :cond_78
    const-string v7, "custom_date_ts"

    invoke-virtual {v2, v7, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v11, v7, v9

    if-lez v11, :cond_87

    .line 2995
    const-string v11, "date"

    invoke-static {v1, v11, v7, v8}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 2999
    :cond_87
    const-string v7, "pinned_override"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_96

    invoke-virtual {v2, v7, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    invoke-static {v1, v7}, Lcom/eblannft/core/GiftHook;->setPinned(Ljava/lang/Object;Z)V

    .line 3000
    :cond_96
    const-string v7, "order_hint"

    invoke-virtual {v2, v7, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v11, v7, v9

    if-eqz v11, :cond_b5

    .line 3001
    sget-object v11, Lcom/eblannft/core/GiftHook;->ORDER_FIELDS:[Ljava/lang/String;

    array-length v12, v11

    const/4 v13, 0x0

    :goto_a4
    if-ge v13, v12, :cond_b5

    aget-object v14, v11, v13

    invoke-static {v1, v14}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v15

    if-eqz v15, :cond_b2

    invoke-static {v1, v14, v7, v8}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    goto :goto_b5

    :cond_b2
    add-int/lit8 v13, v13, 0x1

    goto :goto_a4

    .line 3008
    :cond_b5
    :goto_b5
    const-string v7, "flags"

    invoke-static {v1, v7}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v11

    .line 3010
    const-string v8, "identity_config"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_ca

    .line 3011
    const-string v13, "from_user_id"

    invoke-virtual {v8, v13, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    goto :goto_cb

    :cond_ca
    move-wide v13, v9

    :goto_cb
    const/4 v8, 0x0

    cmp-long v15, v13, v9

    if-lez v15, :cond_db

    .line 3012
    iget-wide v9, v0, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v15, v3, v9

    if-nez v15, :cond_db

    invoke-direct {v0, v13, v14}, Lcom/eblannft/core/GiftHook;->buildPeerUser(J)Ljava/lang/Object;

    move-result-object v9

    goto :goto_dc

    :cond_db
    move-object v9, v8

    .line 3013
    :goto_dc
    const-string v10, "fromId"

    const-string v13, "from_id"

    const/4 v14, 0x2

    const/4 v15, 0x1

    if-eqz v9, :cond_fb

    .line 3014
    new-array v8, v14, [Ljava/lang/String;

    aput-object v13, v8, v6

    aput-object v10, v8, v15

    const/4 v10, 0x0

    :goto_eb
    if-ge v10, v14, :cond_f5

    aget-object v13, v8, v10

    invoke-static {v1, v13, v9}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_eb

    :cond_f5
    const-wide/16 v8, 0x2

    or-long/2addr v8, v11

    const/16 v16, 0x0

    goto :goto_12a

    :cond_fb
    const/4 v9, 0x7

    const/16 v16, 0x0

    .line 3017
    new-array v6, v9, [Ljava/lang/String;

    aput-object v13, v6, v16

    aput-object v10, v6, v15

    const-string v10, "saved_from_id"

    aput-object v10, v6, v14

    const/4 v10, 0x3

    const-string v13, "savedFromId"

    aput-object v13, v6, v10

    const/4 v10, 0x4

    const-string v13, "sender_id"

    aput-object v13, v6, v10

    const/4 v10, 0x5

    const-string v13, "senderId"

    aput-object v13, v6, v10

    const/4 v10, 0x6

    const-string v13, "sender"

    aput-object v13, v6, v10

    const/4 v10, 0x0

    :goto_11d
    if-ge v10, v9, :cond_127

    aget-object v13, v6, v10

    .line 3018
    invoke-static {v1, v13, v8}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_11d

    :cond_127
    const-wide/16 v8, -0x3

    and-long/2addr v8, v11

    .line 3024
    :goto_12a
    const-string v6, "custom_comment"

    const-string v10, ""

    invoke-virtual {v2, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_163

    .line 3025
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_163

    .line 3026
    invoke-direct {v0, v6}, Lcom/eblannft/core/GiftHook;->buildTextWithEntities(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_163

    .line 3029
    new-array v10, v14, [Ljava/lang/String;

    const-string v11, "message"

    aput-object v11, v10, v16

    const-string v11, "text"

    aput-object v11, v10, v15

    const/4 v11, 0x0

    :goto_14f
    if-ge v11, v14, :cond_15e

    aget-object v12, v10, v11

    invoke-static {v1, v12, v6}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_15b

    const/16 v16, 0x1

    :cond_15b
    add-int/lit8 v11, v11, 0x1

    goto :goto_14f

    :cond_15e
    if-eqz v16, :cond_163

    const-wide/16 v10, 0x4

    or-long/2addr v8, v10

    .line 3033
    :cond_163
    invoke-static {v1, v7, v8, v9}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    .line 3036
    invoke-direct {v0, v5, v2, v3, v4}, Lcom/eblannft/core/GiftHook;->applyTonStorage(Ljava/lang/Object;Lorg/json/JSONObject;J)V

    .line 3039
    invoke-direct {v0, v5, v2}, Lcom/eblannft/core/GiftHook;->applyResale(Ljava/lang/Object;Lorg/json/JSONObject;)V

    return-void
.end method

.method private ensureOurIds()V
    .registers 10

    .line 2093
    iget-boolean v0, p0, Lcom/eblannft/core/GiftHook;->ourIdsBuilt:Z

    if-eqz v0, :cond_6

    goto/16 :goto_cf

    .line 2094
    :cond_6
    monitor-enter p0

    .line 2095
    :try_start_7
    iget-boolean v0, p0, Lcom/eblannft/core/GiftHook;->ourIdsBuilt:Z

    if-eqz v0, :cond_d

    monitor-exit p0

    return-void

    .line 2097
    :cond_d
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->entries:[Lorg/json/JSONObject;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    const-wide/16 v3, 0x0

    if-ge v2, v1, :cond_55

    aget-object v5, v0, v2

    .line 2098
    const-string v6, "saved_id"

    invoke-virtual {v5, v6, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v8, v6, v3

    if-lez v8, :cond_2a

    .line 2099
    iget-object v8, p0, Lcom/eblannft/core/GiftHook;->ourSavedIds:Ljava/util/Set;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v8, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2100
    :cond_2a
    const-string v6, "unique_id"

    invoke-virtual {v5, v6, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v8, v6, v3

    if-lez v8, :cond_3d

    .line 2101
    iget-object v3, p0, Lcom/eblannft/core/GiftHook;->ourUniqueIds:Ljava/util/Set;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2102
    :cond_3d
    const-string v3, "slug"

    const-string v4, ""

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_52

    .line 2103
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_52

    iget-object v4, p0, Lcom/eblannft/core/GiftHook;->ourSlugs:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_52
    .catchall {:try_start_7 .. :try_end_52} :catchall_d0

    :cond_52
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 2108
    :cond_55
    :try_start_55
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->injectedList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5d
    :goto_5d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_cb

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/eblannft/core/GiftHook$Inj;

    .line 2109
    iget-object v2, v1, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    invoke-direct {p0, v2}, Lcom/eblannft/core/GiftHook;->wrapperSavedId(Ljava/lang/Object;)J

    move-result-wide v5

    cmp-long v2, v5, v3

    if-lez v2, :cond_7c

    .line 2110
    iget-object v2, p0, Lcom/eblannft/core/GiftHook;->ourSavedIds:Ljava/util/Set;

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2111
    :cond_7c
    iget-wide v5, v1, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    cmp-long v2, v5, v3

    if-lez v2, :cond_8d

    iget-object v2, p0, Lcom/eblannft/core/GiftHook;->ourUniqueIds:Ljava/util/Set;

    iget-wide v5, v1, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2112
    :cond_8d
    iget-object v2, v1, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    if-nez v2, :cond_93

    const/4 v1, 0x0

    goto :goto_9b

    :cond_93
    iget-object v1, v1, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    const-string v2, "slug"

    invoke-static {v1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    :goto_9b
    if-eqz v1, :cond_5d

    .line 2113
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5d

    iget-object v2, p0, Lcom/eblannft/core/GiftHook;->ourSlugs:Ljava/util/Set;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_b0
    .catchall {:try_start_55 .. :try_end_b0} :catchall_b1

    goto :goto_5d

    :catchall_b1
    move-exception v0

    .line 2115
    :try_start_b2
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ourIds: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :cond_cb
    const/4 v0, 0x1

    .line 2116
    iput-boolean v0, p0, Lcom/eblannft/core/GiftHook;->ourIdsBuilt:Z

    .line 2117
    monitor-exit p0

    :goto_cf
    return-void

    :catchall_d0
    move-exception v0

    monitor-exit p0
    :try_end_d2
    .catchall {:try_start_b2 .. :try_end_d2} :catchall_d0

    throw v0
.end method

.method private entryWithUniqueId(J)Z
    .registers 11

    .line 1262
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->entries:[Lorg/json/JSONObject;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_1a

    aget-object v4, v0, v3

    const-string v5, "unique_id"

    const-wide/16 v6, 0x0

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v6, v4, p1

    if-nez v6, :cond_17

    const/4 p1, 0x1

    return p1

    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_1a
    return v2
.end method

.method private extractChannelSignedId(Ljava/lang/Object;)J
    .registers 7

    const-wide/16 v0, 0x0

    if-nez p1, :cond_5

    return-wide v0

    .line 472
    :cond_5
    const-string v2, "peer"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_e

    return-wide v0

    .line 474
    :cond_e
    const-string v2, "channel_id"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-lez v4, :cond_1a

    neg-long v0, v2

    return-wide v0

    .line 476
    :cond_1a
    const-string v2, "chat_id"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    cmp-long p1, v2, v0

    if-lez p1, :cond_25

    neg-long v0, v2

    :cond_25
    return-wide v0
.end method

.method private extractCollectibleId(Ljava/lang/Object;I)J
    .registers 14

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_84

    const/4 v2, 0x3

    if-le p2, v2, :cond_9

    goto/16 :goto_84

    .line 2283
    :cond_9
    const-string v3, "collectible_id"

    invoke-static {p1, v3}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v3

    cmp-long v5, v3, v0

    if-lez v5, :cond_14

    return-wide v3

    :cond_14
    const/4 v3, 0x4

    .line 2285
    new-array v4, v3, [Ljava/lang/String;

    const-string v5, "emoji_status"

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const/4 v5, 0x1

    const-string v7, "status"

    aput-object v7, v4, v5

    const/4 v8, 0x2

    const-string v9, "input_status"

    aput-object v9, v4, v8

    const-string v8, "emoticon"

    aput-object v8, v4, v2

    const/4 v2, 0x0

    :goto_2b
    if-ge v2, v3, :cond_43

    aget-object v8, v4, v2

    .line 2286
    invoke-static {p1, v8}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_40

    add-int/lit8 v9, p2, 0x1

    .line 2288
    invoke-direct {p0, v8, v9}, Lcom/eblannft/core/GiftHook;->extractCollectibleId(Ljava/lang/Object;I)J

    move-result-wide v8

    cmp-long v10, v8, v0

    if-lez v10, :cond_40

    return-wide v8

    :cond_40
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    :cond_43
    if-lez p2, :cond_46

    return-wide v0

    .line 2294
    :cond_46
    :try_start_46
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v2

    array-length v3, v2

    :goto_4f
    if-ge v6, v3, :cond_84

    aget-object v4, v2, v6

    .line 2295
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 2296
    const-string v9, "emoji"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_72

    invoke-virtual {v8, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_72

    const-string v9, "collectible"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8
    :try_end_6f
    .catchall {:try_start_46 .. :try_end_6f} :catchall_84

    if-nez v8, :cond_72

    goto :goto_81

    .line 2298
    :cond_72
    :try_start_72
    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_76
    .catchall {:try_start_72 .. :try_end_76} :catchall_81

    add-int/lit8 v8, p2, 0x1

    .line 2299
    :try_start_78
    invoke-direct {p0, v4, v8}, Lcom/eblannft/core/GiftHook;->extractCollectibleId(Ljava/lang/Object;I)J

    move-result-wide v8
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_84

    cmp-long v4, v8, v0

    if-lez v4, :cond_81

    return-wide v8

    :catchall_81
    :cond_81
    :goto_81
    add-int/lit8 v6, v6, 0x1

    goto :goto_4f

    :catchall_84
    :cond_84
    :goto_84
    return-wide v0
.end method

.method private extractFormPrice(Ljava/lang/Object;Ljava/lang/Object;)J
    .registers 12

    .line 1237
    const-string v0, "amount"

    const-wide/32 v1, 0x4c4b40

    const-wide/16 v3, 0x0

    :try_start_7
    const-string v5, "resell_amount"

    invoke-static {p2, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    .line 1238
    instance-of v5, p2, Ljava/util/List;

    if-eqz v5, :cond_46

    .line 1239
    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_17
    :goto_17
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_46

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_24

    goto :goto_17

    .line 1241
    :cond_24
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "ton"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_39

    goto :goto_17

    .line 1242
    :cond_39
    invoke-static {v5, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v5
    :try_end_3d
    .catchall {:try_start_7 .. :try_end_3d} :catchall_46

    cmp-long v7, v5, v3

    if-lez v7, :cond_17

    cmp-long v7, v5, v1

    if-gtz v7, :cond_17

    return-wide v5

    .line 1250
    :catchall_46
    :cond_46
    :try_start_46
    const-string p2, "invoice"

    invoke-static {p1, p2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_50

    const/4 p1, 0x0

    goto :goto_56

    .line 1251
    :cond_50
    const-string p2, "prices"

    invoke-static {p1, p2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1252
    :goto_56
    instance-of p2, p1, Ljava/util/List;

    if-eqz p2, :cond_7a

    .line 1254
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-wide v5, v3

    :goto_61
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_71

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v7
    :try_end_6f
    .catchall {:try_start_46 .. :try_end_6f} :catchall_7a

    add-long/2addr v5, v7

    goto :goto_61

    :cond_71
    cmp-long p1, v5, v3

    if-lez p1, :cond_7a

    cmp-long p1, v5, v1

    if-gtz p1, :cond_7a

    return-wide v5

    :catchall_7a
    :cond_7a
    return-wide v3
.end method

.method private extractTransferRecipient(Ljava/lang/Object;I)J
    .registers 14

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_49

    const/4 v2, 0x3

    if-le p2, v2, :cond_8

    goto :goto_49

    .line 1761
    :cond_8
    sget-object v2, Lcom/eblannft/core/GiftHook;->RECIPIENT_FIELDS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_c
    if-ge v4, v3, :cond_49

    aget-object v5, v2, v4

    .line 1762
    invoke-static {p1, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_17

    goto :goto_46

    .line 1764
    :cond_17
    instance-of v6, v5, Ljava/lang/Number;

    if-eqz v6, :cond_2c

    .line 1765
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    cmp-long v7, v5, v0

    if-lez v7, :cond_46

    .line 1766
    iget-wide v7, p0, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v9, v5, v7

    if-eqz v9, :cond_46

    return-wide v5

    .line 1769
    :cond_2c
    invoke-direct {p0, v5}, Lcom/eblannft/core/GiftHook;->peerUid(Ljava/lang/Object;)J

    move-result-wide v6

    cmp-long v8, v6, v0

    if-lez v8, :cond_3b

    .line 1770
    iget-wide v8, p0, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v10, v6, v8

    if-eqz v10, :cond_3b

    return-wide v6

    :cond_3b
    add-int/lit8 v6, p2, 0x1

    .line 1771
    invoke-direct {p0, v5, v6}, Lcom/eblannft/core/GiftHook;->extractTransferRecipient(Ljava/lang/Object;I)J

    move-result-wide v5

    cmp-long v7, v5, v0

    if-lez v7, :cond_46

    return-wide v5

    :cond_46
    :goto_46
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_49
    :goto_49
    return-wide v0
.end method

.method private findGiftsList(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    .line 2892
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v1, :cond_41

    aget-object v4, v0, v3
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_41

    .line 2894
    :try_start_f
    invoke-virtual {v4, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_3e

    .line 2895
    :try_start_13
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_3e

    move-object v5, v4

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_3e

    .line 2896
    move-object v5, v4

    check-cast v5, Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_3e

    .line 2897
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, "gift"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_3b
    .catchall {:try_start_13 .. :try_end_3b} :catchall_41

    if-eqz v5, :cond_3e

    return-object v4

    :catchall_3e
    :cond_3e
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :catchall_41
    :cond_41
    const/4 p1, 0x0

    return-object p1
.end method

.method private findInjByGift(JLjava/lang/String;)Lcom/eblannft/core/GiftHook$Inj;
    .registers 9

    .line 1532
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->injectedList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/eblannft/core/GiftHook$Inj;

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-lez v4, :cond_21

    .line 1533
    iget-wide v2, v1, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    cmp-long v4, v2, p1

    if-nez v4, :cond_21

    goto :goto_3f

    .line 1534
    :cond_21
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, v1, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    if-eqz v2, :cond_8

    .line 1535
    iget-object v2, v1, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    const-string v3, "slug"

    invoke-static {v2, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 1536
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    :goto_3f
    return-object v1

    :cond_40
    const/4 p1, 0x0

    return-object p1
.end method

.method private findInjByTok(Lcom/eblannft/core/GiftHook$Tok;)Lcom/eblannft/core/GiftHook$Inj;
    .registers 13

    .line 1315
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->injectedList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_71

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/eblannft/core/GiftHook$Inj;

    .line 1316
    iget-object v2, v1, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    invoke-direct {p0, v2}, Lcom/eblannft/core/GiftHook;->wrapperSavedId(Ljava/lang/Object;)J

    move-result-wide v2

    .line 1317
    iget-object v4, v1, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    const-string v5, "saved_id"

    const-wide/16 v6, 0x0

    invoke-virtual {v4, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 1318
    iget-wide v8, p1, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    cmp-long v10, v8, v6

    if-lez v10, :cond_3f

    iget-wide v8, p1, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    cmp-long v10, v8, v2

    if-eqz v10, :cond_70

    iget-wide v2, p1, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    cmp-long v8, v2, v4

    if-eqz v8, :cond_70

    iget-wide v2, p1, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    iget-wide v4, v1, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    cmp-long v8, v2, v4

    if-nez v8, :cond_3f

    goto :goto_70

    .line 1319
    :cond_3f
    iget-wide v2, p1, Lcom/eblannft/core/GiftHook$Tok;->uniqueId:J

    cmp-long v4, v2, v6

    if-lez v4, :cond_4e

    iget-wide v2, p1, Lcom/eblannft/core/GiftHook$Tok;->uniqueId:J

    iget-wide v4, v1, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_4e

    goto :goto_70

    .line 1320
    :cond_4e
    iget-object v2, p1, Lcom/eblannft/core/GiftHook$Tok;->slug:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, v1, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    if-eqz v2, :cond_8

    .line 1321
    iget-object v2, v1, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    const-string v3, "slug"

    invoke-static {v2, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 1322
    iget-object v3, p1, Lcom/eblannft/core/GiftHook$Tok;->slug:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    :cond_70
    :goto_70
    return-object v1

    :cond_71
    const/4 p1, 0x0

    return-object p1
.end method

.method private findInjectedGiftByCid(J)Ljava/lang/Object;
    .registers 8

    .line 2307
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->injectedList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/eblannft/core/GiftHook$Inj;

    .line 2308
    iget-object v2, v1, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    if-eqz v2, :cond_8

    iget-wide v2, v1, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    cmp-long v4, v2, p1

    if-nez v4, :cond_8

    iget-object p1, v1, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    return-object p1

    :cond_21
    const/4 p1, 0x0

    return-object p1
.end method

.method private findInsertIndexBySort(Ljava/util/List;Ljava/lang/Object;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Object;",
            ")I"
        }
    .end annotation

    .line 2844
    invoke-direct {p0, p2}, Lcom/eblannft/core/GiftHook;->sortKey(Ljava/lang/Object;)[J

    move-result-object p2

    .line 2845
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_1d

    .line 2847
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/eblannft/core/GiftHook;->sortKey(Ljava/lang/Object;)[J

    move-result-object v2

    .line 2848
    invoke-static {v2, p2}, Lcom/eblannft/core/GiftHook;->compareKey([J[J)I

    move-result v2

    if-lez v2, :cond_1a

    return v1

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_1d
    return v0
.end method

.method private findOurGiftForTokens(Ljava/util/List;)Lcom/eblannft/core/GiftHook$Inj;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Tok;",
            ">;)",
            "Lcom/eblannft/core/GiftHook$Inj;"
        }
    .end annotation

    .line 1779
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_73

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/eblannft/core/GiftHook$Tok;

    .line 1780
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->injectedList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_18
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/eblannft/core/GiftHook$Inj;

    .line 1781
    iget-object v3, v2, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    invoke-direct {p0, v3}, Lcom/eblannft/core/GiftHook;->wrapperSavedId(Ljava/lang/Object;)J

    move-result-wide v3

    .line 1782
    iget-wide v5, v0, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-lez v9, :cond_41

    iget-wide v5, v0, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    cmp-long v9, v5, v3

    if-eqz v9, :cond_72

    iget-wide v3, v0, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    iget-wide v5, v2, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    cmp-long v9, v3, v5

    if-nez v9, :cond_41

    goto :goto_72

    .line 1783
    :cond_41
    iget-wide v3, v0, Lcom/eblannft/core/GiftHook$Tok;->uniqueId:J

    cmp-long v5, v3, v7

    if-lez v5, :cond_50

    iget-wide v3, v0, Lcom/eblannft/core/GiftHook$Tok;->uniqueId:J

    iget-wide v5, v2, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    cmp-long v7, v3, v5

    if-nez v7, :cond_50

    goto :goto_72

    .line 1784
    :cond_50
    iget-object v3, v0, Lcom/eblannft/core/GiftHook$Tok;->slug:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_18

    iget-object v3, v2, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    if-eqz v3, :cond_18

    .line 1785
    iget-object v3, v2, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    const-string v4, "slug"

    invoke-static {v3, v4}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_18

    .line 1786
    iget-object v4, v0, Lcom/eblannft/core/GiftHook$Tok;->slug:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    :cond_72
    :goto_72
    return-object v2

    :cond_73
    const/4 p1, 0x0

    return-object p1
.end method

.method private static findSingleNumericMethod(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Method;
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

    .line 1944
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_37

    aget-object v3, p0, v2

    .line 1945
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-static {v3}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_1d

    goto :goto_34

    .line 1946
    :cond_1d
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    aget-object v4, v4, v1

    .line 1947
    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v4, v5, :cond_33

    const-class v5, Ljava/lang/Long;

    if-eq v4, v5, :cond_33

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v4, v5, :cond_33

    const-class v5, Ljava/lang/Integer;

    if-ne v4, v5, :cond_34

    :cond_33
    return-object v3

    :cond_34
    :goto_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_37
    const/4 p0, 0x0

    return-object p0
.end method

.method private static foreignSig(Lorg/json/JSONArray;)Ljava/lang/String;
    .registers 12

    .line 2718
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 2719
    :goto_6
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_a6

    .line 2720
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_14

    goto/16 :goto_a2

    .line 2722
    :cond_14
    const-string v3, "unique_id"

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v6, 0x3a

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "slug"

    const-string v7, ""

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2723
    const-string v3, "identity_config"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/16 v6, 0x7c

    .line 2724
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    if-eqz v3, :cond_46

    const-string v9, "from_user_id"

    invoke-virtual {v3, v9, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    goto :goto_47

    :cond_46
    move-wide v9, v4

    :goto_47
    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 2725
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, "custom_date_ts"

    invoke-virtual {v2, v8, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 2726
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "custom_comment"

    invoke-virtual {v2, v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2727
    const-string v3, "value_config"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 2728
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_77

    const-string v5, "amount"

    invoke-virtual {v3, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_78

    :cond_77
    move-object v3, v7

    :goto_78
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2730
    const-string v3, "resale_config"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 2731
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v3, :cond_8c

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_8d

    :cond_8c
    move-object v3, v7

    :goto_8d
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2732
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "ton_address"

    invoke-virtual {v2, v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    .line 2733
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_a2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_6

    .line 2735
    :cond_a6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private foreignWrappersFor(JLorg/json/JSONObject;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 2675
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 2676
    :try_start_3
    invoke-direct {p0, p1, p2, p3}, Lcom/eblannft/core/GiftHook;->foreignWrappersForLocked(JLorg/json/JSONObject;)Ljava/util/List;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_9
    move-exception p1

    .line 2677
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p1
.end method

.method private foreignWrappersForLocked(JLorg/json/JSONObject;)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 2681
    const-string v0, "gifts"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_d9

    .line 2682
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_d9

    .line 2683
    :cond_10
    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->foreignSig(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v1

    .line 2684
    iget-object v2, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/eblannft/core/GiftHook$ForeignCache;

    if-eqz v2, :cond_2d

    .line 2685
    iget-object v3, v2, Lcom/eblannft/core/GiftHook$ForeignCache;->sig:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d

    iget-object p1, v2, Lcom/eblannft/core/GiftHook$ForeignCache;->wrappers:Ljava/util/List;

    return-object p1

    :cond_2d
    const/4 v3, 0x0

    if-eqz v2, :cond_33

    .line 2690
    iget-object v2, v2, Lcom/eblannft/core/GiftHook$ForeignCache;->byB64:Ljava/util/HashMap;

    goto :goto_34

    :cond_33
    move-object v2, v3

    .line 2691
    :goto_34
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 2692
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    const/4 v6, 0x0

    .line 2693
    :goto_3f
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_b4

    .line 2694
    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_4c

    goto :goto_b1

    .line 2696
    :cond_4c
    const-string v8, "b64"

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_5c

    .line 2697
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_62

    :cond_5c
    const-string v8, "payload_b64"

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_62
    if-eqz v8, :cond_b1

    .line 2698
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v10, 0x10

    if-ge v9, v10, :cond_6d

    goto :goto_b1

    :cond_6d
    if-eqz v2, :cond_74

    .line 2699
    invoke-virtual {v2, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    goto :goto_75

    :cond_74
    move-object v9, v3

    :goto_75
    if-nez v9, :cond_91

    .line 2701
    invoke-static {v8}, Lcom/eblannft/core/GiftCodec;->deserialize(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_91

    .line 2702
    sget-object v7, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "fcodec: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    goto :goto_b1

    .line 2704
    :cond_91
    :try_start_91
    invoke-direct {p0, v9, v7, p1, p2}, Lcom/eblannft/core/GiftHook;->enrich(Ljava/lang/Object;Lorg/json/JSONObject;J)V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_95

    goto :goto_ab

    :catchall_95
    move-exception v7

    invoke-static {v7}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "fenrich: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    .line 2705
    :goto_ab
    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2706
    invoke-virtual {v5, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b1
    :goto_b1
    add-int/lit8 v6, v6, 0x1

    goto :goto_3f

    .line 2708
    :cond_b4
    new-instance v2, Lcom/eblannft/core/GiftHook$ForeignCache;

    invoke-direct {v2, v3}, Lcom/eblannft/core/GiftHook$ForeignCache;-><init>(Lcom/eblannft/core/GiftHook-IA;)V

    iput-object v1, v2, Lcom/eblannft/core/GiftHook$ForeignCache;->sig:Ljava/lang/String;

    const-string v1, "updated_at"

    const-wide/16 v6, 0x0

    invoke-virtual {p3, v1, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, v2, Lcom/eblannft/core/GiftHook$ForeignCache;->recordVersion:J

    .line 2709
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p3

    iput p3, v2, Lcom/eblannft/core/GiftHook$ForeignCache;->giftCount:I

    iput-object v4, v2, Lcom/eblannft/core/GiftHook$ForeignCache;->wrappers:Ljava/util/List;

    iput-object v5, v2, Lcom/eblannft/core/GiftHook$ForeignCache;->byB64:Ljava/util/HashMap;

    .line 2710
    iget-object p3, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p3, p1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v4

    .line 2682
    :cond_d9
    :goto_d9
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private handlePriceAction([Ljava/lang/Object;ILjava/lang/Object;)V
    .registers 17

    move-object/from16 v1, p3

    .line 1638
    iget-wide v2, p0, Lcom/eblannft/core/GiftHook;->actionSeen:J

    const-wide/16 v7, 0x1

    add-long/2addr v2, v7

    iput-wide v2, p0, Lcom/eblannft/core/GiftHook;->actionSeen:J

    .line 1639
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    .line 1640
    invoke-direct {p0, v1, v2, v3}, Lcom/eblannft/core/GiftHook;->collectOrderedTokens(Ljava/lang/Object;Ljava/util/List;I)V

    .line 1643
    const-string v3, "resell_amount"

    invoke-static {v1, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_20

    .line 1644
    const-string v3, "price"

    invoke-static {v1, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 1645
    :cond_20
    instance-of v4, v3, Ljava/lang/Number;

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_2d

    .line 1646
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    goto :goto_4f

    :cond_2d
    if-eqz v3, :cond_4e

    .line 1648
    const-string v4, "amount"

    invoke-static {v3, v4}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v9

    .line 1649
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ton"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4c

    move-wide v3, v5

    move-wide v5, v9

    goto :goto_4f

    :cond_4c
    move-wide v3, v9

    goto :goto_4f

    :cond_4e
    move-wide v3, v5

    .line 1653
    :goto_4f
    invoke-virtual {p0}, Lcom/eblannft/core/GiftHook;->hasGifts()Z

    move-result v9

    const-string v10, "org.telegram.tgnet.TLRPC$TL_updates"

    if-eqz v9, :cond_ac

    invoke-direct {p0, v1}, Lcom/eblannft/core/GiftHook;->requestTargetsOurGift(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ac

    .line 1654
    iget-wide v11, p0, Lcom/eblannft/core/GiftHook;->actionMatched:J

    add-long/2addr v11, v7

    iput-wide v11, p0, Lcom/eblannft/core/GiftHook;->actionMatched:J

    .line 1655
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->lastActionReq:Ljava/lang/String;

    .line 1656
    iget-wide v11, p0, Lcom/eblannft/core/GiftHook;->resellSeen:J

    add-long/2addr v11, v7

    iput-wide v11, p0, Lcom/eblannft/core/GiftHook;->resellSeen:J

    .line 1657
    invoke-direct {p0, v2}, Lcom/eblannft/core/GiftHook;->findOurGiftForTokens(Ljava/util/List;)Lcom/eblannft/core/GiftHook$Inj;

    move-result-object v1

    if-nez v1, :cond_8d

    .line 1658
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/eblannft/core/GiftHook$Tok;

    invoke-direct {p0, v1}, Lcom/eblannft/core/GiftHook;->findInjByTok(Lcom/eblannft/core/GiftHook$Tok;)Lcom/eblannft/core/GiftHook$Inj;

    move-result-object v1

    if-eqz v1, :cond_7b

    :cond_8d
    if-eqz v1, :cond_d8

    .line 1659
    iget-object v2, v1, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    if-eqz v2, :cond_d8

    move-object v0, p0

    move-wide v2, v3

    move-wide v4, v5

    invoke-direct/range {v0 .. v5}, Lcom/eblannft/core/GiftHook;->applyResaleUpdate(Lcom/eblannft/core/GiftHook$Inj;JJ)Z

    move-result v1

    if-eqz v1, :cond_d8

    .line 1660
    aget-object v1, p1, p2

    invoke-direct {p0, v1, v10}, Lcom/eblannft/core/GiftHook;->makeFakeResponseWrapper(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_d8

    .line 1661
    aput-object v1, p1, p2

    iget-wide v1, p0, Lcom/eblannft/core/GiftHook;->actionWrapped:J

    add-long/2addr v1, v7

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->actionWrapped:J

    return-void

    .line 1666
    :cond_ac
    const-string v9, "stargift"

    invoke-static {v1, v9}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_ba

    .line 1667
    const-string v9, "saved_gift"

    invoke-static {v1, v9}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    :cond_ba
    move-object v1, v9

    if-eqz v1, :cond_d8

    move-object v0, p0

    .line 1668
    invoke-direct/range {v0 .. v6}, Lcom/eblannft/core/GiftHook;->applyChannelResale(Ljava/lang/Object;Ljava/util/List;JJ)Z

    move-result v1

    if-eqz v1, :cond_d8

    .line 1669
    iget-wide v1, p0, Lcom/eblannft/core/GiftHook;->actionMatched:J

    add-long/2addr v1, v7

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->actionMatched:J

    .line 1670
    aget-object v1, p1, p2

    invoke-direct {p0, v1, v10}, Lcom/eblannft/core/GiftHook;->makeFakeResponseWrapper(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_d8

    .line 1671
    aput-object v1, p1, p2

    iget-wide v1, p0, Lcom/eblannft/core/GiftHook;->actionWrapped:J

    add-long/2addr v1, v7

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->actionWrapped:J

    :cond_d8
    return-void
.end method

.method private handleSavedAction([Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/String;)V
    .registers 12

    .line 1697
    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->actionSeen:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/GiftHook;->actionSeen:J

    .line 1698
    invoke-virtual {p0}, Lcom/eblannft/core/GiftHook;->hasGifts()Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_ab

    .line 1699
    :cond_f
    const-string v0, "pin"

    invoke-virtual {p4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 1703
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_22

    const-string v4, "/pin"

    goto :goto_24

    :cond_22
    const-string v4, "/nonpin"

    .line 1704
    :goto_24
    invoke-direct {p0, p3}, Lcom/eblannft/core/GiftHook;->requestTargetsOurGift(Ljava/lang/Object;)Z

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " targets="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->lastActionName:Ljava/lang/String;

    if-nez v0, :cond_4e

    .line 1708
    invoke-direct {p0, p3}, Lcom/eblannft/core/GiftHook;->requestTargetsOurGift(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    goto :goto_ab

    .line 1709
    :cond_4e
    iget-wide v4, p0, Lcom/eblannft/core/GiftHook;->actionMatched:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Lcom/eblannft/core/GiftHook;->actionMatched:J

    .line 1710
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->lastActionReq:Ljava/lang/String;

    .line 1711
    const-string v1, "transfer"

    invoke-virtual {p4, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_7f

    .line 1712
    :try_start_65
    invoke-direct {p0, p3}, Lcom/eblannft/core/GiftHook;->handleTransfer(Ljava/lang/Object;)V
    :try_end_68
    .catchall {:try_start_65 .. :try_end_68} :catchall_69

    goto :goto_7f

    :catchall_69
    move-exception p4

    invoke-static {p4}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p4

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "transfer: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    iput-object p4, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :cond_7f
    :goto_7f
    if-eqz v0, :cond_9b

    .line 1715
    :try_start_81
    invoke-direct {p0, p3}, Lcom/eblannft/core/GiftHook;->applyPinOrderFromRequest(Ljava/lang/Object;)V
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_85

    goto :goto_9b

    :catchall_85
    move-exception p3

    invoke-static {p3}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "pinapply: "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    .line 1717
    :cond_9b
    :goto_9b
    aget-object p3, p1, p2

    const/4 p4, 0x1

    invoke-direct {p0, p3, p4}, Lcom/eblannft/core/GiftHook;->makeFakeSuccessWrapper(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_ab

    .line 1718
    aput-object p3, p1, p2

    iget-wide p1, p0, Lcom/eblannft/core/GiftHook;->actionWrapped:J

    add-long/2addr p1, v2

    iput-wide p1, p0, Lcom/eblannft/core/GiftHook;->actionWrapped:J

    :cond_ab
    :goto_ab
    return-void
.end method

.method private handleSavedGifts([Ljava/lang/Object;ILjava/lang/Object;)V
    .registers 11

    .line 2121
    invoke-static {}, Lcom/eblannft/core/Main;->ensureAccountNow()V

    .line 2122
    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->savedReqSeen:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/GiftHook;->savedReqSeen:J

    .line 2123
    const-string v0, "peer"

    invoke-static {p3, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_15

    .line 2124
    const-string v1, "null"

    goto :goto_1d

    :cond_15
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 2125
    :goto_1d
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/peer:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->lastReq:Ljava/lang/String;

    .line 2126
    invoke-direct {p0, p3}, Lcom/eblannft/core/GiftHook;->isFirstPage(Ljava/lang/Object;)Z

    move-result p3

    .line 2127
    invoke-direct {p0, v0}, Lcom/eblannft/core/GiftHook;->isSelf(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    .line 2128
    invoke-virtual {p0}, Lcom/eblannft/core/GiftHook;->hasGifts()Z

    move-result v0

    if-nez v0, :cond_4f

    goto :goto_ac

    .line 2129
    :cond_4f
    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->selfMatched:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/GiftHook;->selfMatched:J

    .line 2130
    aget-object v0, p1, p2

    invoke-direct {p0, v0, p3}, Lcom/eblannft/core/GiftHook;->makeWrapper(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_ac

    .line 2131
    aput-object p3, p1, p2

    iget-wide p1, p0, Lcom/eblannft/core/GiftHook;->wrapped:J

    add-long/2addr p1, v2

    iput-wide p1, p0, Lcom/eblannft/core/GiftHook;->wrapped:J

    return-void

    .line 2137
    :cond_64
    iget-object v1, p0, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v1, :cond_69

    goto :goto_ac

    .line 2138
    :cond_69
    invoke-direct {p0, v0}, Lcom/eblannft/core/GiftHook;->peerSignedId(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-eqz v6, :cond_ac

    .line 2139
    iget-wide v4, p0, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v6, v0, v4

    if-nez v6, :cond_7a

    goto :goto_ac

    .line 2140
    :cond_7a
    iget-object v4, p0, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    invoke-virtual {v4, v0, v1}, Lcom/eblannft/core/SyncClient;->requestRemoteState(J)V

    .line 2141
    iget-object v4, p0, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    invoke-virtual {v4, v0, v1}, Lcom/eblannft/core/SyncClient;->getCachedRecord(J)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_ac

    .line 2142
    invoke-static {v4}, Lcom/eblannft/core/SyncClient;->remoteGiftCount(Lorg/json/JSONObject;)I

    move-result v5

    if-gtz v5, :cond_8e

    goto :goto_ac

    .line 2143
    :cond_8e
    iget-wide v5, p0, Lcom/eblannft/core/GiftHook;->foreignSavedSeen:J

    add-long/2addr v5, v2

    iput-wide v5, p0, Lcom/eblannft/core/GiftHook;->foreignSavedSeen:J

    .line 2148
    invoke-direct {p0, v0, v1, v4}, Lcom/eblannft/core/GiftHook;->scheduleForeignPrepare(JLorg/json/JSONObject;)V

    .line 2149
    invoke-direct {p0, v0, v1, v4}, Lcom/eblannft/core/GiftHook;->isForeignCacheReady(JLorg/json/JSONObject;)Z

    move-result v4

    if-nez v4, :cond_9d

    goto :goto_ac

    .line 2150
    :cond_9d
    aget-object v4, p1, p2

    invoke-direct {p0, v4, v0, v1, p3}, Lcom/eblannft/core/GiftHook;->makeForeignWrapper(Ljava/lang/Object;JZ)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_ac

    .line 2151
    aput-object p3, p1, p2

    iget-wide p1, p0, Lcom/eblannft/core/GiftHook;->foreignWrapped:J

    add-long/2addr p1, v2

    iput-wide p1, p0, Lcom/eblannft/core/GiftHook;->foreignWrapped:J

    :cond_ac
    :goto_ac
    return-void
.end method

.method private handleTransfer(Ljava/lang/Object;)V
    .registers 12

    .line 1737
    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->transferSeen:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/GiftHook;->transferSeen:J

    const/4 v0, 0x0

    .line 1738
    invoke-direct {p0, p1, v0}, Lcom/eblannft/core/GiftHook;->extractTransferRecipient(Ljava/lang/Object;I)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_19

    .line 1739
    iput-wide v4, p0, Lcom/eblannft/core/GiftHook;->lastTransferTo:J

    iget-wide v8, p0, Lcom/eblannft/core/GiftHook;->transferMatched:J

    add-long/2addr v8, v2

    iput-wide v8, p0, Lcom/eblannft/core/GiftHook;->transferMatched:J

    .line 1740
    :cond_19
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1741
    invoke-direct {p0, p1, v1, v0}, Lcom/eblannft/core/GiftHook;->collectOrderedTokens(Ljava/lang/Object;Ljava/util/List;I)V

    .line 1742
    invoke-direct {p0, v1}, Lcom/eblannft/core/GiftHook;->findOurGiftForTokens(Ljava/util/List;)Lcom/eblannft/core/GiftHook$Inj;

    move-result-object v0

    if-eqz v0, :cond_29

    .line 1743
    iget-wide v6, v0, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    :cond_29
    if-eqz v0, :cond_3e

    .line 1745
    iget-object v2, v0, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    if-eqz v2, :cond_3e

    .line 1746
    iget-object v0, v0, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    const-string v2, "slug"

    invoke-static {v0, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_3e

    .line 1747
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_40

    .line 1750
    :cond_3e
    const-string v0, "?"

    :goto_40
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "transfer[to="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " gid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " slug="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " toks="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " req="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastTransferDiag:Ljava/lang/String;

    return-void
.end method

.method private handleWear([Ljava/lang/Object;ILjava/lang/Object;)V
    .registers 11

    const/4 v0, 0x0

    .line 2245
    invoke-direct {p0, p3, v0}, Lcom/eblannft/core/GiftHook;->extractCollectibleId(Ljava/lang/Object;I)J

    move-result-wide v1

    const-wide/16 v3, 0x1

    const-wide/16 v5, 0x0

    cmp-long p3, v1, v5

    if-gtz p3, :cond_52

    .line 2251
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->identity:Lcom/eblannft/core/Identity;

    if-eqz p1, :cond_a2

    invoke-virtual {p1}, Lcom/eblannft/core/Identity;->isWearActive()Z

    move-result p1

    if-eqz p1, :cond_a2

    .line 2252
    iget-wide p1, p0, Lcom/eblannft/core/GiftHook;->wearReqSeen:J

    add-long/2addr p1, v3

    iput-wide p1, p0, Lcom/eblannft/core/GiftHook;->wearReqSeen:J

    .line 2254
    :try_start_1c
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->identity:Lcom/eblannft/core/Identity;

    const/4 p2, 0x0

    invoke-virtual {p1, v5, v6, p2}, Lcom/eblannft/core/Identity;->setWear(JLorg/json/JSONObject;)V

    .line 2255
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-eqz p1, :cond_2c

    invoke-virtual {p1, v5, v6, p2}, Lcom/eblannft/core/Store;->saveWear(JLorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastWearStatus:Ljava/lang/String;

    .line 2256
    :cond_2c
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->notifier:Lcom/eblannft/core/Notifier;

    if-eqz p1, :cond_33

    invoke-virtual {p1}, Lcom/eblannft/core/Notifier;->refresh()V

    .line 2257
    :cond_33
    iget-wide p1, p0, Lcom/eblannft/core/GiftHook;->wearCleared:J

    add-long/2addr p1, v3

    iput-wide p1, p0, Lcom/eblannft/core/GiftHook;->wearCleared:J

    .line 2258
    iput-wide v5, p0, Lcom/eblannft/core/GiftHook;->lastWearCid:J
    :try_end_3a
    .catchall {:try_start_1c .. :try_end_3a} :catchall_3b

    return-void

    :catchall_3b
    move-exception p1

    .line 2259
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "wearclear: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void

    .line 2264
    :cond_52
    invoke-direct {p0, v1, v2}, Lcom/eblannft/core/GiftHook;->findInjectedGiftByCid(J)Ljava/lang/Object;

    move-result-object p3

    if-nez p3, :cond_59

    goto :goto_a2

    .line 2266
    :cond_59
    iget-wide v5, p0, Lcom/eblannft/core/GiftHook;->wearReqSeen:J

    add-long/2addr v5, v3

    iput-wide v5, p0, Lcom/eblannft/core/GiftHook;->wearReqSeen:J

    .line 2268
    :try_start_5e
    invoke-direct {p0, p3}, Lcom/eblannft/core/GiftHook;->computeWearData(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    .line 2269
    iget-object v5, p0, Lcom/eblannft/core/GiftHook;->identity:Lcom/eblannft/core/Identity;

    if-eqz v5, :cond_69

    invoke-virtual {v5, v1, v2, p3}, Lcom/eblannft/core/Identity;->setWear(JLorg/json/JSONObject;)V

    .line 2270
    :cond_69
    iget-object v5, p0, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-eqz v5, :cond_73

    invoke-virtual {v5, v1, v2, p3}, Lcom/eblannft/core/Store;->saveWear(JLorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/eblannft/core/GiftHook;->lastWearStatus:Ljava/lang/String;

    .line 2271
    :cond_73
    iget-object p3, p0, Lcom/eblannft/core/GiftHook;->notifier:Lcom/eblannft/core/Notifier;

    if-eqz p3, :cond_7a

    invoke-virtual {p3}, Lcom/eblannft/core/Notifier;->refresh()V

    .line 2272
    :cond_7a
    iget-wide v5, p0, Lcom/eblannft/core/GiftHook;->wearApplied:J

    add-long/2addr v5, v3

    iput-wide v5, p0, Lcom/eblannft/core/GiftHook;->wearApplied:J

    .line 2273
    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->lastWearCid:J
    :try_end_81
    .catchall {:try_start_5e .. :try_end_81} :catchall_82

    goto :goto_98

    :catchall_82
    move-exception p3

    .line 2275
    invoke-static {p3}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "wear: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    .line 2277
    :goto_98
    aget-object p3, p1, p2

    invoke-direct {p0, p3, v0}, Lcom/eblannft/core/GiftHook;->makeFakeSuccessWrapper(Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p3

    if-eqz p3, :cond_a2

    .line 2278
    aput-object p3, p1, p2

    :cond_a2
    :goto_a2
    return-void
.end method

.method private inject(Ljava/lang/Object;Z)V
    .registers 23

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "page>1 strip="

    const-string v3, "no gifts list in "

    .line 2739
    iget-wide v4, v1, Lcom/eblannft/core/GiftHook;->injectCalls:J

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    iput-wide v4, v1, Lcom/eblannft/core/GiftHook;->injectCalls:J

    .line 2740
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    .line 2742
    :try_start_16
    const-string v8, "gifts"

    invoke-static {v0, v8}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 2743
    instance-of v9, v8, Ljava/util/List;

    if-nez v9, :cond_24

    invoke-direct/range {p0 .. p1}, Lcom/eblannft/core/GiftHook;->findGiftsList(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    .line 2744
    :cond_24
    instance-of v9, v8, Ljava/util/List;

    if-nez v9, :cond_53

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;
    :try_end_3f
    .catchall {:try_start_16 .. :try_end_3f} :catchall_1a2

    .line 2801
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v4

    div-long/2addr v2, v6

    .line 2802
    iget-wide v4, v1, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_4d

    :goto_4b
    iput-wide v2, v1, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    .line 2803
    :cond_4d
    iget-wide v4, v1, Lcom/eblannft/core/GiftHook;->totalInjectMs:J

    add-long/2addr v4, v2

    iput-wide v4, v1, Lcom/eblannft/core/GiftHook;->totalInjectMs:J

    return-void

    .line 2746
    :cond_53
    :try_start_53
    check-cast v8, Ljava/util/List;

    .line 2748
    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->injectedList()Ljava/util/List;

    move-result-object v3

    .line 2749
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v9
    :try_end_5d
    .catchall {:try_start_53 .. :try_end_5d} :catchall_1a2

    if-eqz v9, :cond_6c

    .line 2801
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v4

    div-long/2addr v2, v6

    .line 2802
    iget-wide v4, v1, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_4d

    goto :goto_4b

    .line 2751
    :cond_6c
    :try_start_6c
    iget-object v9, v1, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    const/4 v10, 0x1

    if-eqz v9, :cond_79

    invoke-virtual {v9}, Lcom/eblannft/core/Store;->isHideOfficialGifts()Z

    move-result v9
    :try_end_75
    .catchall {:try_start_6c .. :try_end_75} :catchall_1a2

    if-eqz v9, :cond_79

    const/4 v9, 0x1

    goto :goto_7a

    :cond_79
    const/4 v9, 0x0

    :goto_7a
    const-wide/16 v12, 0x0

    .line 2754
    const-string v14, "count"

    if-nez p2, :cond_ba

    if-eqz v9, :cond_87

    .line 2755
    :try_start_82
    invoke-direct {v1, v8, v3}, Lcom/eblannft/core/GiftHook;->stripNonOurs(Ljava/util/List;Ljava/util/List;)I

    move-result v11
    :try_end_86
    .catchall {:try_start_82 .. :try_end_86} :catchall_1a2

    goto :goto_88

    :cond_87
    const/4 v11, 0x0

    :goto_88
    if-eqz v11, :cond_9d

    .line 2757
    :try_start_8a
    invoke-static {v0, v14}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v8
    :try_end_8e
    .catchall {:try_start_8a .. :try_end_8e} :catchall_99

    move-wide v15, v6

    int-to-long v6, v11

    sub-long/2addr v8, v6

    .line 2758
    :try_start_91
    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-static {v0, v14, v6, v7}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    goto :goto_9e

    :catchall_99
    move-exception v0

    move-wide v15, v6

    goto/16 :goto_19f

    :cond_9d
    move-wide v15, v6

    .line 2760
    :goto_9e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastInjectDiag:Ljava/lang/String;
    :try_end_ad
    .catchall {:try_start_91 .. :try_end_ad} :catchall_19e

    .line 2801
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v4

    div-long/2addr v2, v15

    .line 2802
    iget-wide v4, v1, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_4d

    goto :goto_4b

    :cond_ba
    move-wide v15, v6

    .line 2769
    :try_start_bb
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    .line 2772
    iget-object v6, v1, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-eqz v6, :cond_ce

    invoke-virtual {v6}, Lcom/eblannft/core/Store;->isHideOfficialGifts()Z

    move-result v6

    if-eqz v6, :cond_ce

    invoke-direct {v1, v8, v3}, Lcom/eblannft/core/GiftHook;->stripNonOurs(Ljava/util/List;Ljava/util/List;)I

    move-result v6

    goto :goto_cf

    :cond_ce
    const/4 v6, 0x0

    .line 2773
    :goto_cf
    invoke-direct {v1, v8, v3}, Lcom/eblannft/core/GiftHook;->removeExistingUniqueByIds(Ljava/util/List;Ljava/util/List;)I

    move-result v7

    add-int/2addr v7, v6

    .line 2775
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v9, 0x0

    :goto_d9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_107

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v11, v17

    check-cast v11, Lcom/eblannft/core/GiftHook$Inj;
    :try_end_e7
    .catchall {:try_start_bb .. :try_end_e7} :catchall_19e

    move-wide/from16 v18, v15

    .line 2776
    :try_start_e9
    iget-object v15, v11, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    if-nez v15, :cond_ee

    goto :goto_f6

    .line 2777
    :cond_ee
    iget-object v15, v11, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    invoke-static {v8, v15}, Lcom/eblannft/core/GiftHook;->containsSameRef(Ljava/util/List;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_f9

    :goto_f6
    move-wide/from16 v15, v18

    goto :goto_d9

    .line 2778
    :cond_f9
    iget-object v15, v11, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    invoke-direct {v1, v8, v15}, Lcom/eblannft/core/GiftHook;->findInsertIndexBySort(Ljava/util/List;Ljava/lang/Object;)I

    move-result v15

    .line 2779
    iget-object v11, v11, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    invoke-interface {v8, v15, v11}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_f6

    :cond_107
    move-wide/from16 v18, v15

    .line 2783
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v6

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "before="

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, " removed="

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, " added="

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, " after="

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " mine="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/eblannft/core/GiftHook;->lastInjectDiag:Ljava/lang/String;
    :try_end_14e
    .catchall {:try_start_e9 .. :try_end_14e} :catchall_19c

    .line 2786
    :try_start_14e
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2787
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_157
    :goto_157
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_16d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/eblannft/core/GiftHook$Inj;

    iget-object v8, v6, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    if-eqz v8, :cond_157

    iget-object v6, v6, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_157

    .line 2788
    :cond_16d
    invoke-direct {v1, v0, v2}, Lcom/eblannft/core/GiftHook;->injectSenderUsers(Ljava/lang/Object;Ljava/util/List;)V
    :try_end_170
    .catchall {:try_start_14e .. :try_end_170} :catchall_170

    .line 2791
    :catchall_170
    :try_start_170
    iput-boolean v10, v1, Lcom/eblannft/core/GiftHook;->haveInjectedSelf:Z

    sub-int v2, v9, v7

    if-eqz v2, :cond_18e

    .line 2794
    iget-wide v6, v1, Lcom/eblannft/core/GiftHook;->injectedTotal:J

    if-lez v9, :cond_17c

    move v11, v9

    goto :goto_17d

    :cond_17c
    const/4 v11, 0x0

    :goto_17d
    int-to-long v8, v11

    add-long/2addr v6, v8

    iput-wide v6, v1, Lcom/eblannft/core/GiftHook;->injectedTotal:J

    .line 2795
    invoke-static {v0, v14}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6

    int-to-long v2, v2

    add-long/2addr v6, v2

    .line 2796
    invoke-static {v12, v13, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-static {v0, v14, v2, v3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z
    :try_end_18e
    .catchall {:try_start_170 .. :try_end_18e} :catchall_19c

    .line 2801
    :cond_18e
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v4

    div-long v2, v2, v18

    .line 2802
    iget-wide v4, v1, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_1cd

    goto :goto_1cb

    :catchall_19c
    move-exception v0

    goto :goto_1a5

    :catchall_19e
    move-exception v0

    :goto_19f
    move-wide/from16 v18, v15

    goto :goto_1a5

    :catchall_1a2
    move-exception v0

    move-wide/from16 v18, v6

    .line 2799
    :goto_1a5
    :try_start_1a5
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "inject: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;
    :try_end_1be
    .catchall {:try_start_1a5 .. :try_end_1be} :catchall_1d3

    .line 2801
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v4

    div-long v2, v2, v18

    .line 2802
    iget-wide v4, v1, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_1cd

    :goto_1cb
    iput-wide v2, v1, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    .line 2803
    :cond_1cd
    iget-wide v4, v1, Lcom/eblannft/core/GiftHook;->totalInjectMs:J

    add-long/2addr v4, v2

    iput-wide v4, v1, Lcom/eblannft/core/GiftHook;->totalInjectMs:J

    return-void

    :catchall_1d3
    move-exception v0

    .line 2801
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v4

    div-long v2, v2, v18

    .line 2802
    iget-wide v4, v1, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    cmp-long v6, v2, v4

    if-lez v6, :cond_1e3

    iput-wide v2, v1, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    .line 2803
    :cond_1e3
    iget-wide v4, v1, Lcom/eblannft/core/GiftHook;->totalInjectMs:J

    add-long/2addr v4, v2

    iput-wide v4, v1, Lcom/eblannft/core/GiftHook;->totalInjectMs:J

    .line 2804
    throw v0
.end method

.method private injectForeign(Ljava/lang/Object;JZ)V
    .registers 24

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    .line 2483
    const-string v4, "count"

    const-string v5, "gifts"

    iget-wide v6, v1, Lcom/eblannft/core/GiftHook;->foreignInjectCalls:J

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    iput-wide v6, v1, Lcom/eblannft/core/GiftHook;->foreignInjectCalls:J

    .line 2485
    :try_start_11
    invoke-static {v0, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 2486
    instance-of v7, v6, Ljava/util/List;

    if-nez v7, :cond_1d

    invoke-direct/range {p0 .. p1}, Lcom/eblannft/core/GiftHook;->findGiftsList(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 2487
    :cond_1d
    instance-of v7, v6, Ljava/util/List;

    if-nez v7, :cond_23

    goto/16 :goto_131

    .line 2489
    :cond_23
    check-cast v6, Ljava/util/List;

    .line 2491
    iget-object v7, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v7, :cond_2b

    const/4 v7, 0x0

    goto :goto_2f

    :cond_2b
    invoke-virtual {v7, v2, v3}, Lcom/eblannft/core/SyncClient;->getCachedRecord(J)Lorg/json/JSONObject;

    move-result-object v7

    :goto_2f
    if-nez v7, :cond_33

    goto/16 :goto_131

    .line 2493
    :cond_33
    invoke-direct {v1, v2, v3, v7}, Lcom/eblannft/core/GiftHook;->foreignWrappersFor(JLorg/json/JSONObject;)Ljava/util/List;

    move-result-object v2

    .line 2494
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3f

    goto/16 :goto_131

    :cond_3f
    if-nez p4, :cond_43

    goto/16 :goto_131

    .line 2498
    :cond_43
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 2499
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_4c
    :goto_4c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9
    :try_end_50
    .catchall {:try_start_11 .. :try_end_50} :catchall_11b

    const-string v10, "id"

    const-string v11, "gift"

    const-wide/16 v12, 0x0

    if-eqz v9, :cond_7a

    :try_start_58
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 2500
    invoke-static {v9, v11}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_64

    move-wide v10, v12

    goto :goto_68

    .line 2501
    :cond_64
    invoke-static {v9, v10}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v10

    :goto_68
    cmp-long v14, v10, v12

    if-lez v14, :cond_4c

    .line 2502
    invoke-static {v9}, Lcom/eblannft/core/GiftHook;->isUnique(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4c

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4c

    .line 2505
    :cond_7a
    const-string v8, "hide_official_gifts"

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 2506
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v14

    const/4 v15, 0x1

    sub-int/2addr v14, v15

    const/16 v16, 0x0

    :goto_89
    if-ltz v14, :cond_bc

    .line 2507
    invoke-interface {v6, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v11}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_98

    move-wide/from16 v17, v12

    goto :goto_9c

    .line 2508
    :cond_98
    invoke-static {v9, v10}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v17

    :goto_9c
    cmp-long v9, v17, v12

    if-lez v9, :cond_ac

    .line 2509
    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ac

    const/4 v9, 0x1

    goto :goto_ad

    :cond_ac
    const/4 v9, 0x0

    :goto_ad
    if-nez v9, :cond_b3

    if-eqz v8, :cond_b8

    if-nez v9, :cond_b8

    .line 2511
    :cond_b3
    invoke-interface {v6, v14}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v16, v16, 0x1

    :cond_b8
    add-int/lit8 v14, v14, -0x1

    const/4 v9, 0x0

    goto :goto_89

    .line 2514
    :cond_bc
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :cond_c1
    :goto_c1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_de

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_c1

    .line 2515
    invoke-static {v6, v8}, Lcom/eblannft/core/GiftHook;->containsSameRef(Ljava/util/List;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d4

    goto :goto_c1

    .line 2516
    :cond_d4
    invoke-direct {v1, v6, v8}, Lcom/eblannft/core/GiftHook;->findInsertIndexBySort(Ljava/util/List;Ljava/lang/Object;)I

    move-result v9

    .line 2517
    invoke-interface {v6, v9, v8}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_c1

    :cond_de
    sub-int v2, v3, v16

    if-eqz v2, :cond_f9

    .line 2522
    iget-wide v8, v1, Lcom/eblannft/core/GiftHook;->foreignInjected:J

    if-lez v3, :cond_e7

    goto :goto_e8

    :cond_e7
    const/4 v3, 0x0

    :goto_e8
    int-to-long v10, v3

    add-long/2addr v8, v10

    iput-wide v8, v1, Lcom/eblannft/core/GiftHook;->foreignInjected:J

    .line 2523
    invoke-static {v0, v4}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v8

    int-to-long v2, v2

    add-long/2addr v8, v2

    .line 2524
    invoke-static {v12, v13, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-static {v0, v4, v2, v3}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z
    :try_end_f9
    .catchall {:try_start_58 .. :try_end_f9} :catchall_11b

    .line 2529
    :cond_f9
    :try_start_f9
    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 2530
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v2, :cond_117

    const/4 v9, 0x0

    .line 2531
    :goto_105
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v9, v4, :cond_117

    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_114

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_114
    add-int/lit8 v9, v9, 0x1

    goto :goto_105

    .line 2532
    :cond_117
    invoke-direct {v1, v0, v3}, Lcom/eblannft/core/GiftHook;->injectSenderUsers(Ljava/lang/Object;Ljava/util/List;)V
    :try_end_11a
    .catchall {:try_start_f9 .. :try_end_11a} :catchall_131

    goto :goto_131

    :catchall_11b
    move-exception v0

    .line 2535
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "injectForeign: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :catchall_131
    :goto_131
    return-void
.end method

.method private injectModeTabs(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 15

    .line 654
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz p1, :cond_ac

    .line 655
    array-length v0, p1

    const/4 v1, 0x1

    if-lt v0, v1, :cond_ac

    const/4 v0, 0x0

    aget-object v2, p1, v0

    instance-of v3, v2, Ljava/util/List;

    if-nez v3, :cond_11

    goto/16 :goto_ac

    .line 656
    :cond_11
    check-cast v2, Ljava/util/List;

    .line 657
    array-length v3, p1

    const/4 v4, 0x2

    if-lt v3, v4, :cond_1a

    aget-object p1, p1, v1

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x0

    :goto_1b
    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->_pickerAdapter:Ljava/lang/Object;

    .line 658
    iget-wide v3, p0, Lcom/eblannft/core/GiftHook;->pickerFills:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/eblannft/core/GiftHook;->pickerFills:J

    .line 665
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    const/4 v3, -0x1

    const/4 v4, 0x0

    :goto_2a
    if-ge v4, p1, :cond_61

    .line 667
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_33

    goto :goto_5e

    .line 669
    :cond_33
    const-string v8, "id"

    invoke-static {v7, v8}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v8

    const-wide/32 v10, 0x65626c6e

    cmp-long v12, v8, v10

    if-nez v12, :cond_41

    goto :goto_ac

    :cond_41
    if-gez v3, :cond_5e

    .line 671
    const-string v8, "object"

    invoke-static {v7, v8}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 672
    instance-of v8, v7, Ljava/util/List;

    if-eqz v8, :cond_5e

    check-cast v7, Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5e

    .line 673
    invoke-interface {v7, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/CharSequence;

    if-eqz v7, :cond_5e

    move v3, v4

    :cond_5e
    :goto_5e
    add-int/lit8 v4, v4, 0x1

    goto :goto_2a

    .line 677
    :cond_61
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->tabCallback()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_6c

    .line 678
    const-string p1, "picker: no callback cls"

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    return-void

    .line 679
    :cond_6c
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->tabLabels()Ljava/util/ArrayList;

    move-result-object v0

    iget-boolean v4, p0, Lcom/eblannft/core/GiftHook;->pickerVisualMode:Z

    xor-int/2addr v4, v1

    invoke-direct {p0, v0, v4, p1}, Lcom/eblannft/core/GiftHook;->buildTabsUItem(Ljava/util/ArrayList;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_7e

    .line 680
    const-string p1, "picker: asTabs failed"

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    return-void

    :cond_7e
    if-ltz v3, :cond_84

    .line 682
    invoke-interface {v2, v3, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_8f

    .line 683
    :cond_84
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-interface {v2, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 684
    :goto_8f
    iget-wide v2, p0, Lcom/eblannft/core/GiftHook;->tabsInjected:J

    add-long/2addr v2, v5

    iput-wide v2, p0, Lcom/eblannft/core/GiftHook;->tabsInjected:J

    .line 687
    iget-boolean p1, p0, Lcom/eblannft/core/GiftHook;->pickerWarnShown:Z

    if-nez p1, :cond_ac

    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-eqz p1, :cond_ac

    invoke-virtual {p1}, Lcom/eblannft/core/Store;->isPickerWarnShown()Z

    move-result p1

    if-nez p1, :cond_ac

    .line 688
    iput-boolean v1, p0, Lcom/eblannft/core/GiftHook;->pickerWarnShown:Z

    .line 689
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    invoke-virtual {p1}, Lcom/eblannft/core/Store;->markPickerWarnShown()V

    .line 690
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->showPickerWarning()V

    :cond_ac
    :goto_ac
    return-void
.end method

.method private injectSenderUsers(Ljava/lang/Object;Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 2546
    const-string v0, "users"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 2547
    instance-of v0, p1, Ljava/util/List;

    if-nez v0, :cond_c

    goto/16 :goto_92

    .line 2549
    :cond_c
    check-cast p1, Ljava/util/List;

    .line 2550
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_12
    :goto_12
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_92

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    if-nez v0, :cond_21

    goto :goto_12

    .line 2552
    :cond_21
    const-string v1, "identity_config"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_32

    .line 2553
    const-string v4, "from_user_id"

    invoke-virtual {v1, v4, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    goto :goto_33

    :cond_32
    move-wide v4, v2

    :goto_33
    cmp-long v1, v4, v2

    if-gtz v1, :cond_38

    goto :goto_12

    .line 2555
    :cond_38
    const-string v1, "custom_from_name"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_12

    .line 2556
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4d

    goto :goto_12

    .line 2558
    :cond_4d
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_51
    :goto_51
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_68

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    :try_start_5b
    const-string v7, "id"

    invoke-static {v6, v7}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v6
    :try_end_61
    .catchall {:try_start_5b .. :try_end_61} :catchall_66

    cmp-long v8, v6, v4

    if-nez v8, :cond_51

    goto :goto_12

    :catchall_66
    nop

    goto :goto_51

    .line 2560
    :cond_68
    invoke-direct {p0, v4, v5}, Lcom/eblannft/core/GiftHook;->cachedUser(J)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_6f

    goto :goto_12

    .line 2561
    :cond_6f
    const-string v3, "custom_from_username"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_84

    .line 2564
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_84

    invoke-direct {p0, v4, v5, v0}, Lcom/eblannft/core/GiftHook;->resolveSender(JLjava/lang/String;)V

    .line 2565
    :cond_84
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v4, v5, v1, v0}, Lcom/eblannft/core/GiftHook;->buildSenderUser(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 2566
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_92
    :goto_92
    return-void
.end method

.method private injectedList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Inj;",
            ">;"
        }
    .end annotation

    .line 2911
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->injected:Ljava/util/List;

    if-eqz v0, :cond_5

    return-object v0

    .line 2912
    :cond_5
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->buildInjected()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private installBalanceGuardHook()Ljava/lang/String;
    .registers 8

    .line 571
    :try_start_0
    const-string v0, "org.telegram.ui.Stars.StarsController"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_b

    .line 572
    const-string v0, "balGuard: no StarsController"

    return-object v0

    .line 574
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    if-ge v2, v1, :cond_49

    aget-object v4, v0, v2

    .line 575
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "balanceAvailable"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_46

    invoke-static {v4}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v5

    if-eqz v5, :cond_29

    goto :goto_46

    .line 576
    :cond_29
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-eq v5, v6, :cond_32

    goto :goto_46

    :cond_32
    const/4 v5, 0x1

    .line 577
    invoke-virtual {v4, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 578
    iget-object v5, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    new-instance v6, Lcom/eblannft/core/GiftHook$9;

    invoke-direct {v6, p0}, Lcom/eblannft/core/GiftHook$9;-><init>(Lcom/eblannft/core/GiftHook;)V

    invoke-static {v4, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    :cond_46
    :goto_46
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_49
    if-lez v3, :cond_65

    .line 587
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "balGuard=ok("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_65
    const-string v0, "balGuard: balanceAvailable not found"
    :try_end_67
    .catchall {:try_start_0 .. :try_end_67} :catchall_68

    return-object v0

    :catchall_68
    move-exception v0

    .line 588
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "balGuard FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private installBuyHook()Ljava/lang/String;
    .registers 8

    .line 542
    :try_start_0
    const-string v0, "org.telegram.ui.Stars.StarsController"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_b

    .line 543
    const-string v0, "buyHook: no StarsController"

    return-object v0

    .line 545
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    if-ge v2, v1, :cond_3a

    aget-object v4, v0, v2

    .line 546
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "buyResellingGift"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_23

    goto :goto_37

    :cond_23
    const/4 v5, 0x1

    .line 547
    invoke-virtual {v4, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 548
    iget-object v5, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    new-instance v6, Lcom/eblannft/core/GiftHook$8;

    invoke-direct {v6, p0}, Lcom/eblannft/core/GiftHook$8;-><init>(Lcom/eblannft/core/GiftHook;)V

    invoke-static {v4, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    :goto_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_3a
    if-lez v3, :cond_56

    .line 556
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "buyHook=ok("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_56
    const-string v0, "buyHook: buyResellingGift not found"
    :try_end_58
    .catchall {:try_start_0 .. :try_end_58} :catchall_59

    return-object v0

    :catchall_59
    move-exception v0

    .line 557
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "buyHook FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private installChatOpenHook()Ljava/lang/String;
    .registers 7

    .line 1337
    :try_start_0
    const-string v0, "org.telegram.ui.ChatActivity"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_b

    .line 1338
    const-string v0, "chatOpenHook: no ChatActivity"

    return-object v0

    .line 1340
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_2b

    aget-object v3, v0, v2

    .line 1341
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "onBecomeFullyVisible"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-static {v3}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v4

    if-nez v4, :cond_28

    goto :goto_2c

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_2b
    const/4 v3, 0x0

    :goto_2c
    if-nez v3, :cond_31

    .line 1343
    const-string v0, "chatOpenHook: method not found"

    return-object v0

    :cond_31
    const/4 v0, 0x1

    .line 1344
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1345
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    new-instance v1, Lcom/eblannft/core/GiftHook$23;

    invoke-direct {v1, p0}, Lcom/eblannft/core/GiftHook$23;-><init>(Lcom/eblannft/core/GiftHook;)V

    invoke-static {v3, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1356
    const-string v0, "chatOpenHook=ok"
    :try_end_45
    .catchall {:try_start_0 .. :try_end_45} :catchall_46

    return-object v0

    :catchall_46
    move-exception v0

    .line 1357
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "chatOpenHook FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private installGiftPickerHook()Ljava/lang/String;
    .registers 8

    .line 629
    :try_start_0
    const-string v0, "org.telegram.ui.Gifts.GiftSheet"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_b

    .line 630
    const-string v0, "pickerHook: no GiftSheet"

    return-object v0

    .line 632
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    if-ge v3, v1, :cond_38

    aget-object v4, v0, v3

    .line 633
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "fillItems"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_23

    goto :goto_35

    .line 634
    :cond_23
    invoke-static {v4}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v5

    const/4 v6, 0x2

    if-eq v5, v6, :cond_2b

    goto :goto_35

    .line 635
    :cond_2b
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    aget-object v5, v5, v2

    const-class v6, Ljava/util/ArrayList;

    if-eq v5, v6, :cond_39

    :goto_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_38
    const/4 v4, 0x0

    :cond_39
    if-nez v4, :cond_3e

    .line 638
    const-string v0, "pickerHook: fillItems not found"

    return-object v0

    :cond_3e
    const/4 v0, 0x1

    .line 639
    invoke-virtual {v4, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 640
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    new-instance v1, Lcom/eblannft/core/GiftHook$10;

    invoke-direct {v1, p0}, Lcom/eblannft/core/GiftHook$10;-><init>(Lcom/eblannft/core/GiftHook;)V

    invoke-static {v4, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 646
    const-string v0, "pickerHook=ok"
    :try_end_52
    .catchall {:try_start_0 .. :try_end_52} :catchall_53

    return-object v0

    :catchall_53
    move-exception v0

    .line 647
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pickerHook FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private installInvalidateGuard()Ljava/lang/String;
    .registers 9

    .line 273
    :try_start_0
    const-string v0, "org.telegram.ui.Stars.StarsController"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_b

    .line 274
    const-string v0, "invalGuard: no StarsController"

    return-object v0

    .line 275
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    if-ge v3, v1, :cond_73

    aget-object v4, v0, v3

    .line 276
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "invalidateProfileGifts"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_70

    invoke-static {v4}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_2a

    goto :goto_70

    .line 277
    :cond_2a
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    aget-object v5, v5, v2

    .line 278
    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v5, v7, :cond_41

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq v5, v7, :cond_41

    const-class v7, Ljava/lang/Long;

    if-eq v5, v7, :cond_41

    const-class v7, Ljava/lang/Integer;

    if-eq v5, v7, :cond_41

    goto :goto_70

    .line 279
    :cond_41
    invoke-virtual {v4, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 280
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    new-instance v1, Lcom/eblannft/core/GiftHook$3;

    invoke-direct {v1, p0}, Lcom/eblannft/core/GiftHook$3;-><init>(Lcom/eblannft/core/GiftHook;)V

    invoke-static {v4, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 285
    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalGuard=ok("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_70
    :goto_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 287
    :cond_73
    const-string v0, "invalGuard: method not found"
    :try_end_75
    .catchall {:try_start_0 .. :try_end_75} :catchall_76

    return-object v0

    :catchall_76
    move-exception v0

    .line 288
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invalGuard FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private installResellHook()Ljava/lang/String;
    .registers 8

    .line 338
    :try_start_0
    const-string v0, "org.telegram.ui.Stars.StarsController"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_b

    .line 339
    const-string v0, "resellHook: no StarsController"

    return-object v0

    .line 341
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    if-ge v2, v1, :cond_3a

    aget-object v4, v0, v2

    .line 342
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "updateStarGiftPrice"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_23

    goto :goto_37

    :cond_23
    const/4 v5, 0x1

    .line 343
    invoke-virtual {v4, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 344
    iget-object v5, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    new-instance v6, Lcom/eblannft/core/GiftHook$5;

    invoke-direct {v6, p0}, Lcom/eblannft/core/GiftHook$5;-><init>(Lcom/eblannft/core/GiftHook;)V

    invoke-static {v4, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    :goto_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_3a
    if-lez v3, :cond_56

    .line 352
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "resellHook=ok("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_56
    const-string v0, "resellHook: updateStarGiftPrice not found"
    :try_end_58
    .catchall {:try_start_0 .. :try_end_58} :catchall_59

    return-object v0

    :catchall_59
    move-exception v0

    .line 353
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "resellHook FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private installSendGiftHook()Ljava/lang/String;
    .registers 8

    .line 818
    :try_start_0
    const-string v0, "org.telegram.ui.Stars.StarsController"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_b

    .line 819
    const-string v0, "sendHook: no StarsController"

    return-object v0

    .line 821
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    if-ge v2, v1, :cond_3a

    aget-object v4, v0, v2

    .line 822
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "buyStarGift"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_23

    goto :goto_37

    :cond_23
    const/4 v5, 0x1

    .line 823
    invoke-virtual {v4, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 824
    iget-object v5, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    new-instance v6, Lcom/eblannft/core/GiftHook$14;

    invoke-direct {v6, p0}, Lcom/eblannft/core/GiftHook$14;-><init>(Lcom/eblannft/core/GiftHook;)V

    invoke-static {v4, v6}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    :goto_37
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_3a
    if-lez v3, :cond_56

    .line 832
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendHook=ok("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_56
    const-string v0, "sendHook: buyStarGift not found"
    :try_end_58
    .catchall {:try_start_0 .. :try_end_58} :catchall_59

    return-object v0

    :catchall_59
    move-exception v0

    .line 833
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendHook FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private installSendSheetHook()Ljava/lang/String;
    .registers 7

    .line 849
    :try_start_0
    const-string v0, "org.telegram.ui.Gifts.SendGiftSheet"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_b

    .line 850
    const-string v0, "sendSheet: no SendGiftSheet"

    return-object v0

    .line 852
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_2b

    aget-object v3, v0, v2

    .line 853
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "buyStarGift"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-static {v3}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v4

    if-nez v4, :cond_28

    goto :goto_2c

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_2b
    const/4 v3, 0x0

    :goto_2c
    if-nez v3, :cond_31

    .line 855
    const-string v0, "sendSheet: buyStarGift() not found"

    return-object v0

    :cond_31
    const/4 v0, 0x1

    .line 856
    invoke-virtual {v3, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 857
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    new-instance v1, Lcom/eblannft/core/GiftHook$15;

    invoke-direct {v1, p0}, Lcom/eblannft/core/GiftHook$15;-><init>(Lcom/eblannft/core/GiftHook;)V

    invoke-static {v3, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 863
    const-string v0, "sendSheet=ok"
    :try_end_45
    .catchall {:try_start_0 .. :try_end_45} :catchall_46

    return-object v0

    :catchall_46
    move-exception v0

    .line 864
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sendSheet FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private installTransferHook()Ljava/lang/String;
    .registers 10

    .line 302
    :try_start_0
    const-string v0, "org.telegram.ui.Stars.StarGiftSheet"

    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_b

    .line 303
    const-string v0, "xferHook: no StarGiftSheet"

    return-object v0

    .line 305
    :cond_b
    invoke-virtual {v0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_12
    const/4 v4, 0x1

    if-ge v3, v1, :cond_3b

    aget-object v5, v0, v3

    .line 306
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "doTransfer"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_24

    goto :goto_38

    .line 307
    :cond_24
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 308
    array-length v7, v6

    if-lt v7, v4, :cond_38

    aget-object v7, v6, v2

    sget-object v8, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v7, v8, :cond_3c

    aget-object v6, v6, v2

    const-class v7, Ljava/lang/Long;

    if-ne v6, v7, :cond_38

    goto :goto_3c

    :cond_38
    :goto_38
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_3b
    const/4 v5, 0x0

    :cond_3c
    :goto_3c
    if-nez v5, :cond_41

    .line 310
    const-string v0, "xferHook: doTransfer not found"

    return-object v0

    .line 312
    :cond_41
    invoke-virtual {v5, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 313
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    new-instance v1, Lcom/eblannft/core/GiftHook$4;

    invoke-direct {v1, p0}, Lcom/eblannft/core/GiftHook$4;-><init>(Lcom/eblannft/core/GiftHook;)V

    invoke-static {v5, v1}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 319
    invoke-virtual {v5}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    array-length v0, v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "xferHook=ok("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "args)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_70
    .catchall {:try_start_0 .. :try_end_70} :catchall_71

    return-object v0

    :catchall_71
    move-exception v0

    .line 320
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "xferHook FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private interceptBuy(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 23

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 1112
    iget-object v2, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v2, :cond_fd

    .line 1113
    array-length v3, v2

    const/4 v4, 0x2

    if-lt v3, v4, :cond_fd

    iget-object v3, v1, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-nez v3, :cond_12

    goto/16 :goto_fd

    :cond_12
    const-wide/16 v5, 0x0

    .line 1114
    iput-wide v5, v1, Lcom/eblannft/core/GiftHook;->resaleBuyGuardMs:J

    const/4 v14, 0x1

    .line 1115
    aget-object v3, v2, v14

    if-eqz v3, :cond_fd

    .line 1116
    invoke-static {v3}, Lcom/eblannft/core/GiftHook;->isUnique(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_23

    goto/16 :goto_fd

    .line 1117
    :cond_23
    iget-wide v7, v1, Lcom/eblannft/core/GiftHook;->buySeen:J

    const-wide/16 v9, 0x1

    add-long/2addr v7, v9

    iput-wide v7, v1, Lcom/eblannft/core/GiftHook;->buySeen:J

    .line 1118
    const-string v7, "gift_id"

    invoke-static {v3, v7}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v7

    .line 1119
    const-string v9, "num"

    invoke-static {v3, v9}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v9

    .line 1120
    const-string v11, "slug"

    invoke-static {v3, v11}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11}, Lcom/eblannft/core/GiftHook;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 1121
    const-string v12, "title"

    invoke-static {v3, v12}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Lcom/eblannft/core/GiftHook;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 1122
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_5a

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_59

    const-string v12, "NFT"

    goto :goto_5a

    :cond_59
    move-object v12, v11

    :cond_5a
    :goto_5a
    const/4 v13, 0x0

    .line 1123
    aget-object v15, v2, v13

    invoke-direct {v1, v15, v3}, Lcom/eblannft/core/GiftHook;->extractFormPrice(Ljava/lang/Object;Ljava/lang/Object;)J

    move-result-wide v15

    move-wide/from16 v17, v5

    const/4 v4, 0x0

    .line 1127
    :goto_64
    array-length v5, v2

    if-ge v4, v5, :cond_83

    .line 1129
    aget-object v5, v2, v4

    instance-of v6, v5, Ljava/lang/Long;

    if-eqz v6, :cond_7e

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v19, v5, v17

    if-eqz v19, :cond_7e

    iget-wide v13, v1, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v20, v5, v13

    if-eqz v20, :cond_7e

    goto :goto_85

    :cond_7e
    add-int/lit8 v4, v4, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x1

    goto :goto_64

    :cond_83
    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->currentBuyDialogId()J

    move-result-wide v5

    :goto_85
    cmp-long v4, v5, v17

    if-eqz v4, :cond_95

    .line 1132
    iget-wide v13, v1, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v4, v5, v13

    if-eqz v4, :cond_95

    iget-object v4, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    if-eqz v4, :cond_95

    const/4 v13, 0x1

    goto :goto_96

    :cond_95
    const/4 v13, 0x0

    .line 1139
    :goto_96
    invoke-static {v3}, Lcom/eblannft/core/GiftCodec;->serializeUniqueGift(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_d9

    .line 1140
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_a3

    goto :goto_d9

    :cond_a3
    const/4 v4, 0x0

    .line 1145
    invoke-virtual {v0, v4}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    const/4 v0, 0x2

    .line 1147
    :goto_a8
    array-length v14, v2

    if-ge v0, v14, :cond_be

    .line 1148
    aget-object v14, v2, v0

    invoke-direct {v1, v14}, Lcom/eblannft/core/GiftHook;->isCallback2(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_bb

    aget-object v0, v2, v0

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-direct {v1, v0, v2, v4}, Lcom/eblannft/core/GiftHook;->runCallback2(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_be

    :cond_bb
    add-int/lit8 v0, v0, 0x1

    goto :goto_a8

    .line 1151
    :cond_be
    :goto_be
    new-instance v14, Ljava/lang/Thread;

    new-instance v0, Lcom/eblannft/core/GiftHook$22;

    move-object v2, v3

    move-wide v3, v7

    move-object v7, v11

    move-object v8, v12

    move-wide v11, v5

    move-wide v5, v9

    move-wide v9, v15

    invoke-direct/range {v0 .. v13}, Lcom/eblannft/core/GiftHook$22;-><init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;JJZ)V

    const-string v2, "eblannft-buy"

    invoke-direct {v14, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 1157
    invoke-virtual {v14, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1158
    invoke-virtual {v14}, Ljava/lang/Thread;->start()V

    return-void

    :cond_d9
    :goto_d9
    move-object v7, v11

    .line 1141
    sget-object v0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buy serialize FAIL slug="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastBuyDiag:Ljava/lang/String;

    :cond_fd
    :goto_fd
    return-void
.end method

.method private interceptResell(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    .line 363
    iget-object v8, v7, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v8, :cond_9b

    .line 364
    array-length v1, v8

    const/4 v2, 0x2

    if-lt v1, v2, :cond_9b

    iget-object v1, v0, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-nez v1, :cond_12

    goto/16 :goto_9b

    .line 365
    :cond_12
    invoke-direct {v0}, Lcom/eblannft/core/GiftHook;->ensureOurIds()V

    .line 367
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 368
    aget-object v3, v8, v1

    invoke-direct {v0, v3, v2}, Lcom/eblannft/core/GiftHook;->addToken(Ljava/lang/Object;Ljava/util/List;)V

    .line 369
    aget-object v3, v8, v1

    invoke-direct {v0, v3, v2, v1}, Lcom/eblannft/core/GiftHook;->collectOrderedTokens(Ljava/lang/Object;Ljava/util/List;I)V

    .line 371
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v9, 0x0

    move-object v4, v9

    :cond_2b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/eblannft/core/GiftHook$Tok;

    invoke-direct {v0, v4}, Lcom/eblannft/core/GiftHook;->findInjByTok(Lcom/eblannft/core/GiftHook$Tok;)Lcom/eblannft/core/GiftHook$Inj;

    move-result-object v4

    if-eqz v4, :cond_2b

    :cond_3d
    const/4 v3, 0x1

    .line 375
    aget-object v3, v8, v3

    .line 376
    instance-of v5, v3, Ljava/lang/Number;

    const-wide/16 v10, 0x0

    if-eqz v5, :cond_50

    .line 377
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    :cond_4c
    move-wide v14, v10

    move-wide v10, v5

    move-wide v5, v14

    goto :goto_6e

    :cond_50
    if-eqz v3, :cond_6d

    .line 379
    const-string v5, "amount"

    invoke-static {v3, v5}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v5

    .line 380
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    const-string v12, "ton"

    invoke-virtual {v3, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4c

    goto :goto_6e

    :cond_6d
    move-wide v5, v10

    :goto_6e
    if-eqz v4, :cond_8c

    .line 383
    iget-object v3, v4, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    if-eqz v3, :cond_8c

    .line 384
    iget-wide v1, v0, Lcom/eblannft/core/GiftHook;->resellSeen:J

    const-wide/16 v12, 0x1

    add-long/2addr v1, v12

    iput-wide v1, v0, Lcom/eblannft/core/GiftHook;->resellSeen:J

    move-object v1, v4

    move-wide v4, v5

    move-wide v2, v10

    .line 385
    invoke-direct/range {v0 .. v5}, Lcom/eblannft/core/GiftHook;->applyResaleUpdate(Lcom/eblannft/core/GiftHook$Inj;JJ)Z

    move-result v1

    if-nez v1, :cond_85

    goto :goto_9b

    .line 386
    :cond_85
    invoke-virtual {v7, v9}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 387
    invoke-direct {v0, v8}, Lcom/eblannft/core/GiftHook;->runResellCallbacks([Ljava/lang/Object;)V

    return-void

    :cond_8c
    move-wide v3, v10

    .line 393
    aget-object v1, v8, v1

    invoke-direct/range {v0 .. v6}, Lcom/eblannft/core/GiftHook;->applyChannelResale(Ljava/lang/Object;Ljava/util/List;JJ)Z

    move-result v1

    if-eqz v1, :cond_9b

    .line 394
    invoke-virtual {v7, v9}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 395
    invoke-direct {v0, v8}, Lcom/eblannft/core/GiftHook;->runResellCallbacks([Ljava/lang/Object;)V

    :cond_9b
    :goto_9b
    return-void
.end method

.method private interceptSendGift(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 22

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 937
    iget-boolean v2, v1, Lcom/eblannft/core/GiftHook;->pickerVisualMode:Z

    if-nez v2, :cond_a

    goto/16 :goto_1b0

    .line 938
    :cond_a
    iget-object v2, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v2, :cond_1b0

    .line 939
    array-length v3, v2

    if-eqz v3, :cond_1b0

    iget-object v3, v1, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-eqz v3, :cond_1b0

    iget-object v3, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v3, :cond_1b

    goto/16 :goto_1b0

    .line 940
    :cond_1b
    iget-wide v3, v1, Lcom/eblannft/core/GiftHook;->sendSeen:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    iput-wide v3, v1, Lcom/eblannft/core/GiftHook;->sendSeen:J

    .line 945
    array-length v3, v2

    const/4 v4, 0x0

    move-object v9, v4

    const/4 v8, 0x0

    :goto_26
    if-ge v8, v3, :cond_5f

    aget-object v10, v2, v8

    if-nez v10, :cond_2d

    goto :goto_5c

    .line 947
    :cond_2d
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    if-nez v9, :cond_5c

    .line 948
    const-string v12, "stargift"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_5c

    const-string v12, "paymentform"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_5c

    const-string v12, "invoice"

    .line 949
    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_5c

    const-string v12, "inputsaved"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_5c

    move-object v9, v10

    :cond_5c
    :goto_5c
    add-int/lit8 v8, v8, 0x1

    goto :goto_26

    .line 951
    :cond_5f
    array-length v3, v2

    const/4 v8, 0x0

    :goto_61
    const-wide/16 v10, 0x0

    if-ge v8, v3, :cond_7f

    aget-object v12, v2, v8

    .line 953
    instance-of v13, v12, Ljava/lang/Long;

    if-eqz v13, :cond_7c

    check-cast v12, Ljava/lang/Long;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    cmp-long v14, v12, v10

    if-eqz v14, :cond_7c

    iget-wide v14, v1, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v16, v12, v14

    if-eqz v16, :cond_7c

    goto :goto_80

    :cond_7c
    add-int/lit8 v8, v8, 0x1

    goto :goto_61

    :cond_7f
    move-wide v12, v10

    :goto_80
    cmp-long v3, v12, v10

    if-nez v3, :cond_b6

    .line 955
    array-length v3, v2

    const/4 v8, 0x0

    :goto_86
    if-ge v8, v3, :cond_b6

    aget-object v14, v2, v8

    .line 956
    instance-of v15, v14, Ljava/lang/Number;

    if-eqz v15, :cond_af

    instance-of v15, v14, Ljava/lang/Boolean;

    if-nez v15, :cond_af

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    const-wide/32 v16, 0x186a0

    cmp-long v18, v14, v16

    if-gtz v18, :cond_a5

    const-wide/16 v16, -0x64

    cmp-long v18, v14, v16

    if-gez v18, :cond_af

    :cond_a5
    move-wide/from16 v16, v5

    iget-wide v5, v1, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v18, v14, v5

    if-eqz v18, :cond_b1

    move-wide v5, v14

    goto :goto_b9

    :cond_af
    move-wide/from16 v16, v5

    :cond_b1
    add-int/lit8 v8, v8, 0x1

    move-wide/from16 v5, v16

    goto :goto_86

    :cond_b6
    move-wide/from16 v16, v5

    move-wide v5, v12

    .line 958
    :goto_b9
    array-length v3, v2

    const/4 v8, 0x0

    :goto_bb
    if-ge v8, v3, :cond_d0

    aget-object v13, v2, v8

    instance-of v14, v13, Ljava/lang/Boolean;

    if-eqz v14, :cond_cd

    check-cast v13, Ljava/lang/Boolean;

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v13

    if-eqz v13, :cond_cd

    const/4 v3, 0x1

    goto :goto_d1

    :cond_cd
    add-int/lit8 v8, v8, 0x1

    goto :goto_bb

    :cond_d0
    const/4 v3, 0x0

    .line 962
    :goto_d1
    array-length v8, v2

    const/4 v13, 0x0

    :goto_d3
    const-string v14, ""

    if-ge v13, v8, :cond_102

    aget-object v15, v2, v13

    if-eqz v15, :cond_ff

    if-ne v15, v9, :cond_de

    goto :goto_ff

    .line 964
    :cond_de
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    const-string v12, "textwithentities"

    invoke-virtual {v7, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_ff

    .line 965
    const-string v7, "text"

    invoke-static {v15, v7}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_102

    .line 966
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_103

    :cond_ff
    :goto_ff
    add-int/lit8 v13, v13, 0x1

    goto :goto_d3

    :cond_102
    move-object v7, v14

    .line 971
    :goto_103
    invoke-static {v2}, Lcom/eblannft/core/GiftHook;->argTypeList([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    if-eqz v9, :cond_19f

    cmp-long v12, v5, v10

    if-nez v12, :cond_10f

    goto/16 :goto_19f

    :cond_10f
    if-gez v12, :cond_114

    const/16 v19, 0x1

    goto :goto_116

    :cond_114
    const/16 v19, 0x0

    .line 974
    :goto_116
    invoke-static {v9}, Lcom/eblannft/core/GiftHook;->isUnique(Ljava/lang/Object;)Z

    move-result v8

    .line 975
    const-string v12, "title"

    invoke-static {v9, v12}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v12}, Lcom/eblannft/core/GiftHook;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    .line 976
    invoke-static {v9}, Lcom/eblannft/core/GiftCodec;->serializeUniqueGift(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_17a

    .line 977
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_131

    goto :goto_17a

    .line 979
    :cond_131
    iget-wide v10, v1, Lcom/eblannft/core/GiftHook;->sendMatched:J

    add-long v10, v10, v16

    iput-wide v10, v1, Lcom/eblannft/core/GiftHook;->sendMatched:J

    .line 980
    invoke-virtual {v0, v4}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    if-eqz v3, :cond_13d

    goto :goto_141

    .line 984
    :cond_13d
    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->myDisplayName()Ljava/lang/String;

    move-result-object v14

    .line 996
    :goto_141
    new-instance v0, Lcom/eblannft/core/GiftHook$19;

    invoke-direct {v0, v1, v2, v9}, Lcom/eblannft/core/GiftHook$19;-><init>(Lcom/eblannft/core/GiftHook;[Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide/16 v2, 0x0

    invoke-direct {v1, v0, v2, v3}, Lcom/eblannft/core/GiftHook;->postUi(Ljava/lang/Runnable;J)V

    .line 1006
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->reveal:Lcom/eblannft/core/GiftReveal;

    if-eqz v0, :cond_15f

    if-nez v19, :cond_15f

    .line 1007
    new-instance v0, Lcom/eblannft/core/GiftHook$20;

    move-wide v3, v5

    move-object v5, v7

    move-object v2, v13

    invoke-direct/range {v0 .. v5}, Lcom/eblannft/core/GiftHook$20;-><init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;JLjava/lang/String;)V

    const-wide/16 v6, 0x154

    invoke-direct {v1, v0, v6, v7}, Lcom/eblannft/core/GiftHook;->postUi(Ljava/lang/Runnable;J)V

    goto :goto_162

    :cond_15f
    move-wide v3, v5

    move-object v5, v7

    move-object v2, v13

    .line 1014
    :goto_162
    new-instance v9, Ljava/lang/Thread;

    new-instance v0, Lcom/eblannft/core/GiftHook$21;

    move-object v7, v5

    move-wide v5, v3

    move-object v3, v12

    move-object v4, v14

    invoke-direct/range {v0 .. v8}, Lcom/eblannft/core/GiftHook$21;-><init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Z)V

    const-string v2, "eblannft-send-gift"

    invoke-direct {v9, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 1020
    invoke-virtual {v9, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1021
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    return-void

    :cond_17a
    :goto_17a
    move-wide v3, v5

    .line 977
    sget-object v0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "send SER-FAIL to="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    return-void

    .line 972
    :cond_19f
    :goto_19f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "send NOMATCH args="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    :cond_1b0
    :goto_1b0
    return-void
.end method

.method private interceptSendSheet(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 24

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 872
    iget-boolean v2, v1, Lcom/eblannft/core/GiftHook;->pickerVisualMode:Z

    if-nez v2, :cond_a

    goto/16 :goto_165

    .line 873
    :cond_a
    iget-object v2, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    if-eqz v2, :cond_165

    .line 874
    iget-object v3, v1, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-eqz v3, :cond_165

    iget-object v3, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v3, :cond_18

    goto/16 :goto_165

    .line 875
    :cond_18
    const-string v3, "starGift"

    invoke-static {v2, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_25

    .line 876
    const-string v0, "sheet: no starGift"

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    return-void

    .line 877
    :cond_25
    const-string v4, "dialogId"

    invoke-static {v2, v4}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v4, v5, v7

    if-eqz v4, :cond_153

    .line 878
    iget-wide v9, v1, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v11, v5, v9

    if-nez v11, :cond_39

    goto/16 :goto_153

    .line 879
    :cond_39
    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v10, "anonymous"

    invoke-static {v2, v10}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 880
    iget-wide v10, v1, Lcom/eblannft/core/GiftHook;->sendSeen:J

    const-wide/16 v12, 0x1

    add-long/2addr v10, v12

    iput-wide v10, v1, Lcom/eblannft/core/GiftHook;->sendSeen:J

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v14, 0x0

    .line 885
    :try_start_4f
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15
    :try_end_53
    .catchall {:try_start_4f .. :try_end_53} :catchall_67

    move-wide/from16 v16, v12

    :try_start_55
    const-string v12, "getMessage"

    new-array v13, v14, [Ljava/lang/Class;

    invoke-virtual {v15, v12, v13}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v13, v14, [Ljava/lang/Object;

    invoke-virtual {v12, v2, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12
    :try_end_66
    .catchall {:try_start_55 .. :try_end_66} :catchall_69

    goto :goto_6b

    :catchall_67
    move-wide/from16 v16, v12

    :catchall_69
    nop

    move-object v12, v10

    :goto_6b
    if-nez v12, :cond_7b

    .line 887
    const-string v13, "action"

    invoke-static {v2, v13}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_7b

    const-string v12, "message"

    invoke-static {v13, v12}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    .line 888
    :cond_7b
    const-string v13, ""

    if-eqz v12, :cond_8c

    const-string v15, "text"

    invoke-static {v12, v15}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    if-eqz v12, :cond_8c

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_8d

    :cond_8c
    move-object v12, v13

    .line 890
    :goto_8d
    invoke-static {v3}, Lcom/eblannft/core/GiftHook;->isUnique(Ljava/lang/Object;)Z

    move-result v15

    .line 891
    invoke-static {v3}, Lcom/eblannft/core/GiftCodec;->serializeUniqueGift(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    if-eqz v18, :cond_139

    .line 892
    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->isEmpty()Z

    move-result v19

    if-eqz v19, :cond_9f

    goto/16 :goto_139

    :cond_9f
    move/from16 v20, v15

    .line 893
    iget-wide v14, v1, Lcom/eblannft/core/GiftHook;->sendMatched:J

    add-long v14, v14, v16

    iput-wide v14, v1, Lcom/eblannft/core/GiftHook;->sendMatched:J

    .line 894
    invoke-virtual {v0, v10}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    if-gez v4, :cond_ae

    const/4 v14, 0x1

    goto :goto_af

    :cond_ae
    const/4 v14, 0x0

    .line 899
    :goto_af
    new-instance v0, Lcom/eblannft/core/GiftHook$16;

    invoke-direct {v0, v1, v2}, Lcom/eblannft/core/GiftHook$16;-><init>(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;)V

    invoke-direct {v1, v0, v7, v8}, Lcom/eblannft/core/GiftHook;->postUi(Ljava/lang/Runnable;J)V

    if-eqz v9, :cond_bb

    move-object v7, v13

    goto :goto_c0

    .line 907
    :cond_bb
    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->myDisplayName()Ljava/lang/String;

    move-result-object v0

    move-object v7, v0

    .line 909
    :goto_c0
    const-string v0, "title"

    invoke-static {v3, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/eblannft/core/GiftHook;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 912
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->reveal:Lcom/eblannft/core/GiftReveal;

    if-eqz v0, :cond_df

    if-nez v14, :cond_df

    .line 913
    new-instance v0, Lcom/eblannft/core/GiftHook$17;

    move-wide v3, v5

    move-object v5, v12

    move-object/from16 v2, v18

    invoke-direct/range {v0 .. v5}, Lcom/eblannft/core/GiftHook$17;-><init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;JLjava/lang/String;)V

    const-wide/16 v9, 0x168

    invoke-direct {v1, v0, v9, v10}, Lcom/eblannft/core/GiftHook;->postUi(Ljava/lang/Runnable;J)V

    goto :goto_e3

    :cond_df
    move-wide v3, v5

    move-object v5, v12

    move-object/from16 v2, v18

    .line 920
    :goto_e3
    new-instance v9, Ljava/lang/Thread;

    new-instance v0, Lcom/eblannft/core/GiftHook$18;

    move-object/from16 v21, v7

    move-object v7, v5

    move-wide v5, v3

    move-object/from16 v4, v21

    move-object v3, v8

    move/from16 v8, v20

    invoke-direct/range {v0 .. v8}, Lcom/eblannft/core/GiftHook$18;-><init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Z)V

    move-wide v3, v5

    move-object v5, v7

    const-string v2, "eblannft-send-gift"

    invoke-direct {v9, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 926
    invoke-virtual {v9, v11}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 927
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    if-eqz v14, :cond_104

    .line 928
    const-string v13, "(channel)"

    :cond_104
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10d

    const-string v0, "-"

    goto :goto_10f

    :cond_10d
    const-string v0, "y"

    :goto_10f
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "sheet SEND to="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " unique="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " comment="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    return-void

    .line 892
    :cond_139
    :goto_139
    sget-object v0, Lcom/eblannft/core/GiftCodec;->lastError:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sheet SER-FAIL ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    return-void

    :cond_153
    :goto_153
    move-wide v3, v5

    .line 878
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "sheet: bad dialogId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    :cond_165
    :goto_165
    return-void
.end method

.method private interceptTransfer(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 20

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 1410
    iget-object v2, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v2, :cond_e5

    .line 1411
    array-length v3, v2

    const/4 v8, 0x1

    if-lt v3, v8, :cond_e5

    const/4 v3, 0x0

    aget-object v3, v2, v3

    instance-of v4, v3, Ljava/lang/Number;

    if-nez v4, :cond_15

    goto/16 :goto_e5

    .line 1412
    :cond_15
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    const-wide/16 v3, 0x0

    cmp-long v5, v6, v3

    if-eqz v5, :cond_e5

    .line 1413
    iget-object v9, v1, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    if-nez v9, :cond_27

    goto/16 :goto_e5

    .line 1414
    :cond_27
    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->ensureOurIds()V

    .line 1415
    iget-object v9, v0, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    invoke-direct {v1, v9}, Lcom/eblannft/core/GiftHook;->sheetGift(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_34

    goto/16 :goto_e5

    .line 1417
    :cond_34
    const-string v10, "id"

    invoke-static {v9, v10}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v10

    .line 1418
    const-string v12, "slug"

    invoke-static {v9, v12}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lcom/eblannft/core/GiftHook;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    cmp-long v12, v10, v3

    if-lez v12, :cond_54

    .line 1419
    iget-object v3, v1, Lcom/eblannft/core/GiftHook;->ourUniqueIds:Ljava/util/Set;

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_62

    :cond_54
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e5

    iget-object v3, v1, Lcom/eblannft/core/GiftHook;->ourSlugs:Ljava/util/Set;

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e5

    .line 1421
    :cond_62
    invoke-direct {v1, v10, v11, v9}, Lcom/eblannft/core/GiftHook;->findInjByGift(JLjava/lang/String;)Lcom/eblannft/core/GiftHook$Inj;

    move-result-object v3

    if-eqz v3, :cond_d3

    .line 1422
    iget-object v4, v3, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    if-nez v4, :cond_6e

    goto/16 :goto_d3

    .line 1423
    :cond_6e
    iget-object v3, v3, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    .line 1424
    iget-wide v12, v1, Lcom/eblannft/core/GiftHook;->transferSeen:J

    const-wide/16 v14, 0x1

    add-long/2addr v12, v14

    iput-wide v12, v1, Lcom/eblannft/core/GiftHook;->transferSeen:J

    const/4 v4, 0x0

    .line 1425
    invoke-virtual {v0, v4}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 1426
    array-length v0, v2

    const/4 v4, 0x2

    if-lt v0, v4, :cond_84

    aget-object v0, v2, v8

    invoke-direct {v1, v0}, Lcom/eblannft/core/GiftHook;->invokeCallbackSuccess(Ljava/lang/Object;)V

    :cond_84
    move-object v2, v9

    .line 1431
    iget-object v9, v1, Lcom/eblannft/core/GiftHook;->reveal:Lcom/eblannft/core/GiftReveal;

    if-eqz v9, :cond_b9

    if-lez v5, :cond_b9

    .line 1432
    :try_start_8b
    const-string v0, "b64"

    const-string v4, ""

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v13, ""
    :try_end_95
    .catchall {:try_start_8b .. :try_end_95} :catchall_a1

    const/4 v14, 0x1

    const/4 v15, 0x1

    move-wide v4, v10

    move-object v10, v0

    move-wide v11, v6

    :try_start_9a
    invoke-virtual/range {v9 .. v15}, Lcom/eblannft/core/GiftReveal;->show(Ljava/lang/String;JLjava/lang/String;ZZ)V
    :try_end_9d
    .catchall {:try_start_9a .. :try_end_9d} :catchall_9e

    goto :goto_ba

    :catchall_9e
    move-exception v0

    move-wide v6, v11

    goto :goto_a3

    :catchall_a1
    move-exception v0

    move-wide v4, v10

    .line 1433
    :goto_a3
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "sxferReveal: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    goto :goto_ba

    :cond_b9
    move-wide v4, v10

    .line 1437
    :goto_ba
    new-instance v9, Ljava/lang/Thread;

    new-instance v0, Lcom/eblannft/core/GiftHook$24;

    move-wide/from16 v16, v4

    move-object v5, v2

    move-object v2, v3

    move-wide/from16 v3, v16

    invoke-direct/range {v0 .. v7}, Lcom/eblannft/core/GiftHook$24;-><init>(Lcom/eblannft/core/GiftHook;Lorg/json/JSONObject;JLjava/lang/String;J)V

    const-string v2, "eblannft-xfer-do"

    invoke-direct {v9, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1443
    invoke-virtual {v9, v8}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1444
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    return-void

    :cond_d3
    :goto_d3
    move-wide v3, v10

    .line 1422
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "doXfer no-entry gid="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastTransferDiag:Ljava/lang/String;

    :cond_e5
    :goto_e5
    return-void
.end method

.method private invalidateSelfGifts()V
    .registers 3

    .line 1889
    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->myId:J

    invoke-direct {p0, v0, v1}, Lcom/eblannft/core/GiftHook;->reloadProfileGifts(J)V

    return-void
.end method

.method private invokeCallbackSuccess(Ljava/lang/Object;)V
    .registers 9

    if-nez p1, :cond_3

    goto :goto_35

    .line 1451
    :cond_3
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v1, :cond_35

    aget-object v4, v0, v3

    .line 1452
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "run"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_32

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    array-length v5, v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_32

    .line 1453
    invoke-virtual {v4, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v0, v6, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v1, v0, v2

    invoke-virtual {v4, p1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_36

    return-void

    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_35
    :goto_35
    return-void

    :catchall_36
    move-exception p1

    .line 1456
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "xfercb: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method

.method private invokeHidePeerSettingsBar(Ljava/lang/Object;JLjava/lang/Object;)V
    .registers 14

    .line 1381
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v1, :cond_4d

    aget-object v4, v0, v3

    .line 1382
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "hidePeerSettingsBar"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4a

    invoke-static {v4}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v5

    const/4 v6, 0x3

    if-eq v5, v6, :cond_23

    goto :goto_4a

    .line 1383
    :cond_23
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    .line 1384
    aget-object v7, v5, v2

    sget-object v8, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v7, v8, :cond_34

    aget-object v5, v5, v2

    const-class v7, Ljava/lang/Long;

    if-eq v5, v7, :cond_34

    goto :goto_4a

    :cond_34
    const/4 v0, 0x1

    .line 1385
    invoke-virtual {v4, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1386
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    new-array p3, v6, [Ljava/lang/Object;

    aput-object p2, p3, v2

    aput-object p4, p3, v0

    const/4 p2, 0x2

    const/4 p4, 0x0

    aput-object p4, p3, p2

    invoke-virtual {v4, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_49
    .catchall {:try_start_0 .. :try_end_49} :catchall_4d

    return-void

    :cond_4a
    :goto_4a
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :catchall_4d
    :cond_4d
    return-void
.end method

.method private static invokeNumeric(Ljava/lang/reflect/Method;Ljava/lang/Object;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1937
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 1938
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq v0, v2, :cond_16

    const-class v2, Ljava/lang/Long;

    if-ne v0, v2, :cond_10

    goto :goto_16

    :cond_10
    long-to-int p3, p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    goto :goto_1a

    :cond_16
    :goto_16
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    :goto_1a
    const/4 p3, 0x1

    .line 1939
    invoke-virtual {p0, p3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 1940
    new-array p3, p3, [Ljava/lang/Object;

    aput-object p2, p3, v1

    invoke-virtual {p0, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private invokeOriginal(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 2363
    :cond_4
    :try_start_4
    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_9

    return-object p1

    :catchall_9
    move-exception p1

    .line 2365
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "coDelegate: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method private isCallback1(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 1091
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_29

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "run"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26

    invoke-static {v3}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_26

    return v4

    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_29
    return v0
.end method

.method private isCallback2(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 1299
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_2a

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "run"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_27

    invoke-static {v3}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_27

    const/4 p1, 0x1

    return p1

    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_2a
    return v0
.end method

.method private isFirstPage(Ljava/lang/Object;)Z
    .registers 9

    .line 2223
    const-string v0, "offset"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x1

    if-nez p1, :cond_a

    return v0

    .line 2225
    :cond_a
    instance-of v1, p1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    if-eqz v1, :cond_19

    check-cast p1, Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-nez p1, :cond_18

    return v0

    :cond_18
    return v2

    .line 2226
    :cond_19
    instance-of v1, p1, Ljava/lang/Number;

    if-eqz v1, :cond_2b

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    if-nez p1, :cond_2a

    return v0

    :cond_2a
    return v2

    :cond_2b
    return v0
.end method

.method private isForeignCacheReady(JLorg/json/JSONObject;)Z
    .registers 10

    .line 2155
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    monitor-enter v0

    .line 2156
    :try_start_3
    iget-object v1, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/eblannft/core/GiftHook$ForeignCache;

    const/4 p2, 0x0

    if-nez p1, :cond_14

    .line 2157
    monitor-exit v0

    return p2

    .line 2158
    :cond_14
    const-string v1, "updated_at"

    const-wide/16 v2, 0x0

    invoke-virtual {p3, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 2159
    invoke-static {p3}, Lcom/eblannft/core/SyncClient;->remoteGiftCount(Lorg/json/JSONObject;)I

    move-result p3

    .line 2160
    iget-wide v3, p1, Lcom/eblannft/core/GiftHook$ForeignCache;->recordVersion:J

    cmp-long v5, v3, v1

    if-nez v5, :cond_33

    iget v1, p1, Lcom/eblannft/core/GiftHook$ForeignCache;->giftCount:I

    if-ne v1, p3, :cond_33

    iget-object p1, p1, Lcom/eblannft/core/GiftHook$ForeignCache;->wrappers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_33

    const/4 p2, 0x1

    :cond_33
    monitor-exit v0

    return p2

    :catchall_35
    move-exception p1

    .line 2161
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_35

    throw p1
.end method

.method private static isHidden(Ljava/lang/Object;)Z
    .registers 6

    .line 2876
    sget-object v0, Lcom/eblannft/core/GiftHook;->HIDE_FIELDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_1b

    aget-object v4, v0, v3

    invoke-static {p0, v4}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/eblannft/core/GiftHook;->boolOf(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v4, :cond_18

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_18
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_1b
    return v2
.end method

.method private static isPinned(Ljava/lang/Object;)Z
    .registers 6

    .line 2872
    sget-object v0, Lcom/eblannft/core/GiftHook;->PIN_FIELDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_1b

    aget-object v4, v0, v3

    invoke-static {p0, v4}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/eblannft/core/GiftHook;->boolOf(Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v4, :cond_18

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    :cond_18
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_1b
    return v2
.end method

.method private isSavedAction(Ljava/lang/String;)Z
    .registers 8

    .line 1682
    const-string v0, "get"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 1683
    :cond_a
    const-string v0, "gift"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    return v1

    .line 1684
    :cond_13
    const-string v0, "saved"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1d

    return v2

    .line 1685
    :cond_1d
    const-string v0, "savestar"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_26

    return v2

    .line 1686
    :cond_26
    sget-object v0, Lcom/eblannft/core/GiftHook;->ACTION_TOKENS:[Ljava/lang/String;

    array-length v3, v0

    const/4 v4, 0x0

    :goto_2a
    if-ge v4, v3, :cond_38

    aget-object v5, v0, v4

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_35

    return v2

    :cond_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_2a

    :cond_38
    return v1
.end method

.method private isSelf(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 2433
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "self"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1a

    return v2

    .line 2434
    :cond_1a
    const-string v1, "user_id"

    invoke-static {p1, v1}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    if-lez p1, :cond_2d

    .line 2435
    iget-wide v5, p0, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long p1, v3, v5

    if-nez p1, :cond_2d

    return v2

    :cond_2d
    return v0
.end method

.method private static isUnique(Ljava/lang/Object;)Z
    .registers 2

    if-eqz p0, :cond_18

    .line 2670
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, "unique"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private static jput(Lorg/json/JSONObject;Ljava/lang/String;J)V
    .registers 4

    .line 2351
    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    :catchall_3
    return-void
.end method

.method private static jput(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 2352
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_3

    :catchall_3
    return-void
.end method

.method private makeFakeResponseWrapper(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 2404
    :try_start_0
    new-instance v0, Lcom/eblannft/core/GiftHook$29;

    invoke-direct {v0, p0, p2, p1}, Lcom/eblannft/core/GiftHook$29;-><init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;Ljava/lang/Object;)V

    .line 2417
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Class;

    iget-object v1, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, p2, v2

    invoke-static {p1, p2, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    return-object p1

    :catchall_18
    move-exception p1

    .line 2419
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "fakeproxy2: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    const/4 p1, 0x0

    return-object p1
.end method

.method private makeFakeSuccessWrapper(Ljava/lang/Object;Z)Ljava/lang/Object;
    .registers 6

    .line 2378
    :try_start_0
    new-instance v0, Lcom/eblannft/core/GiftHook$28;

    invoke-direct {v0, p0, p2, p1}, Lcom/eblannft/core/GiftHook$28;-><init>(Lcom/eblannft/core/GiftHook;ZLjava/lang/Object;)V

    .line 2390
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Class;

    iget-object v1, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, p2, v2

    invoke-static {p1, p2, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    return-object p1

    :catchall_18
    move-exception p1

    .line 2392
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "fakeproxy: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    const/4 p1, 0x0

    return-object p1
.end method

.method private makeForeignWrapper(Ljava/lang/Object;JZ)Ljava/lang/Object;
    .registers 11

    .line 2462
    :try_start_0
    new-instance v0, Lcom/eblannft/core/GiftHook$31;
    :try_end_2
    .catchall {:try_start_0 .. :try_end_2} :catchall_1e

    move-object v1, p0

    move-object v5, p1

    move-wide v2, p2

    move v4, p4

    :try_start_6
    invoke-direct/range {v0 .. v5}, Lcom/eblannft/core/GiftHook$31;-><init>(Lcom/eblannft/core/GiftHook;JZLjava/lang/Object;)V

    .line 2474
    iget-object p1, v1, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Class;

    iget-object p3, v1, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    const/4 p4, 0x0

    aput-object p3, p2, p4

    invoke-static {p1, p2, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_1c

    return-object p1

    :catchall_1c
    move-exception v0

    goto :goto_20

    :catchall_1e
    move-exception v0

    move-object v1, p0

    :goto_20
    move-object p1, v0

    .line 2476
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "fproxy: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    const/4 p1, 0x0

    return-object p1
.end method

.method private makeWrapper(Ljava/lang/Object;Z)Ljava/lang/Object;
    .registers 6

    .line 2440
    :try_start_0
    new-instance v0, Lcom/eblannft/core/GiftHook$30;

    invoke-direct {v0, p0, p2, p1}, Lcom/eblannft/core/GiftHook$30;-><init>(Lcom/eblannft/core/GiftHook;ZLjava/lang/Object;)V

    .line 2452
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Class;

    iget-object v1, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, p2, v2

    invoke-static {p1, p2, v0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    return-object p1

    :catchall_18
    move-exception p1

    .line 2454
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "proxy: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    const/4 p1, 0x0

    return-object p1
.end method

.method private maybeArmResaleBuyGuard(Ljava/lang/Object;)V
    .registers 4

    .line 599
    :try_start_0
    const-string v0, "invoice"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_9

    goto :goto_2a

    .line 601
    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    .line 602
    const-string v0, "StarGiftResale"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2b

    const-string v0, "StarGift"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2a

    const-string v0, "Resale"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2a

    goto :goto_2b

    :cond_2a
    :goto_2a
    return-void

    .line 603
    :cond_2b
    :goto_2b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/eblannft/core/GiftHook;->resaleBuyGuardMs:J

    .line 604
    const-string p1, "guard armed (resale form)"

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastBuyDiag:Ljava/lang/String;
    :try_end_35
    .catchall {:try_start_0 .. :try_end_35} :catchall_36

    return-void

    :catchall_36
    move-exception p1

    .line 606
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "armguard: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method

.method private maybeHideSpamBar(J)V
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_71

    .line 1368
    :try_start_6
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->giftFromUids:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_71

    .line 1369
    :cond_13
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->spamBarHidden:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    goto :goto_71

    .line 1370
    :cond_20
    const-string v0, "org.telegram.messenger.UserConfig"

    const-string v1, "selectedAccount"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 1371
    const-string v1, "org.telegram.messenger.MessagesController"

    const-string v3, "getInstance"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v0, v6, v2

    invoke-static {v1, v3, v5, v6}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_43

    goto :goto_71

    .line 1373
    :cond_43
    const-string v1, "getUser"

    new-array v3, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/Long;

    aput-object v5, v3, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v5, v4, v2

    invoke-static {v0, v1, v3, v4}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1374
    invoke-direct {p0, v0, p1, p2, v1}, Lcom/eblannft/core/GiftHook;->invokeHidePeerSettingsBar(Ljava/lang/Object;JLjava/lang/Object;)V
    :try_end_5a
    .catchall {:try_start_6 .. :try_end_5a} :catchall_5b

    return-void

    :catchall_5b
    move-exception p1

    .line 1375
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "spamBar: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :cond_71
    :goto_71
    return-void
.end method

.method private maybeSkipInvalidate(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .registers 11

    .line 1572
    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->invalSeen:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/GiftHook;->invalSeen:J

    .line 1573
    invoke-virtual {p0}, Lcom/eblannft/core/GiftHook;->hasGifts()Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-boolean v0, p0, Lcom/eblannft/core/GiftHook;->haveInjectedSelf:Z

    if-nez v0, :cond_12

    goto :goto_4a

    .line 1574
    :cond_12
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_4a

    .line 1575
    array-length v1, v0

    const/4 v4, 0x1

    if-lt v1, v4, :cond_4a

    const/4 v1, 0x0

    aget-object v0, v0, v1

    instance-of v1, v0, Ljava/lang/Number;

    if-nez v1, :cond_22

    goto :goto_4a

    .line 1576
    :cond_22
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 1577
    iget-wide v4, p0, Lcom/eblannft/core/GiftHook;->myId:J

    cmp-long v6, v0, v4

    if-eqz v6, :cond_2f

    goto :goto_4a

    .line 1578
    :cond_2f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1579
    iget-wide v4, p0, Lcom/eblannft/core/GiftHook;->lastInvalAllowedMs:J

    sub-long v4, v0, v4

    const-wide/32 v6, 0x1d4c0

    cmp-long v8, v4, v6

    if-lez v8, :cond_41

    iput-wide v0, p0, Lcom/eblannft/core/GiftHook;->lastInvalAllowedMs:J

    return-void

    :cond_41
    const/4 v0, 0x0

    .line 1580
    invoke-virtual {p1, v0}, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->setResult(Ljava/lang/Object;)V

    .line 1581
    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->invalSkipped:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/eblannft/core/GiftHook;->invalSkipped:J

    :cond_4a
    :goto_4a
    return-void
.end method

.method private myDisplayName()Ljava/lang/String;
    .registers 9

    .line 1556
    const-string v0, ""

    :try_start_2
    const-string v1, "org.telegram.messenger.UserConfig"

    const-string v2, "selectedAccount"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/eblannft/core/Refl;->staticInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 1557
    const-string v2, "org.telegram.messenger.MessagesController"

    const-string v4, "getInstance"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v7, v5, [Ljava/lang/Object;

    aput-object v1, v7, v3

    invoke-static {v2, v4, v6, v7}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1558
    const-string v2, "getUser"

    new-array v4, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Long;

    aput-object v6, v4, v3

    iget-wide v6, p0, Lcom/eblannft/core/GiftHook;->myId:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v6, v5, v3

    invoke-static {v1, v2, v4, v5}, Lcom/eblannft/core/Refl;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3b

    return-object v0

    .line 1560
    :cond_3b
    const-string v2, "first_name"

    invoke-static {v1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/eblannft/core/GiftHook;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "last_name"

    invoke-static {v1, v3}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/eblannft/core/GiftHook;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1561
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7b

    const-string v2, "username"

    invoke-static {v1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/eblannft/core/GiftHook;->strOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_7a
    .catchall {:try_start_2 .. :try_end_7a} :catchall_7c

    return-object v0

    :cond_7b
    return-object v2

    :catchall_7c
    return-object v0
.end method

.method private myUsername()Ljava/lang/String;
    .registers 4

    .line 1546
    const-string v0, ""

    :try_start_2
    iget-wide v1, p0, Lcom/eblannft/core/GiftHook;->myId:J

    invoke-direct {p0, v1, v2}, Lcom/eblannft/core/GiftHook;->cachedUser(J)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_b

    return-object v0

    .line 1548
    :cond_b
    const-string v2, "username"

    invoke-static {v1, v2}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_14

    return-object v0

    .line 1549
    :cond_14
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_18
    .catchall {:try_start_2 .. :try_end_18} :catchall_18

    :catchall_18
    return-object v0
.end method

.method private newBoolTrue()Ljava/lang/Object;
    .registers 3

    const/4 v0, 0x0

    .line 2426
    :try_start_1
    const-string v1, "org.telegram.tgnet.TLRPC$TL_boolTrue"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_a

    return-object v0

    .line 2427
    :cond_a
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_e

    :catchall_e
    return-object v0
.end method

.method private onSend(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;I)V
    .registers 8

    .line 1590
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz p1, :cond_a9

    .line 1591
    array-length v0, p1

    if-ge p2, v0, :cond_a9

    const/4 v0, 0x0

    aget-object v0, p1, v0

    if-nez v0, :cond_e

    goto/16 :goto_a9

    .line 1592
    :cond_e
    iget-wide v1, p0, Lcom/eblannft/core/GiftHook;->sendReqSeen:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->sendReqSeen:J

    .line 1594
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 1599
    const-string v2, "Gift"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_4e

    const-string v2, "Star"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_4e

    const-string v2, "EmojiStatus"

    .line 1600
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_4e

    const-string v2, "Transfer"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_4e

    const-string v2, "Withdraw"

    .line 1601
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_4e

    const-string v2, "PaymentForm"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_4e

    goto :goto_a9

    .line 1602
    :cond_4e
    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 1607
    const-string v2, "getpaymentform"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5e

    .line 1608
    invoke-direct {p0, v0}, Lcom/eblannft/core/GiftHook;->maybeArmResaleBuyGuard(Ljava/lang/Object;)V

    return-void

    .line 1611
    :cond_5e
    const-string v2, "gift"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7a

    const-string v3, "get"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7a

    const-string v3, "saved"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_7a

    .line 1612
    invoke-direct {p0, p1, p2, v0}, Lcom/eblannft/core/GiftHook;->handleSavedGifts([Ljava/lang/Object;ILjava/lang/Object;)V

    return-void

    .line 1615
    :cond_7a
    const-string v3, "emojistatus"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8e

    const-string v3, "update"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8e

    .line 1616
    invoke-direct {p0, p1, p2, v0}, Lcom/eblannft/core/GiftHook;->handleWear([Ljava/lang/Object;ILjava/lang/Object;)V

    return-void

    .line 1619
    :cond_8e
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a0

    const-string v2, "price"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a0

    .line 1620
    invoke-direct {p0, p1, p2, v0}, Lcom/eblannft/core/GiftHook;->handlePriceAction([Ljava/lang/Object;ILjava/lang/Object;)V

    return-void

    .line 1623
    :cond_a0
    invoke-direct {p0, v1}, Lcom/eblannft/core/GiftHook;->isSavedAction(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a9

    .line 1624
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/eblannft/core/GiftHook;->handleSavedAction([Ljava/lang/Object;ILjava/lang/Object;Ljava/lang/String;)V

    :cond_a9
    :goto_a9
    return-void
.end method

.method private static orderHint(Ljava/lang/Object;)J
    .registers 9

    .line 2880
    sget-object v0, Lcom/eblannft/core/GiftHook;->ORDER_FIELDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    const-wide/16 v3, 0x0

    if-ge v2, v1, :cond_16

    aget-object v5, v0, v2

    invoke-static {p0, v5}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-eqz v7, :cond_13

    return-wide v5

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_16
    return-wide v3
.end method

.method private peerSignedId(Ljava/lang/Object;)J
    .registers 7

    const-wide/16 v0, 0x0

    if-nez p1, :cond_5

    return-wide v0

    .line 2196
    :cond_5
    const-string v2, "user_id"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-lez v4, :cond_10

    return-wide v2

    .line 2198
    :cond_10
    const-string v2, "channel_id"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-lez v4, :cond_1c

    neg-long v0, v2

    return-wide v0

    .line 2200
    :cond_1c
    const-string v2, "chat_id"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-lez v4, :cond_28

    neg-long v0, v2

    return-wide v0

    .line 2202
    :cond_28
    const-string v0, "id"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method private peerUid(Ljava/lang/Object;)J
    .registers 7

    const-wide/16 v0, 0x0

    if-nez p1, :cond_5

    return-wide v0

    .line 2233
    :cond_5
    const-string v2, "user_id"

    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-lez v4, :cond_10

    return-wide v2

    .line 2235
    :cond_10
    const-string v0, "id"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method private postUi(Ljava/lang/Runnable;J)V
    .registers 11

    .line 1027
    const-string v0, "org.telegram.messenger.AndroidUtilities"

    :try_start_2
    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_3d

    if-eqz v1, :cond_39

    const-wide/16 v1, 0x0

    .line 1028
    const-string v3, "runOnUIThread"

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmp-long v6, p2, v1

    if-lez v6, :cond_2b

    const/4 v1, 0x2

    :try_start_13
    new-array v2, v1, [Ljava/lang/Class;

    const-class v6, Ljava/lang/Runnable;

    aput-object v6, v2, v4

    sget-object v6, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v6, v2, v5

    .line 1029
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    new-array p3, v1, [Ljava/lang/Object;

    aput-object p1, p3, v4

    aput-object p2, p3, v5

    .line 1028
    invoke-static {v0, v3, v2, p3}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 1030
    :cond_2b
    new-array p2, v5, [Ljava/lang/Class;

    const-class p3, Ljava/lang/Runnable;

    aput-object p3, p2, v4

    new-array p3, v5, [Ljava/lang/Object;

    aput-object p1, p3, v4

    invoke-static {v0, v3, p2, p3}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 1032
    :cond_39
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_3c
    .catchall {:try_start_13 .. :try_end_3c} :catchall_3d

    return-void

    .line 1033
    :catchall_3d
    :try_start_3d
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_40

    :catchall_40
    return-void
.end method

.method private randomLibId()J
    .registers 7

    .line 1292
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/eblannft/core/GiftHook;->buySeen:J

    const-wide v4, 0x9e3779b1L

    mul-long v2, v2, v4

    xor-long/2addr v0, v2

    iget-wide v2, p0, Lcom/eblannft/core/GiftHook;->myId:J

    xor-long/2addr v0, v2

    .line 1293
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0x35a4e900

    rem-long/2addr v0, v2

    const-wide/32 v2, 0x5f5e100

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private rebuildPicker(Ljava/lang/Object;)V
    .registers 8

    .line 799
    const-string v0, "org.telegram.messenger.AndroidUtilities"

    if-nez p1, :cond_5

    return-void

    .line 800
    :cond_5
    new-instance v1, Lcom/eblannft/core/GiftHook$13;

    invoke-direct {v1, p0, p1}, Lcom/eblannft/core/GiftHook$13;-><init>(Lcom/eblannft/core/GiftHook;Ljava/lang/Object;)V

    .line 807
    :try_start_a
    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_22

    const-string p1, "runOnUIThread"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Runnable;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v5

    invoke-static {v0, p1, v3, v2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 808
    :cond_22
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_25
    .catchall {:try_start_a .. :try_end_25} :catchall_26

    return-void

    :catchall_26
    move-exception p1

    .line 809
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rebuildDispatch: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method

.method private reloadProfileGifts(J)V
    .registers 8

    .line 1894
    const-string v0, "org.telegram.messenger.AndroidUtilities"

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/eblannft/core/GiftHook;->lastInvalAllowedMs:J

    .line 1895
    new-instance v1, Lcom/eblannft/core/GiftHook$26;

    invoke-direct {v1, p0, p1, p2}, Lcom/eblannft/core/GiftHook$26;-><init>(Lcom/eblannft/core/GiftHook;J)V

    .line 1920
    :try_start_b
    invoke-static {v0}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    if-eqz p1, :cond_23

    .line 1921
    const-string p1, "runOnUIThread"

    const/4 p2, 0x1

    new-array v2, p2, [Ljava/lang/Class;

    const-class v3, Ljava/lang/Runnable;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array p2, p2, [Ljava/lang/Object;

    aput-object v1, p2, v4

    invoke-static {v0, p1, v2, p2}, Lcom/eblannft/core/Refl;->callStatic(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 1922
    :cond_23
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_26
    .catchall {:try_start_b .. :try_end_26} :catchall_27

    return-void

    :catchall_27
    move-exception p1

    .line 1923
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "invalidateSetup: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method

.method private removeExistingUniqueByIds(Ljava/util/List;Ljava/util/List;)I
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Inj;",
            ">;)I"
        }
    .end annotation

    .line 2822
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 2823
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_9
    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_2b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/eblannft/core/GiftHook$Inj;

    iget-boolean v4, v1, Lcom/eblannft/core/GiftHook$Inj;->unique:Z

    if-eqz v4, :cond_9

    iget-wide v4, v1, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    cmp-long v6, v4, v2

    if-lez v6, :cond_9

    iget-wide v1, v1, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 2824
    :cond_2b
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    const/4 v1, 0x0

    if-eqz p2, :cond_33

    return v1

    .line 2826
    :cond_33
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :goto_39
    if-ltz p2, :cond_65

    .line 2827
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    .line 2828
    const-string v5, "gift"

    invoke-static {v4, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_49

    move-wide v4, v2

    goto :goto_4f

    .line 2829
    :cond_49
    const-string v5, "id"

    invoke-static {v4, v5}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v4

    :goto_4f
    cmp-long v6, v4, v2

    if-lez v6, :cond_62

    .line 2830
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_62

    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    :cond_62
    add-int/lit8 p2, p2, -0x1

    goto :goto_39

    :cond_65
    return v1
.end method

.method private requestTargetsOurGift(Ljava/lang/Object;)Z
    .registers 4

    .line 2059
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->ensureOurIds()V

    .line 2060
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->ourSavedIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->ourUniqueIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->ourSlugs:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1d

    return v1

    .line 2061
    :cond_1d
    invoke-direct {p0, p1, v1}, Lcom/eblannft/core/GiftHook;->scanForMatch(Ljava/lang/Object;I)Z

    move-result p1

    return p1
.end method

.method private resaleBuyGuardActive()Z
    .registers 6

    .line 592
    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->resaleBuyGuardMs:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_15

    .line 593
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x1770

    cmp-long v4, v2, v0

    if-gez v4, :cond_15

    const/4 v0, 0x1

    return v0

    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method private resolveSender(JLjava/lang/String;)V
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_40

    if-nez p3, :cond_9

    goto :goto_40

    .line 2582
    :cond_9
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    .line 2583
    const-string v0, "@"

    invoke-virtual {p3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1a

    invoke-virtual {p3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    .line 2584
    :cond_1a
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_40

    .line 2585
    :cond_21
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->resolveTried:Ljava/util/Set;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2e

    goto :goto_40

    .line 2587
    :cond_2e
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/eblannft/core/GiftHook$32;

    invoke-direct {p2, p0, p3}, Lcom/eblannft/core/GiftHook$32;-><init>(Lcom/eblannft/core/GiftHook;Ljava/lang/String;)V

    const-string p3, "eblannft-resolve"

    invoke-direct {p1, p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2590
    invoke-virtual {p1, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 2591
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_40
    :goto_40
    return-void
.end method

.method private runCallback2(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 11

    .line 1305
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v1, :cond_33

    aget-object v4, v0, v3

    .line 1306
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "run"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_30

    invoke-static {v4}, Lcom/eblannft/core/GiftCodec$$ExternalSyntheticBackport0;->m(Ljava/lang/reflect/Method;)I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_30

    const/4 v0, 0x1

    .line 1307
    invoke-virtual {v4, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v1, v6, [Ljava/lang/Object;

    aput-object p2, v1, v2

    aput-object p3, v1, v0

    invoke-virtual {v4, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catchall {:try_start_0 .. :try_end_2f} :catchall_34

    return-void

    :cond_30
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_33
    return-void

    :catchall_34
    move-exception p1

    .line 1310
    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "buycb: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method

.method private runResellCallbacks([Ljava/lang/Object;)V
    .registers 5

    const/4 v0, 0x2

    .line 402
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_2a

    .line 403
    aget-object v1, p1, v0

    instance-of v2, v1, Ljava/lang/Runnable;

    if-eqz v2, :cond_27

    :try_start_a
    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_10

    return-void

    :catchall_10
    move-exception p1

    invoke-static {p1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "resellcb: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void

    :cond_27
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2a
    return-void
.end method

.method private scanForMatch(Ljava/lang/Object;I)Z
    .registers 13

    const/4 v0, 0x0

    if-eqz p1, :cond_b2

    const/4 v1, 0x3

    if-le p2, v1, :cond_8

    goto/16 :goto_b2

    .line 2066
    :cond_8
    sget-object v1, Lcom/eblannft/core/GiftHook;->SAVED_ID_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    if-ge v3, v2, :cond_2b

    aget-object v7, v1, v3

    .line 2067
    invoke-static {p1, v7}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v7

    cmp-long v9, v7, v4

    if-lez v9, :cond_28

    .line 2068
    iget-object v4, p0, Lcom/eblannft/core/GiftHook;->ourSavedIds:Ljava/util/Set;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    return v6

    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 2070
    :cond_2b
    sget-object v1, Lcom/eblannft/core/GiftHook;->UNIQUE_ID_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_2f
    if-ge v3, v2, :cond_4b

    aget-object v7, v1, v3

    .line 2071
    invoke-static {p1, v7}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v7

    cmp-long v9, v7, v4

    if-lez v9, :cond_48

    .line 2072
    iget-object v9, p0, Lcom/eblannft/core/GiftHook;->ourUniqueIds:Ljava/util/Set;

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v9, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_48

    return v6

    :cond_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_2f

    .line 2075
    :cond_4b
    const-string v1, "id"

    invoke-static {p1, v1}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    const-wide/32 v3, 0x3b9aca00

    cmp-long v5, v1, v3

    if-ltz v5, :cond_65

    .line 2076
    iget-object v3, p0, Lcom/eblannft/core/GiftHook;->ourSavedIds:Ljava/util/Set;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_65

    return v6

    .line 2077
    :cond_65
    const-string v1, "slug"

    invoke-static {p1, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_7a

    .line 2078
    iget-object v2, p0, Lcom/eblannft/core/GiftHook;->ourSlugs:Ljava/util/Set;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7a

    return v6

    .line 2080
    :cond_7a
    sget-object v1, Lcom/eblannft/core/GiftHook;->NESTED_FIELDS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_7e
    if-ge v3, v2, :cond_b2

    aget-object v4, v1, v3

    .line 2081
    invoke-static {p1, v4}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_89

    goto :goto_af

    .line 2083
    :cond_89
    instance-of v5, v4, Ljava/util/List;

    if-eqz v5, :cond_a6

    .line 2084
    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_93
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_af

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v7, p2, 0x1

    invoke-direct {p0, v5, v7}, Lcom/eblannft/core/GiftHook;->scanForMatch(Ljava/lang/Object;I)Z

    move-result v5

    if-eqz v5, :cond_93

    return v6

    :cond_a6
    add-int/lit8 v5, p2, 0x1

    .line 2085
    invoke-direct {p0, v4, v5}, Lcom/eblannft/core/GiftHook;->scanForMatch(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_af

    return v6

    :cond_af
    :goto_af
    add-int/lit8 v3, v3, 0x1

    goto :goto_7e

    :cond_b2
    :goto_b2
    return v0
.end method

.method private scheduleForeignPrepare(JLorg/json/JSONObject;)V
    .registers 12

    if-eqz p3, :cond_63

    .line 2165
    invoke-static {p3}, Lcom/eblannft/core/SyncClient;->remoteGiftCount(Lorg/json/JSONObject;)I

    move-result v0

    if-gtz v0, :cond_9

    goto :goto_63

    .line 2166
    :cond_9
    const-string v0, "updated_at"

    const-wide/16 v1, 0x0

    invoke-virtual {p3, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 2167
    invoke-static {p3}, Lcom/eblannft/core/SyncClient;->remoteGiftCount(Lorg/json/JSONObject;)I

    move-result v2

    .line 2168
    iget-object v3, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    monitor-enter v3

    .line 2169
    :try_start_18
    iget-object v4, p0, Lcom/eblannft/core/GiftHook;->foreignCache:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/eblannft/core/GiftHook$ForeignCache;

    if-eqz v4, :cond_3a

    .line 2170
    iget-wide v5, v4, Lcom/eblannft/core/GiftHook$ForeignCache;->recordVersion:J

    cmp-long v7, v5, v0

    if-nez v7, :cond_3a

    iget v0, v4, Lcom/eblannft/core/GiftHook$ForeignCache;->giftCount:I

    if-ne v0, v2, :cond_3a

    iget-object v0, v4, Lcom/eblannft/core/GiftHook$ForeignCache;->wrappers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3a

    monitor-exit v3

    return-void

    .line 2171
    :cond_3a
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->foreignPrepareInFlight:Ljava/util/HashSet;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_48

    monitor-exit v3

    return-void

    .line 2172
    :cond_48
    monitor-exit v3
    :try_end_49
    .catchall {:try_start_18 .. :try_end_49} :catchall_60

    .line 2173
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/eblannft/core/GiftHook$27;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/eblannft/core/GiftHook$27;-><init>(Lcom/eblannft/core/GiftHook;JLorg/json/JSONObject;)V

    const-string p1, "eblannft-foreign-gifts"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 2187
    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 2188
    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setPriority(I)V

    .line 2189
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :catchall_60
    move-exception p1

    .line 2172
    :try_start_61
    monitor-exit v3
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_60

    throw p1

    :cond_63
    :goto_63
    return-void
.end method

.method private schedulePinPersist()V
    .registers 5

    .line 1847
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->pinPersistLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 1848
    :try_start_4
    iput-boolean v1, p0, Lcom/eblannft/core/GiftHook;->pinPersistDirty:Z

    .line 1849
    iget-boolean v2, p0, Lcom/eblannft/core/GiftHook;->pinPersistQueued:Z

    if-eqz v2, :cond_c

    monitor-exit v0

    return-void

    .line 1850
    :cond_c
    iput-boolean v1, p0, Lcom/eblannft/core/GiftHook;->pinPersistQueued:Z

    .line 1851
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_25

    .line 1852
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/eblannft/core/GiftHook$25;

    invoke-direct {v2, p0}, Lcom/eblannft/core/GiftHook$25;-><init>(Lcom/eblannft/core/GiftHook;)V

    const-string v3, "eblannft-pin-save"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1868
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1869
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 1870
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :catchall_25
    move-exception v1

    .line 1851
    :try_start_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_25

    throw v1
.end method

.method private sendGiftDeliver(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Z)V
    .registers 24

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    move-wide/from16 v2, p4

    .line 1041
    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->randomLibId()J

    move-result-wide v4

    .line 1042
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    .line 1043
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 1045
    :try_start_16
    const-string v9, "b64"

    move-object/from16 v10, p1

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1046
    const-string v9, "inject"

    const/4 v10, 0x1

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1047
    const-string v9, "title"

    if-eqz p2, :cond_31

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_2e

    goto :goto_31

    :cond_2e
    move-object/from16 v10, p2

    goto :goto_33

    :cond_31
    :goto_31
    const-string v10, "Gift"

    :goto_33
    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1048
    const-string v9, "unique_id"

    invoke-virtual {v8, v9, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1049
    const-string v9, "saved_id"

    invoke-virtual {v8, v9, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1050
    const-string v9, "gift_kind"

    if-eqz p7, :cond_47

    const-string v10, "sent_nft"

    goto :goto_49

    :cond_47
    const-string v10, "sent_regular"

    :goto_49
    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1051
    const-string v9, "created_at"

    invoke-virtual {v8, v9, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1052
    const-string v9, "custom_date_ts"

    invoke-virtual {v8, v9, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz p6, :cond_6b

    .line 1053
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_6b

    const-string v9, "custom_comment"

    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_6b
    if-eqz v0, :cond_87

    .line 1054
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_87

    .line 1055
    const-string v9, "custom_from_name"

    invoke-virtual {v8, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1056
    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->myUsername()Ljava/lang/String;

    move-result-object v9

    .line 1057
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_87

    const-string v10, "custom_from_username"

    invoke-virtual {v8, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1059
    :cond_87
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 1060
    const-string v10, "from_user_id"

    const-wide/16 v11, 0x0

    if-eqz v0, :cond_9c

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_99

    goto :goto_9c

    :cond_99
    iget-wide v13, v1, Lcom/eblannft/core/GiftHook;->myId:J

    goto :goto_9d

    :cond_9c
    :goto_9c
    move-wide v13, v11

    :goto_9d
    invoke-virtual {v9, v10, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1061
    const-string v10, "to_user_id"

    const/4 v13, 0x0

    invoke-virtual {v9, v10, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1062
    const-string v10, "identity_config"

    invoke-virtual {v8, v10, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_ab
    .catchall {:try_start_16 .. :try_end_ab} :catchall_180

    .line 1065
    iget-object v9, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v2, v3, v10}, Lcom/eblannft/core/SyncClient;->mergeRemoteGift(JLjava/lang/String;)Z

    move-result v9

    .line 1071
    const-string v10, ""

    cmp-long v14, v2, v11

    if-lez v14, :cond_134

    .line 1072
    iget-wide v11, v1, Lcom/eblannft/core/GiftHook;->myId:J

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ":"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1074
    :try_start_e4
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 1075
    const-string v15, "event_id"

    invoke-virtual {v12, v15, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1076
    const-string v11, "sender_id"
    :try_end_f0
    .catchall {:try_start_e4 .. :try_end_f0} :catchall_11b

    move/from16 p2, v14

    :try_start_f2
    iget-wide v13, v1, Lcom/eblannft/core/GiftHook;->myId:J

    invoke-virtual {v12, v11, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1077
    const-string v11, "receiver_id"

    invoke-virtual {v12, v11, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1078
    const-string v11, "sender_name"

    if-nez v0, :cond_101

    move-object v0, v10

    :cond_101
    invoke-virtual {v12, v11, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1079
    const-string v0, "date"

    invoke-virtual {v12, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1080
    const-string v0, "gift"

    invoke-virtual {v12, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1081
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    invoke-virtual {v12}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v2, v3, v6}, Lcom/eblannft/core/SyncClient;->pushTransfer(JLjava/lang/String;)Z

    move-result v13
    :try_end_118
    .catchall {:try_start_f2 .. :try_end_118} :catchall_119

    goto :goto_137

    :catchall_119
    move-exception v0

    goto :goto_11e

    :catchall_11b
    move-exception v0

    move/from16 p2, v14

    .line 1082
    :goto_11e
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "sendXfer: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    goto :goto_136

    :cond_134
    move/from16 p2, v14

    :goto_136
    const/4 v13, 0x0

    :goto_137
    if-nez v9, :cond_13b

    if-eqz v13, :cond_142

    .line 1085
    :cond_13b
    iget-wide v6, v1, Lcom/eblannft/core/GiftHook;->sendDelivered:J

    const-wide/16 v11, 0x1

    add-long/2addr v6, v11

    iput-wide v6, v1, Lcom/eblannft/core/GiftHook;->sendDelivered:J

    :cond_142
    if-gez p2, :cond_146

    .line 1086
    const-string v10, "(channel)"

    :cond_146
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "send[to="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " id="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " merged="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " inbox="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    return-void

    :catchall_180
    move-exception v0

    .line 1063
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "send entry FAIL: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    return-void
.end method

.method private setOwner(Ljava/lang/Object;Ljava/lang/Object;J)Z
    .registers 12

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x3

    .line 3148
    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "owner_id"

    aput-object v3, v2, v0

    const-string v3, "owner"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const/4 v3, 0x2

    const-string v5, "ownerId"

    aput-object v5, v2, v3

    const/4 v3, 0x0

    :goto_16
    if-ge v0, v1, :cond_2d

    aget-object v5, v2, v0

    if-eqz p2, :cond_23

    .line 3149
    invoke-static {p1, v5, p2}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_23

    goto :goto_29

    .line 3150
    :cond_23
    invoke-static {p1, v5, p3, p4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    move-result v5

    if-eqz v5, :cond_2a

    :goto_29
    const/4 v3, 0x1

    :cond_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    :cond_2d
    return v3
.end method

.method private static setPinned(Ljava/lang/Object;Z)V
    .registers 7

    .line 2887
    sget-object v0, Lcom/eblannft/core/GiftHook;->PIN_FIELDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {p0, v3, v4}, Lcom/eblannft/core/Refl;->setObject(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_12
    return-void
.end method

.method private setSavedIdOnWrapper(Ljava/lang/Object;Ljava/lang/Object;J)V
    .registers 12

    if-eqz p1, :cond_34

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-gtz v2, :cond_9

    goto :goto_34

    .line 2006
    :cond_9
    sget-object v2, Lcom/eblannft/core/GiftHook;->SAVED_ID_FIELDS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_d
    if-ge v4, v3, :cond_17

    aget-object v5, v2, v4

    invoke-static {p1, v5, p3, p4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    .line 2007
    :cond_17
    const-string v2, "id"

    if-eqz p2, :cond_20

    invoke-static {p2, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v3

    goto :goto_21

    :cond_20
    move-wide v3, v0

    .line 2008
    :goto_21
    invoke-static {p1, v2}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v5

    cmp-long p2, v5, v0

    if-lez p2, :cond_31

    cmp-long p2, v3, v0

    if-lez p2, :cond_31

    cmp-long p2, v5, v3

    if-eqz p2, :cond_34

    .line 2009
    :cond_31
    invoke-static {p1, v2, p3, p4}, Lcom/eblannft/core/Refl;->setNumeric(Ljava/lang/Object;Ljava/lang/String;J)Z

    :cond_34
    :goto_34
    return-void
.end method

.method private sheetGift(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1525
    const-string v0, "savedStarGift"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1526
    const-string v1, "gift"

    if-eqz v0, :cond_f

    invoke-static {v0, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    if-nez v0, :cond_17

    .line 1527
    invoke-static {p1, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_17
    return-object v0
.end method

.method private showPickerWarning()V
    .registers 4

    .line 701
    new-instance v0, Lcom/eblannft/core/GiftHook$11;

    invoke-direct {v0, p0}, Lcom/eblannft/core/GiftHook$11;-><init>(Lcom/eblannft/core/GiftHook;)V

    const-wide/16 v1, 0x190

    invoke-direct {p0, v0, v1, v2}, Lcom/eblannft/core/GiftHook;->postUi(Ljava/lang/Runnable;J)V

    return-void
.end method

.method private sortKey(Ljava/lang/Object;)[J
    .registers 11

    .line 2855
    invoke-static {p1}, Lcom/eblannft/core/GiftHook;->isPinned(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v1, 0x1

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_c

    move-wide v5, v3

    goto :goto_d

    :cond_c
    move-wide v5, v1

    .line 2856
    :goto_d
    invoke-static {p1}, Lcom/eblannft/core/GiftHook;->isHidden(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_15

    :cond_14
    move-wide v1, v3

    .line 2857
    :goto_15
    invoke-static {p1}, Lcom/eblannft/core/GiftHook;->orderHint(Ljava/lang/Object;)J

    move-result-wide v7

    cmp-long v0, v7, v3

    if-eqz v0, :cond_1e

    goto :goto_21

    :cond_1e
    const-wide/32 v7, 0x3b9aca00

    .line 2859
    :goto_21
    const-string v0, "date"

    invoke-static {p1, v0}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v3

    neg-long v3, v3

    const/4 p1, 0x4

    .line 2860
    new-array p1, p1, [J

    const/4 v0, 0x0

    aput-wide v5, p1, v0

    const/4 v0, 0x1

    aput-wide v1, p1, v0

    const/4 v0, 0x2

    aput-wide v7, p1, v0

    const/4 v0, 0x3

    aput-wide v3, p1, v0

    return-object p1
.end method

.method private static strOf(Ljava/lang/Object;)Ljava/lang/String;
    .registers 1

    if-nez p0, :cond_5

    .line 2350
    const-string p0, ""

    return-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private stripNonOurs(Ljava/util/List;Ljava/util/List;)I
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Inj;",
            ">;)I"
        }
    .end annotation

    .line 2809
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 2810
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_9
    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_27

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/eblannft/core/GiftHook$Inj;

    iget-wide v4, v1, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    cmp-long v6, v4, v2

    if-lez v6, :cond_9

    iget-wide v1, v1, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 2812
    :cond_27
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    const/4 v1, 0x0

    :goto_2e
    if-ltz p2, :cond_5a

    .line 2813
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "gift"

    invoke-static {v4, v5}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_3e

    move-wide v4, v2

    goto :goto_44

    .line 2814
    :cond_3e
    const-string v5, "id"

    invoke-static {v4, v5}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v4

    :goto_44
    cmp-long v6, v4, v2

    if-lez v6, :cond_52

    .line 2815
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_57

    :cond_52
    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    :cond_57
    add-int/lit8 p2, p2, -0x1

    goto :goto_2e

    :cond_5a
    return v1
.end method

.method private synthTonAddress(Lorg/json/JSONObject;Ljava/lang/Object;)Ljava/lang/String;
    .registers 8

    .line 3125
    const-string v0, ""

    const-string v1, "slug"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3126
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1a

    if-eqz p2, :cond_1a

    invoke-static {p2, v1}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_1a

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3127
    :cond_1a
    const-string p2, "unique_id"

    const-wide/16 v1, 0x0

    invoke-virtual {p1, p2, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    .line 3128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x3ffffffffffe5L

    const/4 p2, 0x0

    .line 3130
    :goto_3f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p2, v2, :cond_52

    const-wide/16 v2, 0x1f

    mul-long v0, v0, v2

    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    add-int/lit8 p2, p2, 0x1

    goto :goto_3f

    :cond_52
    const-wide p1, 0x7fffffffffffffffL

    and-long v2, v0, p1

    .line 3131
    invoke-static {v2, v3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x9e3779b1L

    mul-long v0, v0, v3

    and-long/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "EQ"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private tabCallback()Ljava/lang/Object;
    .registers 7

    .line 756
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->_tabCallbackProxy:Ljava/lang/Object;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const/4 v0, 0x0

    .line 759
    :try_start_6
    const-string v1, "org.telegram.messenger.Utilities$Callback"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_f

    return-object v0

    .line 761
    :cond_f
    new-instance v2, Lcom/eblannft/core/GiftHook$12;

    invoke-direct {v2, p0}, Lcom/eblannft/core/GiftHook$12;-><init>(Lcom/eblannft/core/GiftHook;)V

    .line 773
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    invoke-static {v3, v4, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1

    .line 774
    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->_tabCallbackProxy:Ljava/lang/Object;
    :try_end_24
    .catchall {:try_start_6 .. :try_end_24} :catchall_25

    return-object v1

    :catchall_25
    move-exception v1

    .line 775
    invoke-static {v1}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "tabcbBuild: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method private tabLabels()Ljava/util/ArrayList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    .line 745
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->_tabLabels:Ljava/util/ArrayList;

    if-nez v0, :cond_15

    .line 747
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 748
    const-string v1, "eblanNFT"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "\u041e\u0440\u0438\u0433\u0438\u043d\u0430\u043b"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 749
    iput-object v0, p0, Lcom/eblannft/core/GiftHook;->_tabLabels:Ljava/util/ArrayList;

    :cond_15
    return-object v0
.end method

.method private tokenPosition(Lcom/eblannft/core/GiftHook$Inj;Ljava/util/List;)I
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/eblannft/core/GiftHook$Inj;",
            "Ljava/util/List<",
            "Lcom/eblannft/core/GiftHook$Tok;",
            ">;)I"
        }
    .end annotation

    move-object/from16 v0, p1

    .line 2014
    iget-object v1, v0, Lcom/eblannft/core/GiftHook$Inj;->wrapper:Ljava/lang/Object;

    move-object/from16 v2, p0

    invoke-direct {v2, v1}, Lcom/eblannft/core/GiftHook;->wrapperSavedId(Ljava/lang/Object;)J

    move-result-wide v3

    .line 2015
    iget-object v1, v0, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    const-string v5, "saved_id"

    const-wide/16 v6, 0x0

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 2016
    iget-wide v10, v0, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    cmp-long v1, v10, v6

    if-lez v1, :cond_1d

    iget-wide v10, v0, Lcom/eblannft/core/GiftHook$Inj;->giftId:J

    goto :goto_25

    :cond_1d
    iget-object v1, v0, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    const-string v5, "unique_id"

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 2017
    :goto_25
    iget-object v1, v0, Lcom/eblannft/core/GiftHook$Inj;->entry:Lorg/json/JSONObject;

    const-string v5, ""

    const-string v12, "slug"

    invoke-virtual {v1, v12, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_37

    .line 2018
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_47

    :cond_37
    iget-object v5, v0, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    if-eqz v5, :cond_47

    .line 2019
    iget-object v0, v0, Lcom/eblannft/core/GiftHook$Inj;->inner:Ljava/lang/Object;

    invoke-static {v0, v12}, Lcom/eblannft/core/Refl;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_47

    .line 2020
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_47
    const/4 v0, 0x0

    const/4 v5, 0x0

    .line 2022
    :goto_49
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v12

    if-ge v5, v12, :cond_94

    move-object/from16 v12, p2

    .line 2023
    invoke-interface {v12, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/eblannft/core/GiftHook$Tok;

    cmp-long v14, v3, v6

    if-lez v14, :cond_64

    .line 2024
    iget-wide v14, v13, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    cmp-long v16, v14, v3

    if-nez v16, :cond_64

    add-int/lit8 v5, v5, 0x1

    return v5

    :cond_64
    cmp-long v14, v8, v6

    if-lez v14, :cond_71

    .line 2025
    iget-wide v14, v13, Lcom/eblannft/core/GiftHook$Tok;->savedId:J

    cmp-long v16, v14, v8

    if-nez v16, :cond_71

    add-int/lit8 v5, v5, 0x1

    return v5

    :cond_71
    cmp-long v14, v10, v6

    if-lez v14, :cond_7e

    .line 2026
    iget-wide v14, v13, Lcom/eblannft/core/GiftHook$Tok;->uniqueId:J

    cmp-long v16, v14, v10

    if-nez v16, :cond_7e

    add-int/lit8 v5, v5, 0x1

    return v5

    :cond_7e
    if-eqz v1, :cond_91

    .line 2027
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_91

    iget-object v13, v13, Lcom/eblannft/core/GiftHook$Tok;->slug:Ljava/lang/String;

    invoke-virtual {v1, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_91

    add-int/lit8 v5, v5, 0x1

    return v5

    :cond_91
    add-int/lit8 v5, v5, 0x1

    goto :goto_49

    :cond_94
    return v0
.end method

.method private transferPushRemove(Lorg/json/JSONObject;JLjava/lang/String;J)V
    .registers 25

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p5

    .line 1465
    const-string v6, "identity_config"

    const-string v7, ":"

    .line 0
    const-string v8, "doXfer[to="

    const-string v9, "doXfer PUSH FAILED \u2014 gift KEPT. to="

    .line 1465
    :try_start_10
    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->myDisplayName()Ljava/lang/String;

    move-result-object v10

    .line 1466
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const-wide/16 v13, 0x3e8

    div-long/2addr v11, v13

    .line 1467
    const-string v13, "unique_id"

    invoke-virtual {v0, v13, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    .line 1468
    iget-wide v2, v1, Lcom/eblannft/core/GiftHook;->myId:J

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1471
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1472
    const-string v7, "inject"

    const/4 v15, 0x1

    invoke-virtual {v3, v7, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1473
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_71

    .line 1474
    const-string v7, "custom_from_name"

    invoke-virtual {v3, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1475
    invoke-direct {v1}, Lcom/eblannft/core/GiftHook;->myUsername()Ljava/lang/String;

    move-result-object v7

    .line 1476
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_71

    const-string v15, "custom_from_username"

    invoke-virtual {v3, v15, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1478
    :cond_71
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_7c

    .line 1479
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 1480
    :cond_7c
    const-string v15, "from_user_id"

    move-wide/from16 v16, v13

    iget-wide v13, v1, Lcom/eblannft/core/GiftHook;->myId:J

    invoke-virtual {v7, v15, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1481
    const-string v13, "to_user_id"

    const/4 v14, 0x0

    invoke-virtual {v7, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1482
    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1484
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 1485
    const-string v7, "event_id"

    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1486
    const-string v7, "sender_id"

    iget-wide v13, v1, Lcom/eblannft/core/GiftHook;->myId:J

    invoke-virtual {v6, v7, v13, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1487
    const-string v7, "receiver_id"

    invoke-virtual {v6, v7, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1488
    const-string v7, "sender_name"

    invoke-virtual {v6, v7, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1489
    const-string v7, "date"

    invoke-virtual {v6, v7, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1490
    const-string v7, "gift"

    invoke-virtual {v6, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1497
    iget-object v7, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;
    :try_end_b5
    .catchall {:try_start_10 .. :try_end_b5} :catchall_177

    const-string v10, " ("

    if-eqz v7, :cond_14e

    const-wide/16 v11, 0x0

    cmp-long v13, v4, v11

    if-gez v13, :cond_ca

    .line 1498
    :try_start_bf
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v4, v5, v3}, Lcom/eblannft/core/SyncClient;->mergeRemoteGift(JLjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14e

    goto :goto_d4

    .line 1499
    :cond_ca
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v4, v5, v3}, Lcom/eblannft/core/SyncClient;->pushTransfer(JLjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14e

    .line 1508
    :goto_d4
    const-string v3, "saved_id"

    invoke-virtual {v0, v3, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v0, v6, v11

    if-gtz v0, :cond_e1

    move-wide/from16 v13, v16

    goto :goto_e2

    :cond_e1
    move-wide v13, v6

    .line 1510
    :goto_e2
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v0, v13, v14}, Lcom/eblannft/core/Store;->removeGiftById(J)Ljava/lang/String;

    move-result-object v0

    .line 1511
    iget-object v3, v1, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    invoke-virtual {v3}, Lcom/eblannft/core/Store;->getInjectableEntries()[Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/eblannft/core/GiftHook;->configure([Lorg/json/JSONObject;)V

    .line 1512
    invoke-virtual {v1}, Lcom/eblannft/core/GiftHook;->reloadSelfGifts()V

    .line 1515
    iget-object v3, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    if-eqz v3, :cond_fb

    invoke-virtual {v3}, Lcom/eblannft/core/SyncClient;->pushAuthoritativeStateAsync()V

    .line 1517
    :cond_fb
    iget-wide v6, v1, Lcom/eblannft/core/GiftHook;->transferMatched:J

    const-wide/16 v11, 0x1

    add-long/2addr v6, v11

    iput-wide v6, v1, Lcom/eblannft/core/GiftHook;->transferMatched:J

    .line 1518
    iput-wide v4, v1, Lcom/eblannft/core/GiftHook;->lastTransferTo:J

    .line 1519
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " gid="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-wide/from16 v4, p2

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " slug="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v4, p4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ev="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " rm="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")]"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastTransferDiag:Ljava/lang/String;

    return-void

    .line 1501
    :cond_14e
    iput-wide v4, v1, Lcom/eblannft/core/GiftHook;->lastTransferTo:J

    .line 1503
    iget-object v0, v1, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    if-nez v0, :cond_157

    const-string v0, "no-sync"

    goto :goto_159

    :cond_157
    iget-object v0, v0, Lcom/eblannft/core/SyncClient;->lastTransferResult:Ljava/lang/String;

    :goto_159
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastTransferDiag:Ljava/lang/String;
    :try_end_176
    .catchall {:try_start_bf .. :try_end_176} :catchall_177

    return-void

    :catchall_177
    move-exception v0

    .line 1521
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "doXfer: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method

.method private wrapperSavedId(Ljava/lang/Object;)J
    .registers 10

    .line 1995
    sget-object v0, Lcom/eblannft/core/GiftHook;->SAVED_ID_FIELDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    const-wide/16 v3, 0x0

    if-ge v2, v1, :cond_16

    aget-object v5, v0, v2

    invoke-static {p1, v5}, Lcom/eblannft/core/Refl;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-lez v7, :cond_13

    return-wide v5

    :cond_13
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_16
    return-wide v3
.end method


# virtual methods
.method bindReveal(Lcom/eblannft/core/GiftReveal;)V
    .registers 2

    .line 179
    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->reveal:Lcom/eblannft/core/GiftReveal;

    return-void
.end method

.method bindSync(Lcom/eblannft/core/SyncClient;)V
    .registers 2

    .line 177
    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->sync:Lcom/eblannft/core/SyncClient;

    return-void
.end method

.method bindWear(Lcom/eblannft/core/Identity;Lcom/eblannft/core/Store;Lcom/eblannft/core/Notifier;)V
    .registers 4

    .line 166
    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->identity:Lcom/eblannft/core/Identity;

    iput-object p2, p0, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    iput-object p3, p0, Lcom/eblannft/core/GiftHook;->notifier:Lcom/eblannft/core/Notifier;

    return-void
.end method

.method configure([Lorg/json/JSONObject;)V
    .registers 9

    const/4 v0, 0x0

    if-nez p1, :cond_5

    .line 182
    new-array p1, v0, [Lorg/json/JSONObject;

    :cond_5
    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->entries:[Lorg/json/JSONObject;

    const/4 p1, 0x0

    .line 183
    iput-object p1, p0, Lcom/eblannft/core/GiftHook;->injected:Ljava/util/List;

    .line 184
    iput-boolean v0, p0, Lcom/eblannft/core/GiftHook;->ourIdsBuilt:Z

    .line 185
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->ourSavedIds:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->ourUniqueIds:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->ourSlugs:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 187
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->giftFromUids:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 188
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->entries:[Lorg/json/JSONObject;

    array-length v1, p1

    :goto_23
    if-ge v0, v1, :cond_47

    aget-object v2, p1, v0

    .line 189
    const-string v3, "identity_config"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_44

    .line 190
    const-string v3, "from_user_id"

    const-wide/16 v4, 0x0

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    cmp-long v6, v2, v4

    if-lez v6, :cond_44

    iget-object v4, p0, Lcom/eblannft/core/GiftHook;->giftFromUids:Ljava/util/Set;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_44
    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    :cond_47
    return-void
.end method

.method describe()Ljava/lang/String;
    .registers 6

    .line 195
    iget-wide v0, p0, Lcom/eblannft/core/GiftHook;->myId:J

    iget-object v2, p0, Lcom/eblannft/core/GiftHook;->entries:[Lorg/json/JSONObject;

    array-length v2, v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "myId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " injectEntries="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method hasGifts()Z
    .registers 2

    .line 193
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->entries:[Lorg/json/JSONObject;

    array-length v0, v0

    if-lez v0, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method install()Ljava/lang/String;
    .registers 16

    .line 227
    const-string v0, " | "

    :try_start_2
    const-string v1, "org.telegram.tgnet.RequestDelegate"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    iput-object v1, p0, Lcom/eblannft/core/GiftHook;->reqDelegateCls:Ljava/lang/Class;

    if-nez v1, :cond_f

    .line 228
    const-string v0, "no RequestDelegate"

    return-object v0

    .line 229
    :cond_f
    const-string v1, "org.telegram.tgnet.ConnectionsManager"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-nez v1, :cond_1d

    .line 230
    const-string v1, "org.telegram.messenger.ConnectionsManager"

    invoke-static {v1}, Lcom/eblannft/core/Refl;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    :cond_1d
    if-nez v1, :cond_22

    .line 231
    const-string v0, "no ConnectionsManager"

    return-object v0

    .line 233
    :cond_22
    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2a
    if-ge v4, v3, :cond_76

    aget-object v7, v2, v4

    .line 234
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "sendRequest"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3b

    goto :goto_73

    :cond_3b
    add-int/lit8 v5, v5, 0x1

    .line 236
    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/eblannft/core/GiftHook;->delegateIndex([Ljava/lang/Class;)I

    move-result v8
    :try_end_45
    .catchall {:try_start_2 .. :try_end_45} :catchall_10e

    if-gez v8, :cond_48

    goto :goto_73

    .line 239
    :cond_48
    :try_start_48
    iget-object v9, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    new-instance v10, Lcom/eblannft/core/GiftHook$2;

    invoke-direct {v10, p0, v8}, Lcom/eblannft/core/GiftHook$2;-><init>(Lcom/eblannft/core/GiftHook;I)V

    invoke-static {v7, v10}, Lde/robv/android/xposed/XposedBridge;->hookMethod(Ljava/lang/reflect/Member;Lde/robv/android/xposed/XC_MethodHook;)Lde/robv/android/xposed/XC_MethodHook$Unhook;

    move-result-object v7

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_56
    .catchall {:try_start_48 .. :try_end_56} :catchall_59

    add-int/lit8 v6, v6, 0x1

    goto :goto_73

    :catchall_59
    move-exception v7

    .line 246
    :try_start_5a
    invoke-static {v7}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "hook: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    :goto_73
    add-int/lit8 v4, v4, 0x1

    goto :goto_2a

    .line 248
    :cond_76
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->installInvalidateGuard()Ljava/lang/String;

    move-result-object v2

    .line 249
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->installTransferHook()Ljava/lang/String;

    move-result-object v3

    .line 250
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->installChatOpenHook()Ljava/lang/String;

    move-result-object v4

    .line 251
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->installResellHook()Ljava/lang/String;

    move-result-object v7

    .line 252
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->installBuyHook()Ljava/lang/String;

    move-result-object v8

    .line 253
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->installBalanceGuardHook()Ljava/lang/String;

    move-result-object v9

    .line 254
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->installGiftPickerHook()Ljava/lang/String;

    move-result-object v10

    .line 255
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->installSendGiftHook()Ljava/lang/String;

    move-result-object v11

    .line 256
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->installSendSheetHook()Ljava/lang/String;

    move-result-object v12

    .line 257
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "cls="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v13, " sendReqMethods="

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " hooks="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_10d
    .catchall {:try_start_5a .. :try_end_10d} :catchall_10e

    return-object v0

    :catchall_10e
    move-exception v0

    .line 259
    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "install FAIL: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method poll()Ljava/lang/String;
    .registers 102

    move-object/from16 v0, p0

    .line 197
    iget-wide v1, v0, Lcom/eblannft/core/GiftHook;->sendReqSeen:J

    iget-wide v3, v0, Lcom/eblannft/core/GiftHook;->savedReqSeen:J

    iget-wide v5, v0, Lcom/eblannft/core/GiftHook;->selfMatched:J

    iget-wide v7, v0, Lcom/eblannft/core/GiftHook;->wrapped:J

    iget-wide v9, v0, Lcom/eblannft/core/GiftHook;->injectCalls:J

    iget-wide v11, v0, Lcom/eblannft/core/GiftHook;->injectedTotal:J

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->foreignSavedSeen:J

    move-wide v15, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->foreignWrapped:J

    move-wide/from16 v17, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->foreignInjectCalls:J

    move-wide/from16 v19, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->foreignInjected:J

    move-wide/from16 v21, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->enriched:J

    move-wide/from16 v23, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->ownerSet:J

    move-wide/from16 v25, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->valueSet:J

    move-wide/from16 v27, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->maxInjectMs:J

    move-wide/from16 v29, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->totalInjectMs:J

    move-wide/from16 v31, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->wearReqSeen:J

    move-wide/from16 v33, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->wearApplied:J

    move-wide/from16 v35, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->wearCleared:J

    move-wide/from16 v37, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->lastWearCid:J

    move-wide/from16 v39, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->actionSeen:J

    move-wide/from16 v41, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->actionMatched:J

    move-wide/from16 v43, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->actionWrapped:J

    move-wide/from16 v45, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->actionFaked:J

    move-wide/from16 v47, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->pinApplied:J

    move-wide/from16 v49, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->giftsInvalidated:J

    move-wide/from16 v51, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->transferSeen:J

    move-wide/from16 v53, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->transferMatched:J

    move-wide/from16 v55, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->lastTransferTo:J

    move-wide/from16 v57, v15

    .line 205
    iget-object v15, v0, Lcom/eblannft/core/GiftHook;->lastTransferDiag:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    move/from16 v16, v15

    const-string v15, " "

    const-string v59, ""

    move-wide/from16 v60, v13

    if-eqz v16, :cond_78

    move-object/from16 v16, v59

    goto :goto_89

    :cond_78
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastTransferDiag:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v16, v13

    :goto_89
    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->resellSeen:J

    move-wide/from16 v62, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->resellSet:J

    move-wide/from16 v64, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->resaleApplied:J

    move-wide/from16 v66, v13

    .line 207
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastResellDiag:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_a0

    move-object/from16 v68, v59

    goto :goto_b1

    :cond_a0
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastResellDiag:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v68, v13

    :goto_b1
    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->buySeen:J

    move-wide/from16 v69, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->buyAdded:J

    move-wide/from16 v71, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->balGuardHits:J

    move-wide/from16 v73, v13

    .line 209
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastBuyDiag:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_c8

    move-object/from16 v13, v59

    goto :goto_d7

    :cond_c8
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastBuyDiag:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 210
    :goto_d7
    iget-boolean v14, v0, Lcom/eblannft/core/GiftHook;->pickerVisualMode:Z

    if-eqz v14, :cond_de

    const-string v14, "eblanNFT"

    goto :goto_e0

    :cond_de
    const-string v14, "orig"

    :goto_e0
    move-object/from16 v75, v13

    move-object/from16 v76, v14

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->pickerFills:J

    move-wide/from16 v77, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->tabsInjected:J

    move-wide/from16 v79, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->sendSeen:J

    move-wide/from16 v81, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->sendMatched:J

    move-wide/from16 v83, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->sendDelivered:J

    move-wide/from16 v85, v13

    .line 211
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_103

    move-object/from16 v87, v59

    goto :goto_114

    :cond_103
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastSendDiag:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v87, v13

    :goto_114
    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->invalSeen:J

    move-wide/from16 v88, v13

    iget-wide v13, v0, Lcom/eblannft/core/GiftHook;->invalSkipped:J

    move-wide/from16 v90, v13

    .line 213
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastActionName:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_129

    move-wide/from16 v92, v11

    move-object/from16 v11, v59

    goto :goto_13c

    :cond_129
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastActionName:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    move-wide/from16 v92, v11

    const-string v11, " actName="

    invoke-direct {v14, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 214
    :goto_13c
    iget-object v12, v0, Lcom/eblannft/core/GiftHook;->lastActionReq:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_147

    move-object/from16 v12, v59

    goto :goto_158

    :cond_147
    iget-object v12, v0, Lcom/eblannft/core/GiftHook;->lastActionReq:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, " lastAction="

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 215
    :goto_158
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastActionStatus:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_163

    move-object/from16 v13, v59

    goto :goto_172

    :cond_163
    iget-object v13, v0, Lcom/eblannft/core/GiftHook;->lastActionStatus:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 216
    :goto_172
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->notifier:Lcom/eblannft/core/Notifier;

    if-nez v14, :cond_179

    const-wide/16 v14, -0x1

    goto :goto_17b

    :cond_179
    iget-wide v14, v14, Lcom/eblannft/core/Notifier;->refreshes:J

    :goto_17b
    move-wide/from16 v94, v14

    .line 217
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->notifier:Lcom/eblannft/core/Notifier;

    if-eqz v14, :cond_1a0

    iget-object v14, v14, Lcom/eblannft/core/Notifier;->lastError:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_18a

    goto :goto_1a0

    :cond_18a
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->notifier:Lcom/eblannft/core/Notifier;

    iget-object v14, v14, Lcom/eblannft/core/Notifier;->lastError:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v96, v13

    const-string v13, " refreshErr="

    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_1a4

    :cond_1a0
    :goto_1a0
    move-object/from16 v96, v13

    move-object/from16 v13, v59

    .line 218
    :goto_1a4
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->lastWearStatus:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_1b1

    move-object/from16 v97, v13

    move-object/from16 v13, v59

    goto :goto_1c4

    :cond_1b1
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->lastWearStatus:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v97, v13

    const-string v13, " | "

    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 219
    :goto_1c4
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->lastInjectDiag:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_1d1

    move-object/from16 v98, v13

    move-object/from16 v13, v59

    goto :goto_1e4

    :cond_1d1
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->lastInjectDiag:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v98, v13

    const-string v13, " | INJ "

    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 220
    :goto_1e4
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->lastPinDiag:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_1f1

    move-object/from16 v99, v13

    move-object/from16 v13, v59

    goto :goto_204

    :cond_1f1
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->lastPinDiag:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v99, v13

    const-string v13, " | PIN "

    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 221
    :goto_204
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->lastReq:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_211

    move-object/from16 v100, v13

    move-object/from16 v13, v59

    goto :goto_224

    :cond_211
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->lastReq:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v100, v13

    const-string v13, " | lastReq="

    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 222
    :goto_224
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_22d

    goto :goto_23e

    :cond_22d
    iget-object v14, v0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v0, " | err="

    invoke-direct {v15, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v59

    :goto_23e
    move-object/from16 v0, v59

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "sendReq="

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " savedReq="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " self="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wrapped="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " injectCalls="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " inserted="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v3, v92

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " | FOREIGN[seen="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v3, v57

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v17

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " injCalls="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v19

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " injected="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v21

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] | enriched="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v23

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ownerSet="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v25

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " valueSet="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v27

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " injMs[max="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v29

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " total="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v31

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] | wearReq="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v33

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wearApplied="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v35

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wearCleared="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v37

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " lastWearCid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v39

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " | actionSeen="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v41

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " actionMatched="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v43

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " actionWrapped="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v45

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " actionFaked="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v47

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pinApplied="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v49

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ginval="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v51

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " | XFER[seen="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v2, v53

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " matched="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v3, v55

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " lastTo="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v3, v60

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v4, v16

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " | RESALE[seen="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v62

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " set="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v64

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " applied="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v66

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v4, v68

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " | BUY[seen="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v69

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " added="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v71

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " balGuard="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v73

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v4, v75

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " | SEND[mode="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v14, v76

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " fills="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v77

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " tabs="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v79

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " seen="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v81

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v83

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " delivered="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v85

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v87

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " | invalGuard[seen="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v88

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " skipped="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v4, v90

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v96

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " refreshes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-wide/from16 v14, v94

    invoke-virtual {v1, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v97

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v98

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v99

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v100

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method reloadSelfGifts()V
    .registers 1

    .line 1874
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->invalidateSelfGifts()V

    return-void
.end method

.method declared-synchronized switchAccount(JLcom/eblannft/core/Store;)V
    .registers 4

    monitor-enter p0

    .line 172
    :try_start_1
    iput-wide p1, p0, Lcom/eblannft/core/GiftHook;->myId:J

    .line 173
    iput-object p3, p0, Lcom/eblannft/core/GiftHook;->store:Lcom/eblannft/core/Store;

    .line 174
    iget-object p1, p0, Lcom/eblannft/core/GiftHook;->spamBarHidden:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    .line 175
    monitor-exit p0

    return-void

    :catchall_c
    move-exception p1

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw p1
.end method

.method uninstall()V
    .registers 3

    .line 3186
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/robv/android/xposed/XC_MethodHook$Unhook;

    :try_start_12
    invoke-virtual {v1}, Lde/robv/android/xposed/XC_MethodHook$Unhook;->unhook()V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    goto :goto_6

    :catchall_16
    nop

    goto :goto_6

    .line 3187
    :cond_18
    iget-object v0, p0, Lcom/eblannft/core/GiftHook;->unhooks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 3188
    iput-object v0, p0, Lcom/eblannft/core/GiftHook;->injected:Ljava/util/List;

    return-void
.end method

.method warmInjection()V
    .registers 4

    .line 2951
    :try_start_0
    invoke-direct {p0}, Lcom/eblannft/core/GiftHook;->injectedList()Ljava/util/List;
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    return-void

    :catchall_4
    move-exception v0

    invoke-static {v0}, Lcom/eblannft/core/Main;->stringify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "warm: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/eblannft/core/GiftHook;->lastError:Ljava/lang/String;

    return-void
.end method
