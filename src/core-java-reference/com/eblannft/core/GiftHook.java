package com.eblannft.core;

import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class GiftHook {
    private static final String AU = "org.telegram.messenger.AndroidUtilities";
    private static final String CONN = "org.telegram.tgnet.ConnectionsManager";
    private static final String CONN_ALT = "org.telegram.messenger.ConnectionsManager";
    private static final int EBLANNFT_TAB_GROUP_ID = 1700949102;
    private static final int FOREIGN_CACHE_MAX = 96;
    private static final String GIFT_SHEET = "org.telegram.ui.Gifts.GiftSheet";
    private static final long MAX_SANE_STARS = 5000000;
    private static final String MC = "org.telegram.messenger.MessagesController";
    private static final String REQ_DELEGATE = "org.telegram.tgnet.RequestDelegate";
    private static final long RESALE_BUY_GUARD_TTL_MS = 6000;
    private static final long SELF_GIFTS_REFRESH_TTL_MS = 120000;
    private static final String SEND_GIFT_SHEET = "org.telegram.ui.Gifts.SendGiftSheet";
    private static final String STARS_CTRL = "org.telegram.ui.Stars.StarsController";
    private static final double STARS_PER_TON = 220.0d;
    private static final String STAR_GIFT_SHEET = "org.telegram.ui.Stars.StarGiftSheet";
    private static final String TABS_FACTORY = "org.telegram.ui.Gifts.GiftSheet$Tabs$Factory";
    private static final String TL_BOOL_TRUE = "org.telegram.tgnet.TLRPC$TL_boolTrue";
    private static final String TL_PEER_CHANNEL = "org.telegram.tgnet.TLRPC$TL_peerChannel";
    private static final String TL_PEER_USER = "org.telegram.tgnet.TLRPC$TL_peerUser";
    private static final String UC = "org.telegram.messenger.UserConfig";
    private static final String UTIL_CALLBACK = "org.telegram.messenger.Utilities$Callback";
    private volatile Method _asTabsMethod;
    private volatile Object _pickerAdapter;
    private volatile Object _tabCallbackProxy;
    private ArrayList<CharSequence> _tabLabels;
    private Identity identity;
    private volatile List<Inj> injected;
    private volatile long myId;
    private Notifier notifier;
    private Class<?> reqDelegateCls;
    private GiftReveal reveal;
    private Store store;
    private SyncClient sync;
    private static final String[] SAVED_ID_FIELDS = {"saved_id", "savedId", "savedID", "saved_gift_id", "savedGiftId", "savedStarGiftId", "msg_id", "msgId", "message_id", "messageId"};
    private static final String[] UNIQUE_ID_FIELDS = {"collectible_id", "unique_id", "gift_unique_id", "giftUniqueId"};
    private static final String[] NESTED_FIELDS = {"stargift", "stargifts", "order", "gifts"};
    private static final String[] ACTION_TOKENS = {"hide", "unhide", "pin", "unpin", "order", "reorder", "sort", "unsave", "remove", "visible", "show", "transfer", "convert", "upgrade"};
    private static final String[] PIN_FIELDS = {"pinned_to_top", "pinnedToTop", "pinned", "is_pinned", "isPinned"};
    private static final String[] HIDE_FIELDS = {"hidden", "is_hidden", "isHidden", "unsaved"};
    private static final String[] ORDER_FIELDS = {"order", "position", "sort", "sort_id", "sortId", "rank", "pinned_order", "pinnedOrder", "pinned_index", "pinnedIndex"};
    private static final String[] RECIPIENT_FIELDS = {"to_id", "toId", "to_peer", "toPeer", "recipient", "to_user", "toUser", "peer", "user_id", "userId"};
    private volatile boolean pickerVisualMode = false;
    private volatile boolean pickerWarnShown = false;
    private JSONObject[] entries = new JSONObject[0];
    private final List<XC_MethodHook.Unhook> unhooks = new ArrayList();
    long foreignSavedSeen = 0;
    long foreignWrapped = 0;
    long foreignInjectCalls = 0;
    long foreignInjected = 0;
    private final LinkedHashMap<Long, ForeignCache> foreignCache = new LinkedHashMap<Long, ForeignCache>(16, 0.75f, true) { // from class: com.eblannft.core.GiftHook.1
        @Override // java.util.LinkedHashMap
        protected boolean removeEldestEntry(Map.Entry<Long, ForeignCache> entry) {
            return size() > GiftHook.FOREIGN_CACHE_MAX;
        }
    };
    private final HashSet<Long> foreignPrepareInFlight = new HashSet<>();
    private final Object pinPersistLock = new Object();
    private boolean pinPersistQueued = false;
    private boolean pinPersistDirty = false;
    private final HashMap<String, Object> dzCache = new HashMap<>();
    long sendReqSeen = 0;
    long savedReqSeen = 0;
    long selfMatched = 0;
    long wrapped = 0;
    long injectCalls = 0;
    long injectedTotal = 0;
    long enriched = 0;
    long ownerSet = 0;
    long valueSet = 0;
    long maxInjectMs = 0;
    long totalInjectMs = 0;
    long wearReqSeen = 0;
    long wearApplied = 0;
    long wearCleared = 0;
    long lastWearCid = 0;
    long actionSeen = 0;
    long actionMatched = 0;
    long actionWrapped = 0;
    long actionFaked = 0;
    long pinApplied = 0;
    long giftsInvalidated = 0;
    long transferSeen = 0;
    long transferMatched = 0;
    long lastTransferTo = 0;
    String lastTransferDiag = "";
    long resellSeen = 0;
    long resellSet = 0;
    long resaleApplied = 0;
    String lastResellDiag = "";
    long buySeen = 0;
    long buyAdded = 0;
    long balGuardHits = 0;
    String lastBuyDiag = "";
    long pickerFills = 0;
    long tabsInjected = 0;
    long sendSeen = 0;
    long sendMatched = 0;
    long sendDelivered = 0;
    String lastSendDiag = "";
    private volatile long resaleBuyGuardMs = 0;
    long invalSeen = 0;
    long invalSkipped = 0;
    private long lastInvalAllowedMs = 0;
    private volatile boolean haveInjectedSelf = false;
    String lastReq = "";
    String lastError = "";
    String lastWearStatus = "";
    String lastActionReq = "";
    String lastActionStatus = "";
    String lastPinDiag = "";
    String lastInjectDiag = "";
    String lastActionName = "";
    String lastOrderDiag = "";
    private final Set<Long> ourSavedIds = new HashSet();
    private final Set<Long> ourUniqueIds = new HashSet();
    private final Set<String> ourSlugs = new HashSet();
    private volatile boolean ourIdsBuilt = false;
    private final Set<Long> giftFromUids = Collections.synchronizedSet(new HashSet());
    private final Set<Long> spamBarHidden = Collections.synchronizedSet(new HashSet());
    private final Set<Long> resolveTried = Collections.synchronizedSet(new HashSet());

    private long currentBuyDialogId() {
        Class<?> cls;
        Object call;
        Class[] clsArr = new Class[0];
        Object[] objArr = new Object[0];
        Object callStatic = Refl.callStatic("org.telegram.ui.LaunchActivity", "getLastFragment", clsArr, objArr);
        if (callStatic == null) {
            callStatic = Refl.callStatic("org.telegram.ui.LaunchActivity", "getSafeLastFragment", clsArr, objArr);
        }
        if (callStatic == null || (cls = Refl.cls("org.telegram.ui.ChatActivity")) == null || !cls.isInstance(callStatic) || (call = Refl.call(callStatic, "getDialogId", new Class[0], new Object[0])) == null || !(call instanceof Number)) {
            return 0L;
        }
        long longValue = ((Number) call).longValue();
        if (longValue == this.myId || longValue == 0) {
            return 0L;
        }
        return longValue;
    }

    private static final class ForeignCache {
        HashMap<String, Object> byB64;
        int giftCount;
        long recordVersion;
        String sig;
        List<Object> wrappers;

        private ForeignCache() {
            this.sig = "";
            this.recordVersion = 0L;
            this.giftCount = 0;
            this.wrappers = new ArrayList();
            this.byB64 = new HashMap<>();
        }
    }

    private static final class Inj {
        final JSONObject entry;
        final long giftId;
        final Object inner;
        final boolean unique;
        final Object wrapper;

        Inj(JSONObject jSONObject, Object obj, Object obj2, long j, boolean z) {
            this.entry = jSONObject;
            this.wrapper = obj;
            this.inner = obj2;
            this.giftId = j;
            this.unique = z;
        }
    }

    GiftHook(long j) {
        this.myId = j;
    }

    void bindWear(Identity identity, Store store, Notifier notifier) {
        this.identity = identity;
        this.store = store;
        this.notifier = notifier;
    }

    synchronized void switchAccount(long j, Store store) {
        this.myId = j;
        this.store = store;
        this.spamBarHidden.clear();
    }

    void bindSync(SyncClient syncClient) {
        this.sync = syncClient;
    }

    void bindReveal(GiftReveal giftReveal) {
        this.reveal = giftReveal;
    }

    void configure(JSONObject[] jSONObjectArr) {
        if (jSONObjectArr == null) {
            jSONObjectArr = new JSONObject[0];
        }
        this.entries = jSONObjectArr;
        this.injected = null;
        this.ourIdsBuilt = false;
        this.ourSavedIds.clear();
        this.ourUniqueIds.clear();
        this.ourSlugs.clear();
        this.giftFromUids.clear();
        for (JSONObject jSONObject : this.entries) {
            JSONObject optJSONObject = jSONObject.optJSONObject("identity_config");
            if (optJSONObject != null) {
                long optLong = optJSONObject.optLong("from_user_id", 0L);
                if (optLong > 0) {
                    this.giftFromUids.add(Long.valueOf(optLong));
                }
            }
        }
    }

    boolean hasGifts() {
        return this.entries.length > 0;
    }

    String describe() {
        return "myId=" + this.myId + " injectEntries=" + this.entries.length;
    }

    String poll() {
        long j;
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        String str11;
        long j2 = this.sendReqSeen;
        long j3 = this.savedReqSeen;
        long j4 = this.selfMatched;
        long j5 = this.wrapped;
        long j6 = this.injectCalls;
        long j7 = this.injectedTotal;
        long j8 = this.foreignSavedSeen;
        long j9 = this.foreignWrapped;
        long j10 = this.foreignInjectCalls;
        long j11 = this.foreignInjected;
        long j12 = this.enriched;
        long j13 = this.ownerSet;
        long j14 = this.valueSet;
        long j15 = this.maxInjectMs;
        long j16 = this.totalInjectMs;
        long j17 = this.wearReqSeen;
        long j18 = this.wearApplied;
        long j19 = this.wearCleared;
        long j20 = this.lastWearCid;
        long j21 = this.actionSeen;
        long j22 = this.actionMatched;
        long j23 = this.actionWrapped;
        long j24 = this.actionFaked;
        long j25 = this.pinApplied;
        long j26 = this.giftsInvalidated;
        long j27 = this.transferSeen;
        long j28 = this.transferMatched;
        long j29 = this.lastTransferTo;
        String str12 = this.lastTransferDiag.isEmpty() ? "" : " " + this.lastTransferDiag;
        long j30 = this.resellSeen;
        long j31 = this.resellSet;
        long j32 = this.resaleApplied;
        String str13 = this.lastResellDiag.isEmpty() ? "" : " " + this.lastResellDiag;
        long j33 = this.buySeen;
        long j34 = this.buyAdded;
        long j35 = this.balGuardHits;
        String str14 = this.lastBuyDiag.isEmpty() ? "" : " " + this.lastBuyDiag;
        String str15 = this.pickerVisualMode ? "eblanNFT" : "orig";
        long j36 = this.pickerFills;
        long j37 = this.tabsInjected;
        long j38 = this.sendSeen;
        long j39 = this.sendMatched;
        long j40 = this.sendDelivered;
        String str16 = this.lastSendDiag.isEmpty() ? "" : " " + this.lastSendDiag;
        long j41 = this.invalSeen;
        long j42 = this.invalSkipped;
        if (this.lastActionName.isEmpty()) {
            j = j7;
            str = "";
        } else {
            j = j7;
            str = " actName=" + this.lastActionName;
        }
        String str17 = this.lastActionReq.isEmpty() ? "" : " lastAction=" + this.lastActionReq;
        String str18 = this.lastActionStatus.isEmpty() ? "" : " " + this.lastActionStatus;
        Notifier notifier = this.notifier;
        long j43 = notifier == null ? -1L : notifier.refreshes;
        Notifier notifier2 = this.notifier;
        if (notifier2 == null || notifier2.lastError.isEmpty()) {
            str2 = str18;
            str3 = "";
        } else {
            str2 = str18;
            str3 = " refreshErr=" + this.notifier.lastError;
        }
        if (this.lastWearStatus.isEmpty()) {
            str4 = str3;
            str5 = "";
        } else {
            str4 = str3;
            str5 = " | " + this.lastWearStatus;
        }
        if (this.lastInjectDiag.isEmpty()) {
            str6 = str5;
            str7 = "";
        } else {
            str6 = str5;
            str7 = " | INJ " + this.lastInjectDiag;
        }
        if (this.lastPinDiag.isEmpty()) {
            str8 = str7;
            str9 = "";
        } else {
            str8 = str7;
            str9 = " | PIN " + this.lastPinDiag;
        }
        if (this.lastReq.isEmpty()) {
            str10 = str9;
            str11 = "";
        } else {
            str10 = str9;
            str11 = " | lastReq=" + this.lastReq;
        }
        return "sendReq=" + j2 + " savedReq=" + j3 + " self=" + j4 + " wrapped=" + j5 + " injectCalls=" + j6 + " inserted=" + j + " | FOREIGN[seen=" + j8 + " wrapped=" + j9 + " injCalls=" + j10 + " injected=" + j11 + "] | enriched=" + j12 + " ownerSet=" + j13 + " valueSet=" + j14 + " injMs[max=" + j15 + " total=" + j16 + "] | wearReq=" + j17 + " wearApplied=" + j18 + " wearCleared=" + j19 + " lastWearCid=" + j20 + " | actionSeen=" + j21 + " actionMatched=" + j22 + " actionWrapped=" + j23 + " actionFaked=" + j24 + " pinApplied=" + j25 + " ginval=" + j26 + " | XFER[seen=" + j27 + " matched=" + j28 + " lastTo=" + j29 + "]" + str12 + " | RESALE[seen=" + j30 + " set=" + j31 + " applied=" + j32 + "]" + str13 + " | BUY[seen=" + j33 + " added=" + j34 + " balGuard=" + j35 + "]" + str14 + " | SEND[mode=" + str15 + " fills=" + j36 + " tabs=" + j37 + " seen=" + j38 + " matched=" + j39 + " delivered=" + j40 + "]" + str16 + " | invalGuard[seen=" + j41 + " skipped=" + j42 + "]" + str + str17 + str2 + " refreshes=" + j43 + str4 + str6 + str8 + str10 + str11 + (this.lastError.isEmpty() ? "" : " | err=" + this.lastError);
    }

    String install() {
        try {
            Class<?> cls = Refl.cls(REQ_DELEGATE);
            this.reqDelegateCls = cls;
            if (cls == null) {
                return "no RequestDelegate";
            }
            Class<?> cls2 = Refl.cls(CONN);
            if (cls2 == null) {
                cls2 = Refl.cls(CONN_ALT);
            }
            if (cls2 == null) {
                return "no ConnectionsManager";
            }
            int i = 0;
            int i2 = 0;
            for (Method method : cls2.getMethods()) {
                if (method.getName().equals("sendRequest")) {
                    i++;
                    final int delegateIndex = delegateIndex(method.getParameterTypes());
                    if (delegateIndex >= 0) {
                        try {
                            this.unhooks.add(XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.GiftHook.2
                                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                                    try {
                                        GiftHook.this.onSend(methodHookParam, delegateIndex);
                                    } catch (Throwable th) {
                                        GiftHook.this.lastError = "before: " + Main.stringify(th);
                                    }
                                }
                            }));
                            i2++;
                        } catch (Throwable th) {
                            this.lastError = "hook: " + Main.stringify(th);
                        }
                    }
                }
            }
            return "cls=" + cls2.getSimpleName() + " sendReqMethods=" + i + " hooks=" + i2 + " | " + installInvalidateGuard() + " | " + installTransferHook() + " | " + installChatOpenHook() + " | " + installResellHook() + " | " + installBuyHook() + " | " + installBalanceGuardHook() + " | " + installGiftPickerHook() + " | " + installSendGiftHook() + " | " + installSendSheetHook();
        } catch (Throwable th2) {
            return "install FAIL: " + Main.stringify(th2);
        }
    }

    private String installInvalidateGuard() {
        Class<?> cls;
        try {
            Class<?> cls2 = Refl.cls(STARS_CTRL);
            if (cls2 == null) {
                return "invalGuard: no StarsController";
            }
            for (Method method : cls2.getDeclaredMethods()) {
                if (method.getName().equals("invalidateProfileGifts") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 1 && ((cls = method.getParameterTypes()[0]) == Long.TYPE || cls == Integer.TYPE || cls == Long.class || cls == Integer.class)) {
                    method.setAccessible(true);
                    this.unhooks.add(XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.GiftHook.3
                        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                            try {
                                GiftHook.this.maybeSkipInvalidate(methodHookParam);
                            } catch (Throwable th) {
                                GiftHook.this.lastError = "invalguard: " + Main.stringify(th);
                            }
                        }
                    }));
                    return "invalGuard=ok(" + cls.getSimpleName() + ")";
                }
            }
            return "invalGuard: method not found";
        } catch (Throwable th) {
            return "invalGuard FAIL: " + Main.stringify(th);
        }
    }

    private String installTransferHook() {
        Method method;
        try {
            Class<?> cls = Refl.cls(STAR_GIFT_SHEET);
            if (cls == null) {
                return "xferHook: no StarGiftSheet";
            }
            Method[] declaredMethods = cls.getDeclaredMethods();
            int length = declaredMethods.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    method = null;
                    break;
                }
                method = declaredMethods[i];
                if (method.getName().equals("doTransfer")) {
                    Class<?>[] parameterTypes = method.getParameterTypes();
                    if (parameterTypes.length >= 1) {
                        if (parameterTypes[0] == Long.TYPE || parameterTypes[0] == Long.class) {
                            break;
                        }
                    } else {
                        continue;
                    }
                }
                i++;
            }
            if (method == null) {
                return "xferHook: doTransfer not found";
            }
            method.setAccessible(true);
            this.unhooks.add(XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.GiftHook.4
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                    try {
                        GiftHook.this.interceptTransfer(methodHookParam);
                    } catch (Throwable th) {
                        GiftHook.this.lastError = "xferhook: " + Main.stringify(th);
                    }
                }
            }));
            return "xferHook=ok(" + method.getParameterTypes().length + "args)";
        } catch (Throwable th) {
            return "xferHook FAIL: " + Main.stringify(th);
        }
    }

    private String installResellHook() {
        try {
            Class<?> cls = Refl.cls(STARS_CTRL);
            if (cls == null) {
                return "resellHook: no StarsController";
            }
            int i = 0;
            for (Method method : cls.getDeclaredMethods()) {
                if (method.getName().equals("updateStarGiftPrice")) {
                    method.setAccessible(true);
                    this.unhooks.add(XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.GiftHook.5
                        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                            try {
                                GiftHook.this.interceptResell(methodHookParam);
                            } catch (Throwable th) {
                                GiftHook.this.lastError = "resellhook: " + Main.stringify(th);
                            }
                        }
                    }));
                    i++;
                }
            }
            return i > 0 ? "resellHook=ok(" + i + ")" : "resellHook: updateStarGiftPrice not found";
        } catch (Throwable th) {
            return "resellHook FAIL: " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x006a, code lost:
    
        if (r3.getClass().getSimpleName().toLowerCase().contains("ton") != false) goto L23;
     */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0095  */
    /* JADX WARN: Removed duplicated region for block: B:30:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void interceptResell(XC_MethodHook.MethodHookParam methodHookParam) {
        long j;
        Object[] objArr = methodHookParam.args;
        if (objArr == null || objArr.length < 2 || this.store == null) {
            return;
        }
        ensureOurIds();
        ArrayList arrayList = new ArrayList();
        addToken(objArr[0], arrayList);
        collectOrderedTokens(objArr[0], arrayList, 0);
        Iterator<Tok> it = arrayList.iterator();
        Inj inj = null;
        while (it.hasNext() && (inj = findInjByTok(it.next())) == null) {
        }
        Object obj = objArr[1];
        long j2 = 0;
        if (obj instanceof Number) {
            j = ((Number) obj).longValue();
        } else {
            if (obj != null) {
                j = Refl.getLong(obj, "amount");
            } else {
                j = 0;
            }
            if (inj != null || inj.entry == null) {
                if (applyChannelResale(objArr[0], arrayList, j2, j)) {
                    return;
                }
                methodHookParam.setResult((Object) null);
                runResellCallbacks(objArr);
                return;
            }
            this.resellSeen++;
            if (applyResaleUpdate(inj, j2, j)) {
                methodHookParam.setResult((Object) null);
                runResellCallbacks(objArr);
                return;
            }
            return;
        }
        j2 = j;
        j = 0;
        if (inj != null) {
        }
        if (applyChannelResale(objArr[0], arrayList, j2, j)) {
        }
    }

    private void runResellCallbacks(Object[] objArr) {
        for (int i = 2; i < objArr.length; i++) {
            Object obj = objArr[i];
            if (obj instanceof Runnable) {
                try {
                    ((Runnable) obj).run();
                    return;
                } catch (Throwable th) {
                    this.lastError = "resellcb: " + Main.stringify(th);
                    return;
                }
            }
        }
    }

    private boolean applyChannelResale(Object obj, List<Tok> list, final long j, final long j2) {
        JSONObject cachedRecord;
        JSONArray optJSONArray;
        Object obj2;
        long j3;
        int i;
        if (this.sync == null) {
            return false;
        }
        final long extractChannelSignedId = extractChannelSignedId(obj);
        long j4 = 0;
        if (extractChannelSignedId >= 0 || (cachedRecord = this.sync.getCachedRecord(extractChannelSignedId)) == null || (optJSONArray = cachedRecord.optJSONArray("gifts")) == null) {
            return false;
        }
        JSONObject jSONObject = null;
        int i2 = 0;
        while (i2 < optJSONArray.length() && jSONObject == null) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
            if (optJSONObject != null) {
                long optLong = optJSONObject.optLong("saved_id", j4);
                long optLong2 = optJSONObject.optLong("unique_id", j4);
                j3 = j4;
                String optString = optJSONObject.optString("slug", "");
                for (Tok tok : list) {
                    i = i2;
                    JSONObject jSONObject2 = optJSONObject;
                    if ((tok.savedId > j3 && (tok.savedId == optLong || tok.savedId == optLong2)) || ((tok.uniqueId > j3 && tok.uniqueId == optLong2) || (!tok.slug.isEmpty() && tok.slug.equals(optString)))) {
                        jSONObject = jSONObject2;
                        break;
                    }
                    i2 = i;
                    optJSONObject = jSONObject2;
                }
            } else {
                j3 = j4;
            }
            i = i2;
            i2 = i + 1;
            j4 = j3;
        }
        long j5 = j4;
        if (jSONObject == null) {
            return false;
        }
        this.resellSeen++;
        try {
            if (j <= j5 && j2 <= j5) {
                jSONObject.put("resale_config", new JSONObject());
            } else {
                JSONObject jSONObject3 = new JSONObject();
                if (j > j5) {
                    jSONObject3.put("stars", j);
                }
                if (j2 > j5) {
                    jSONObject3.put("nanoton", j2);
                    jSONObject3.put("ton_only", j <= j5);
                }
                jSONObject.put("resale_config", jSONObject3);
            }
            Object channelWrapperForEntry = channelWrapperForEntry(extractChannelSignedId, jSONObject);
            if (channelWrapperForEntry != null && (obj2 = Refl.get(channelWrapperForEntry, "gift")) != null) {
                applyResale(obj2, jSONObject);
            }
            this.resellSet++;
            final JSONObject jSONObject4 = jSONObject;
            Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.GiftHook.6
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        boolean mergeRemoteGift = GiftHook.this.sync.mergeRemoteGift(extractChannelSignedId, jSONObject4.toString());
                        synchronized (GiftHook.this.foreignCache) {
                            GiftHook.this.foreignCache.remove(Long.valueOf(extractChannelSignedId));
                        }
                        GiftHook.this.reloadProfileGifts(extractChannelSignedId);
                        GiftHook.this.lastResellDiag = "chResale[signed=" + extractChannelSignedId + " stars=" + j + " nton=" + j2 + " merge=" + mergeRemoteGift + "]";
                    } catch (Throwable th) {
                        GiftHook.this.lastError = "chResellBg: " + Main.stringify(th);
                    }
                }
            }, "eblannft-ch-resell");
            thread.setDaemon(true);
            thread.start();
            return true;
        } catch (Throwable th) {
            this.lastError = "chResellPatch: " + Main.stringify(th);
            return false;
        }
    }

    private long extractChannelSignedId(Object obj) {
        Object obj2;
        if (obj == null || (obj2 = Refl.get(obj, "peer")) == null) {
            return 0L;
        }
        long j = Refl.getLong(obj2, "channel_id");
        if (j > 0) {
            return -j;
        }
        long j2 = Refl.getLong(obj2, "chat_id");
        if (j2 > 0) {
            return -j2;
        }
        return 0L;
    }

    private Object channelWrapperForEntry(long j, JSONObject jSONObject) {
        Object obj;
        try {
            synchronized (this.foreignCache) {
                ForeignCache foreignCache = this.foreignCache.get(Long.valueOf(j));
                if (foreignCache == null) {
                    return null;
                }
                String optString = jSONObject.optString("b64", "");
                if (optString == null || optString.isEmpty()) {
                    optString = jSONObject.optString("payload_b64", "");
                }
                if (optString != null && !optString.isEmpty()) {
                    obj = foreignCache.byB64.get(optString);
                    return obj;
                }
                obj = null;
                return obj;
            }
        } catch (Throwable unused) {
            return null;
        }
    }

    private boolean applyResaleUpdate(Inj inj, final long j, final long j2) {
        Throwable th;
        GiftHook giftHook;
        JSONObject jSONObject = inj.entry;
        try {
            if (j <= 0 && j2 <= 0) {
                jSONObject.put("resale_config", new JSONObject());
            } else {
                try {
                    JSONObject jSONObject2 = new JSONObject();
                    if (j > 0) {
                        jSONObject2.put("stars", j);
                    }
                    if (j2 > 0) {
                        jSONObject2.put("nanoton", j2);
                        jSONObject2.put("ton_only", j <= 0);
                    }
                    jSONObject.put("resale_config", jSONObject2);
                } catch (Throwable th2) {
                    giftHook = this;
                    th = th2;
                    giftHook.lastError = "resellPatch: " + Main.stringify(th);
                    return false;
                }
            }
            applyResale(inj.inner, jSONObject);
            this.resellSet++;
            Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.GiftHook.7
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        String saveRoot = GiftHook.this.store.saveRoot("resale");
                        GiftHook.this.reloadSelfGifts();
                        GiftHook.this.lastResellDiag = "resale[stars=" + j + " nton=" + j2 + " " + saveRoot + "]";
                    } catch (Throwable th3) {
                        GiftHook.this.lastError = "resellBg: " + Main.stringify(th3);
                    }
                }
            }, "eblannft-resell");
            thread.setDaemon(true);
            thread.start();
            return true;
        } catch (Throwable th3) {
            th = th3;
            giftHook = this;
        }
    }

    private String installBuyHook() {
        try {
            Class<?> cls = Refl.cls(STARS_CTRL);
            if (cls == null) {
                return "buyHook: no StarsController";
            }
            int i = 0;
            for (Method method : cls.getDeclaredMethods()) {
                if (method.getName().equals("buyResellingGift")) {
                    method.setAccessible(true);
                    this.unhooks.add(XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.GiftHook.8
                        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                            try {
                                GiftHook.this.interceptBuy(methodHookParam);
                            } catch (Throwable th) {
                                GiftHook.this.lastError = "buyhook: " + Main.stringify(th);
                            }
                        }
                    }));
                    i++;
                }
            }
            return i > 0 ? "buyHook=ok(" + i + ")" : "buyHook: buyResellingGift not found";
        } catch (Throwable th) {
            return "buyHook FAIL: " + Main.stringify(th);
        }
    }

    private String installBalanceGuardHook() {
        try {
            Class<?> cls = Refl.cls(STARS_CTRL);
            if (cls == null) {
                return "balGuard: no StarsController";
            }
            int i = 0;
            for (Method method : cls.getDeclaredMethods()) {
                if (method.getName().equals("balanceAvailable") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 0 && method.getReturnType() == Boolean.TYPE) {
                    method.setAccessible(true);
                    this.unhooks.add(XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.GiftHook.9
                        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                            try {
                                if (GiftHook.this.resaleBuyGuardActive()) {
                                    methodHookParam.setResult(Boolean.FALSE);
                                    GiftHook.this.balGuardHits++;
                                }
                            } catch (Throwable th) {
                                GiftHook.this.lastError = "balguard: " + Main.stringify(th);
                            }
                        }
                    }));
                    i++;
                }
            }
            return i > 0 ? "balGuard=ok(" + i + ")" : "balGuard: balanceAvailable not found";
        } catch (Throwable th) {
            return "balGuard FAIL: " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean resaleBuyGuardActive() {
        long j = this.resaleBuyGuardMs;
        return j > 0 && System.currentTimeMillis() - j < RESALE_BUY_GUARD_TTL_MS;
    }

    private void maybeArmResaleBuyGuard(Object obj) {
        try {
            Object obj2 = Refl.get(obj, "invoice");
            if (obj2 == null) {
                return;
            }
            String simpleName = obj2.getClass().getSimpleName();
            if (!simpleName.contains("StarGiftResale") && (!simpleName.contains("StarGift") || !simpleName.contains("Resale"))) {
                return;
            }
            this.resaleBuyGuardMs = System.currentTimeMillis();
            this.lastBuyDiag = "guard armed (resale form)";
        } catch (Throwable th) {
            this.lastError = "armguard: " + Main.stringify(th);
        }
    }

    private String installGiftPickerHook() {
        Method method;
        try {
            Class<?> cls = Refl.cls(GIFT_SHEET);
            if (cls == null) {
                return "pickerHook: no GiftSheet";
            }
            Method[] declaredMethods = cls.getDeclaredMethods();
            int length = declaredMethods.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    method = null;
                    break;
                }
                method = declaredMethods[i];
                if (method.getName().equals("fillItems") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 2 && method.getParameterTypes()[0] == ArrayList.class) {
                    break;
                }
                i++;
            }
            if (method == null) {
                return "pickerHook: fillItems not found";
            }
            method.setAccessible(true);
            this.unhooks.add(XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.GiftHook.10
                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                    try {
                        GiftHook.this.injectModeTabs(methodHookParam);
                    } catch (Throwable th) {
                        GiftHook.this.lastError = "pickerfill: " + Main.stringify(th);
                    }
                }
            }));
            return "pickerHook=ok";
        } catch (Throwable th) {
            return "pickerHook FAIL: " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void injectModeTabs(XC_MethodHook.MethodHookParam methodHookParam) {
        Store store;
        Object[] objArr = methodHookParam.args;
        if (objArr == null || objArr.length < 1) {
            return;
        }
        Object obj = objArr[0];
        if (obj instanceof List) {
            List list = (List) obj;
            this._pickerAdapter = objArr.length >= 2 ? objArr[1] : null;
            this.pickerFills++;
            int size = list.size();
            int i = -1;
            for (int i2 = 0; i2 < size; i2++) {
                Object obj2 = list.get(i2);
                if (obj2 != null) {
                    if (Refl.getLong(obj2, "id") == 1700949102) {
                        return;
                    }
                    if (i < 0) {
                        Object obj3 = Refl.get(obj2, "object");
                        if (obj3 instanceof List) {
                            List list2 = (List) obj3;
                            if (!list2.isEmpty() && (list2.get(0) instanceof CharSequence)) {
                                i = i2;
                            }
                        }
                    }
                }
            }
            Object tabCallback = tabCallback();
            if (tabCallback == null) {
                this.lastSendDiag = "picker: no callback cls";
                return;
            }
            Object buildTabsUItem = buildTabsUItem(tabLabels(), !this.pickerVisualMode ? 1 : 0, tabCallback);
            if (buildTabsUItem == null) {
                this.lastSendDiag = "picker: asTabs failed";
                return;
            }
            if (i >= 0) {
                list.add(i, buildTabsUItem);
            } else {
                list.add(Math.min(1, list.size()), buildTabsUItem);
            }
            this.tabsInjected++;
            if (this.pickerWarnShown || (store = this.store) == null || store.isPickerWarnShown()) {
                return;
            }
            this.pickerWarnShown = true;
            this.store.markPickerWarnShown();
            showPickerWarning();
        }
    }

    private void showPickerWarning() {
        postUi(new Runnable() { // from class: com.eblannft.core.GiftHook.11
            /* JADX WARN: Removed duplicated region for block: B:64:? A[RETURN, SYNTHETIC] */
            /* JADX WARN: Removed duplicated region for block: B:7:0x001a A[EXC_TOP_SPLITTER, SYNTHETIC] */
            @Override // java.lang.Runnable
            /*
                Code decompiled incorrectly, please refer to instructions dump.
            */
            public void run() {
                Object obj;
                Object obj2;
                Class<?> cls;
                try {
                    cls = Refl.cls("org.telegram.ui.LaunchActivity");
                } catch (Throwable unused) {
                }
                if (cls != null) {
                    obj = cls.getField("instance").get(null);
                    if (obj != null) {
                        return;
                    }
                    try {
                        Class<?> cls2 = Refl.cls("org.telegram.ui.ActionBar.AlertDialog$Builder");
                        if (cls2 == null) {
                            return;
                        }
                        Constructor<?>[] constructors = cls2.getConstructors();
                        int length = constructors.length;
                        int i = 0;
                        while (true) {
                            if (i >= length) {
                                obj2 = null;
                                break;
                            }
                            Constructor<?> constructor = constructors[i];
                            Class<?>[] parameterTypes = constructor.getParameterTypes();
                            if (parameterTypes.length >= 1 && parameterTypes[0].isInstance(obj)) {
                                Object[] objArr = new Object[parameterTypes.length];
                                objArr[0] = obj;
                                try {
                                    constructor.setAccessible(true);
                                    obj2 = constructor.newInstance(objArr);
                                    break;
                                } catch (Throwable unused2) {
                                    continue;
                                }
                            }
                            i++;
                        }
                        if (obj2 == null) {
                            return;
                        }
                        try {
                            cls2.getMethod("setTitle", CharSequence.class).invoke(obj2, "Как списываются звёзды ⭐");
                        } catch (Throwable unused3) {
                        }
                        try {
                            cls2.getMethod("setMessage", CharSequence.class).invoke(obj2, "Звёзды спишутся ТОЛЬКО если:\n\n• покупаешь обычный подарок самому себе за звёзды, которые у тебя есть;\n• покупаешь через вкладку «Оригинал».\n\nА если покупаешь или отправляешь через вкладку «eblanNFT» другим людям или каналам — НИЧЕГО не спишется. Всё визуально и бесплатно.");
                        } catch (Throwable unused4) {
                        }
                        Method[] methods = cls2.getMethods();
                        int length2 = methods.length;
                        int i2 = 0;
                        while (true) {
                            if (i2 >= length2) {
                                break;
                            }
                            Method method = methods[i2];
                            if (method.getName().equals("setPositiveButton") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 2 && method.getParameterTypes()[0] == CharSequence.class) {
                                try {
                                    method.invoke(obj2, "Понятно", null);
                                    break;
                                } catch (Throwable unused5) {
                                }
                            } else {
                                i2++;
                            }
                        }
                        cls2.getMethod("show", new Class[0]).invoke(obj2, new Object[0]);
                        return;
                    } catch (Throwable th) {
                        GiftHook.this.lastError = "pickerWarn: " + Main.stringify(th);
                        return;
                    }
                }
                obj = null;
                if (obj != null) {
                }
            }
        }, 400L);
    }

    private ArrayList<CharSequence> tabLabels() {
        ArrayList<CharSequence> arrayList = this._tabLabels;
        if (arrayList != null) {
            return arrayList;
        }
        ArrayList<CharSequence> arrayList2 = new ArrayList<>();
        arrayList2.add("eblanNFT");
        arrayList2.add("Оригинал");
        this._tabLabels = arrayList2;
        return arrayList2;
    }

    private Object tabCallback() {
        Object obj = this._tabCallbackProxy;
        if (obj != null) {
            return obj;
        }
        try {
            Class<?> cls = Refl.cls(UTIL_CALLBACK);
            if (cls == null) {
                return null;
            }
            Object newProxyInstance = Proxy.newProxyInstance(cls.getClassLoader(), new Class[]{cls}, new InvocationHandler() { // from class: com.eblannft.core.GiftHook.12
                @Override // java.lang.reflect.InvocationHandler
                public Object invoke(Object obj2, Method method, Object[] objArr) {
                    try {
                        if (!method.getName().equals("run") || objArr == null) {
                            return null;
                        }
                        boolean z = true;
                        if (objArr.length != 1) {
                            return null;
                        }
                        Object obj3 = objArr[0];
                        if (!(obj3 instanceof Number)) {
                            return null;
                        }
                        GiftHook giftHook = GiftHook.this;
                        if (((Number) obj3).intValue() != 0) {
                            z = false;
                        }
                        giftHook.pickerVisualMode = z;
                        GiftHook giftHook2 = GiftHook.this;
                        giftHook2.lastSendDiag = "mode -> ".concat(giftHook2.pickerVisualMode ? "eblanNFT" : "orig");
                        GiftHook giftHook3 = GiftHook.this;
                        giftHook3.rebuildPicker(giftHook3._pickerAdapter);
                        return null;
                    } catch (Throwable th) {
                        GiftHook.this.lastError = "tabcb: " + Main.stringify(th);
                        return null;
                    }
                }
            });
            this._tabCallbackProxy = newProxyInstance;
            return newProxyInstance;
        } catch (Throwable th) {
            this.lastError = "tabcbBuild: " + Main.stringify(th);
            return null;
        }
    }

    private Object buildTabsUItem(ArrayList<CharSequence> arrayList, int i, Object obj) {
        try {
            Method method = this._asTabsMethod;
            if (method == null) {
                Class<?> cls = Refl.cls(TABS_FACTORY);
                if (cls == null) {
                    return null;
                }
                Method[] declaredMethods = cls.getDeclaredMethods();
                int length = declaredMethods.length;
                int i2 = 0;
                while (true) {
                    if (i2 >= length) {
                        break;
                    }
                    Method method2 = declaredMethods[i2];
                    if (method2.getName().equals("asTabs") && GiftCodec$$ExternalSyntheticBackport0.m(method2) == 4) {
                        method = method2;
                        break;
                    }
                    i2++;
                }
                if (method == null) {
                    return null;
                }
                method.setAccessible(true);
                this._asTabsMethod = method;
            }
            return method.invoke(null, Integer.valueOf(EBLANNFT_TAB_GROUP_ID), arrayList, Integer.valueOf(i), obj);
        } catch (Throwable th) {
            this.lastError = "asTabs: " + Main.stringify(th);
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void rebuildPicker(final Object obj) {
        if (obj == null) {
            return;
        }
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.GiftHook.13
            @Override // java.lang.Runnable
            public void run() {
                try {
                    Refl.call(obj, "update", new Class[]{Boolean.TYPE}, new Object[]{Boolean.TRUE});
                } catch (Throwable th) {
                    GiftHook.this.lastError = "rebuild: " + Main.stringify(th);
                }
            }
        };
        try {
            if (Refl.cls(AU) != null) {
                Refl.callStatic(AU, "runOnUIThread", new Class[]{Runnable.class}, new Object[]{runnable});
            } else {
                runnable.run();
            }
        } catch (Throwable th) {
            this.lastError = "rebuildDispatch: " + Main.stringify(th);
        }
    }

    private String installSendGiftHook() {
        try {
            Class<?> cls = Refl.cls(STARS_CTRL);
            if (cls == null) {
                return "sendHook: no StarsController";
            }
            int i = 0;
            for (Method method : cls.getDeclaredMethods()) {
                if (method.getName().equals("buyStarGift")) {
                    method.setAccessible(true);
                    this.unhooks.add(XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.GiftHook.14
                        protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                            try {
                                GiftHook.this.interceptSendGift(methodHookParam);
                            } catch (Throwable th) {
                                GiftHook.this.lastError = "sendhook: " + Main.stringify(th);
                            }
                        }
                    }));
                    i++;
                }
            }
            return i > 0 ? "sendHook=ok(" + i + ")" : "sendHook: buyStarGift not found";
        } catch (Throwable th) {
            return "sendHook FAIL: " + Main.stringify(th);
        }
    }

    private String installSendSheetHook() {
        Method method;
        try {
            Class<?> cls = Refl.cls(SEND_GIFT_SHEET);
            if (cls == null) {
                return "sendSheet: no SendGiftSheet";
            }
            Method[] declaredMethods = cls.getDeclaredMethods();
            int length = declaredMethods.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    method = null;
                    break;
                }
                method = declaredMethods[i];
                if (method.getName().equals("buyStarGift") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 0) {
                    break;
                }
                i++;
            }
            if (method == null) {
                return "sendSheet: buyStarGift() not found";
            }
            method.setAccessible(true);
            this.unhooks.add(XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.GiftHook.15
                protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                    try {
                        GiftHook.this.interceptSendSheet(methodHookParam);
                    } catch (Throwable th) {
                        GiftHook.this.lastError = "sendsheet: " + Main.stringify(th);
                    }
                }
            }));
            return "sendSheet=ok";
        } catch (Throwable th) {
            return "sendSheet FAIL: " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void interceptSendSheet(XC_MethodHook.MethodHookParam methodHookParam) {
        final Object obj;
        long j;
        Object obj2;
        String serializeUniqueGift;
        String myDisplayName;
        final long j2;
        final String str;
        final String str2;
        Object obj3;
        Object obj4;
        if (!this.pickerVisualMode || (obj = methodHookParam.thisObject) == null || this.store == null || this.sync == null) {
            return;
        }
        Object obj5 = Refl.get(obj, "starGift");
        if (obj5 == null) {
            this.lastSendDiag = "sheet: no starGift";
            return;
        }
        long j3 = Refl.getLong(obj, "dialogId");
        if (j3 == 0 || j3 == this.myId) {
            this.lastSendDiag = "sheet: bad dialogId=" + j3;
            return;
        }
        boolean equals = Boolean.TRUE.equals(Refl.get(obj, "anonymous"));
        this.sendSeen++;
        try {
            j = 1;
        } catch (Throwable unused) {
            j = 1;
        }
        try {
            Method declaredMethod = obj.getClass().getDeclaredMethod("getMessage", new Class[0]);
            declaredMethod.setAccessible(true);
            obj2 = declaredMethod.invoke(obj, new Object[0]);
        } catch (Throwable unused2) {
            obj2 = null;
            if (obj2 == null) {
                obj2 = Refl.get(obj4, "message");
            }
            String str3 = "";
            if (obj2 != null) {
            }
            final boolean isUnique = isUnique(obj5);
            serializeUniqueGift = GiftCodec.serializeUniqueGift(obj5);
            if (serializeUniqueGift != null) {
            }
            this.lastSendDiag = "sheet SER-FAIL (" + GiftCodec.lastError + ")";
            return;
        }
        if (obj2 == null && (obj4 = Refl.get(obj, "action")) != null) {
            obj2 = Refl.get(obj4, "message");
        }
        String str32 = "";
        String obj6 = (obj2 != null || (obj3 = Refl.get(obj2, "text")) == null) ? "" : obj3.toString();
        final boolean isUnique2 = isUnique(obj5);
        serializeUniqueGift = GiftCodec.serializeUniqueGift(obj5);
        if (serializeUniqueGift != null || serializeUniqueGift.isEmpty()) {
            this.lastSendDiag = "sheet SER-FAIL (" + GiftCodec.lastError + ")";
            return;
        }
        this.sendMatched += j;
        methodHookParam.setResult((Object) null);
        boolean z = j3 < 0;
        postUi(new Runnable() { // from class: com.eblannft.core.GiftHook.16
            @Override // java.lang.Runnable
            public void run() {
                try {
                    Object obj7 = Refl.get(obj, "closeParentSheet");
                    if (obj7 instanceof Runnable) {
                        ((Runnable) obj7).run();
                    }
                } catch (Throwable unused3) {
                }
                try {
                    Refl.call(obj, "dismiss", new Class[0], new Object[0]);
                } catch (Throwable unused4) {
                }
            }
        }, 0L);
        if (equals) {
            myDisplayName = "";
        } else {
            myDisplayName = myDisplayName();
        }
        final String strOf = strOf(Refl.get(obj5, "title"));
        if (this.reveal == null || z) {
            j2 = j3;
            str = obj6;
            str2 = serializeUniqueGift;
        } else {
            j2 = j3;
            str = obj6;
            str2 = serializeUniqueGift;
            postUi(new Runnable() { // from class: com.eblannft.core.GiftHook.17
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        GiftHook.this.reveal.showSent(str2, j2, str, true, true);
                    } catch (Throwable th) {
                        GiftHook.this.lastError = "sheetReveal: " + Main.stringify(th);
                    }
                }
            }, 360L);
        }
        final String str4 = myDisplayName;
        final String str5 = str;
        final long j4 = j2;
        Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.GiftHook.18
            @Override // java.lang.Runnable
            public void run() {
                try {
                    GiftHook.this.sendGiftDeliver(str2, strOf, str4, j4, str5, isUnique2);
                } catch (Throwable th) {
                    GiftHook.this.lastError = "sheetDeliverBg: " + Main.stringify(th);
                }
            }
        }, "eblannft-send-gift");
        thread.setDaemon(true);
        thread.start();
        if (z) {
            str32 = "(channel)";
        }
        this.lastSendDiag = "sheet SEND to=" + j4 + str32 + " unique=" + isUnique2 + " comment=" + (str5.isEmpty() ? "-" : "y");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void interceptSendGift(XC_MethodHook.MethodHookParam methodHookParam) {
        final Object[] objArr;
        long j;
        long j2;
        long j3;
        boolean z;
        String str;
        final long j4;
        final String str2;
        final String str3;
        if (!this.pickerVisualMode || (objArr = methodHookParam.args) == null || objArr.length == 0 || this.store == null || this.sync == null) {
            return;
        }
        long j5 = 1;
        this.sendSeen++;
        final Object obj = null;
        for (Object obj2 : objArr) {
            if (obj2 != null) {
                String lowerCase = obj2.getClass().getSimpleName().toLowerCase();
                if (obj == null && lowerCase.contains("stargift") && !lowerCase.contains("paymentform") && !lowerCase.contains("invoice") && !lowerCase.contains("inputsaved")) {
                    obj = obj2;
                }
            }
        }
        int length = objArr.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                j = 0;
                break;
            }
            Object obj3 = objArr[i];
            if (obj3 instanceof Long) {
                j = ((Long) obj3).longValue();
                if (j != 0 && j != this.myId) {
                    break;
                }
            }
            i++;
        }
        if (j == 0) {
            int length2 = objArr.length;
            int i2 = 0;
            while (i2 < length2) {
                Object obj4 = objArr[i2];
                if ((obj4 instanceof Number) && !(obj4 instanceof Boolean)) {
                    long longValue = ((Number) obj4).longValue();
                    if (longValue > 100000 || longValue < -100) {
                        j2 = j5;
                        if (longValue != this.myId) {
                            j3 = longValue;
                            break;
                        } else {
                            i2++;
                            j5 = j2;
                        }
                    }
                }
                j2 = j5;
                i2++;
                j5 = j2;
            }
        }
        j2 = j5;
        j3 = j;
        int length3 = objArr.length;
        int i3 = 0;
        while (true) {
            if (i3 >= length3) {
                z = false;
                break;
            }
            Object obj5 = objArr[i3];
            if ((obj5 instanceof Boolean) && ((Boolean) obj5).booleanValue()) {
                z = true;
                break;
            }
            i3++;
        }
        int length4 = objArr.length;
        int i4 = 0;
        while (true) {
            if (i4 >= length4) {
                break;
            }
            Object obj6 = objArr[i4];
            if (obj6 == null || obj6 == obj || !obj6.getClass().getSimpleName().toLowerCase().contains("textwithentities")) {
                i4++;
            } else {
                Object obj7 = Refl.get(obj6, "text");
                if (obj7 != null) {
                    str = obj7.toString();
                }
            }
        }
        str = "";
        String argTypeList = argTypeList(objArr);
        if (obj == null || j3 == 0) {
            this.lastSendDiag = "send NOMATCH args=" + argTypeList;
            return;
        }
        boolean z2 = j3 < 0;
        final boolean isUnique = isUnique(obj);
        final String strOf = strOf(Refl.get(obj, "title"));
        String serializeUniqueGift = GiftCodec.serializeUniqueGift(obj);
        if (serializeUniqueGift == null || serializeUniqueGift.isEmpty()) {
            this.lastSendDiag = "send SER-FAIL to=" + j3 + " (" + GiftCodec.lastError + ")";
            return;
        }
        this.sendMatched += j2;
        methodHookParam.setResult((Object) null);
        String myDisplayName = z ? "" : myDisplayName();
        postUi(new Runnable() { // from class: com.eblannft.core.GiftHook.19
            @Override // java.lang.Runnable
            public void run() {
                for (Object obj8 : objArr) {
                    if (GiftHook.this.isCallback2(obj8)) {
                        GiftHook.this.runCallback2(obj8, Boolean.TRUE, null);
                        return;
                    } else {
                        if (obj8 != null && obj8 != obj && GiftHook.this.isCallback1(obj8)) {
                            GiftHook.this.invokeCallbackSuccess(obj8);
                            return;
                        }
                    }
                }
            }
        }, 0L);
        if (this.reveal == null || z2) {
            j4 = j3;
            str2 = str;
            str3 = serializeUniqueGift;
        } else {
            j4 = j3;
            str2 = str;
            str3 = serializeUniqueGift;
            postUi(new Runnable() { // from class: com.eblannft.core.GiftHook.20
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        GiftHook.this.reveal.showSent(str3, j4, str2, true, true);
                    } catch (Throwable th) {
                        GiftHook.this.lastError = "sendReveal: " + Main.stringify(th);
                    }
                }
            }, 340L);
        }
        final String str4 = str2;
        final long j6 = j4;
        final String str5 = myDisplayName;
        Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.GiftHook.21
            @Override // java.lang.Runnable
            public void run() {
                try {
                    GiftHook.this.sendGiftDeliver(str3, strOf, str5, j6, str4, isUnique);
                } catch (Throwable th) {
                    GiftHook.this.lastError = "sendDeliverBg: " + Main.stringify(th);
                }
            }
        }, "eblannft-send-gift");
        thread.setDaemon(true);
        thread.start();
    }

    private void postUi(Runnable runnable, long j) {
        try {
            try {
                if (Refl.cls(AU) == null) {
                    runnable.run();
                } else if (j <= 0) {
                    Refl.callStatic(AU, "runOnUIThread", new Class[]{Runnable.class}, new Object[]{runnable});
                } else {
                    Refl.callStatic(AU, "runOnUIThread", new Class[]{Runnable.class, Long.TYPE}, new Object[]{runnable, Long.valueOf(j)});
                }
            } catch (Throwable unused) {
            }
        } catch (Throwable unused2) {
            runnable.run();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:11:0x0044  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x0082 A[Catch: all -> 0x0180, TryCatch #0 {all -> 0x0180, blocks: (B:3:0x0016, B:5:0x0027, B:9:0x0033, B:12:0x0049, B:14:0x0058, B:16:0x0062, B:18:0x006d, B:20:0x0073, B:22:0x0082, B:23:0x0087, B:25:0x0092, B:28:0x0099, B:29:0x009d), top: B:2:0x0016 }] */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00bb  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x0139 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0144  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0134  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0047  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void sendGiftDeliver(String str, String str2, String str3, long j, String str4, boolean z) {
        String str5;
        long j2;
        boolean mergeRemoteGift;
        int i;
        int i2;
        boolean z2;
        String myUsername;
        String str6 = str3;
        long randomLibId = randomLibId();
        long currentTimeMillis = System.currentTimeMillis() / 1000;
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("b64", str);
            jSONObject.put("inject", true);
            if (str2 != null && !str2.isEmpty()) {
                str5 = str2;
                jSONObject.put("title", str5);
                jSONObject.put("unique_id", randomLibId);
                jSONObject.put("saved_id", randomLibId);
                jSONObject.put("gift_kind", !z ? "sent_nft" : "sent_regular");
                jSONObject.put("created_at", currentTimeMillis);
                jSONObject.put("custom_date_ts", currentTimeMillis);
                if (str4 != null && !str4.trim().isEmpty()) {
                    jSONObject.put("custom_comment", str4.trim());
                }
                if (str6 != null && !str6.isEmpty()) {
                    jSONObject.put("custom_from_name", str6);
                    myUsername = myUsername();
                    if (!myUsername.isEmpty()) {
                        jSONObject.put("custom_from_username", myUsername);
                    }
                }
                JSONObject jSONObject2 = new JSONObject();
                if (str6 != null && !str6.isEmpty()) {
                    j2 = this.myId;
                    jSONObject2.put("from_user_id", j2);
                    jSONObject2.put("to_user_id", 0);
                    jSONObject.put("identity_config", jSONObject2);
                    mergeRemoteGift = this.sync.mergeRemoteGift(j, jSONObject.toString());
                    String str7 = "";
                    i = (j > 0L ? 1 : (j == 0L ? 0 : -1));
                    if (i <= 0) {
                        String str8 = this.myId + ":" + j + ":" + currentTimeMillis + ":" + randomLibId;
                        try {
                            JSONObject jSONObject3 = new JSONObject();
                            jSONObject3.put("event_id", str8);
                            i2 = i;
                            try {
                                jSONObject3.put("sender_id", this.myId);
                                jSONObject3.put("receiver_id", j);
                                if (str6 == null) {
                                    str6 = "";
                                }
                                jSONObject3.put("sender_name", str6);
                                jSONObject3.put("date", currentTimeMillis);
                                jSONObject3.put("gift", jSONObject);
                                z2 = this.sync.pushTransfer(j, jSONObject3.toString());
                            } catch (Throwable th) {
                                th = th;
                                this.lastError = "sendXfer: " + Main.stringify(th);
                                z2 = false;
                                if (!mergeRemoteGift) {
                                }
                                this.sendDelivered++;
                                if (i2 < 0) {
                                }
                                this.lastSendDiag = "send[to=" + j + str7 + " id=" + randomLibId + " merged=" + mergeRemoteGift + " inbox=" + z2 + "]";
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            i2 = i;
                        }
                        if (!mergeRemoteGift || z2) {
                            this.sendDelivered++;
                        }
                        if (i2 < 0) {
                            str7 = "(channel)";
                        }
                        this.lastSendDiag = "send[to=" + j + str7 + " id=" + randomLibId + " merged=" + mergeRemoteGift + " inbox=" + z2 + "]";
                    }
                    i2 = i;
                    z2 = false;
                    if (!mergeRemoteGift) {
                    }
                    this.sendDelivered++;
                    if (i2 < 0) {
                    }
                    this.lastSendDiag = "send[to=" + j + str7 + " id=" + randomLibId + " merged=" + mergeRemoteGift + " inbox=" + z2 + "]";
                }
                j2 = 0;
                jSONObject2.put("from_user_id", j2);
                jSONObject2.put("to_user_id", 0);
                jSONObject.put("identity_config", jSONObject2);
                mergeRemoteGift = this.sync.mergeRemoteGift(j, jSONObject.toString());
                String str72 = "";
                i = (j > 0L ? 1 : (j == 0L ? 0 : -1));
                if (i <= 0) {
                }
                z2 = false;
                if (!mergeRemoteGift) {
                }
                this.sendDelivered++;
                if (i2 < 0) {
                }
                this.lastSendDiag = "send[to=" + j + str72 + " id=" + randomLibId + " merged=" + mergeRemoteGift + " inbox=" + z2 + "]";
            }
            str5 = "Gift";
            jSONObject.put("title", str5);
            jSONObject.put("unique_id", randomLibId);
            jSONObject.put("saved_id", randomLibId);
            jSONObject.put("gift_kind", !z ? "sent_nft" : "sent_regular");
            jSONObject.put("created_at", currentTimeMillis);
            jSONObject.put("custom_date_ts", currentTimeMillis);
            if (str4 != null) {
                jSONObject.put("custom_comment", str4.trim());
            }
            if (str6 != null) {
                jSONObject.put("custom_from_name", str6);
                myUsername = myUsername();
                if (!myUsername.isEmpty()) {
                }
            }
            JSONObject jSONObject22 = new JSONObject();
            if (str6 != null) {
                j2 = this.myId;
                jSONObject22.put("from_user_id", j2);
                jSONObject22.put("to_user_id", 0);
                jSONObject.put("identity_config", jSONObject22);
                mergeRemoteGift = this.sync.mergeRemoteGift(j, jSONObject.toString());
                String str722 = "";
                i = (j > 0L ? 1 : (j == 0L ? 0 : -1));
                if (i <= 0) {
                }
                z2 = false;
                if (!mergeRemoteGift) {
                }
                this.sendDelivered++;
                if (i2 < 0) {
                }
                this.lastSendDiag = "send[to=" + j + str722 + " id=" + randomLibId + " merged=" + mergeRemoteGift + " inbox=" + z2 + "]";
            }
            j2 = 0;
            jSONObject22.put("from_user_id", j2);
            jSONObject22.put("to_user_id", 0);
            jSONObject.put("identity_config", jSONObject22);
            mergeRemoteGift = this.sync.mergeRemoteGift(j, jSONObject.toString());
            String str7222 = "";
            i = (j > 0L ? 1 : (j == 0L ? 0 : -1));
            if (i <= 0) {
            }
            z2 = false;
            if (!mergeRemoteGift) {
            }
            this.sendDelivered++;
            if (i2 < 0) {
            }
            this.lastSendDiag = "send[to=" + j + str7222 + " id=" + randomLibId + " merged=" + mergeRemoteGift + " inbox=" + z2 + "]";
        } catch (Throwable th3) {
            this.lastSendDiag = "send entry FAIL: " + Main.stringify(th3);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isCallback1(Object obj) {
        if (obj == null) {
            return false;
        }
        for (Method method : obj.getClass().getMethods()) {
            if (method.getName().equals("run") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 1) {
                return true;
            }
        }
        return false;
    }

    private static String argTypeList(Object[] objArr) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < objArr.length; i++) {
            if (i > 0) {
                sb.append(',');
            }
            Object obj = objArr[i];
            sb.append(obj == null ? "null" : obj.getClass().getSimpleName());
        }
        return sb.append(']').toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void interceptBuy(XC_MethodHook.MethodHookParam methodHookParam) {
        long currentBuyDialogId;
        Object[] objArr = methodHookParam.args;
        if (objArr == null || objArr.length < 2 || this.store == null) {
            return;
        }
        this.resaleBuyGuardMs = 0L;
        Object obj = objArr[1];
        if (obj == null || !isUnique(obj)) {
            return;
        }
        this.buySeen++;
        final long j = Refl.getLong(obj, "gift_id");
        final long j2 = Refl.getLong(obj, "num");
        final String strOf = strOf(Refl.get(obj, "slug"));
        String strOf2 = strOf(Refl.get(obj, "title"));
        if (strOf2.isEmpty()) {
            strOf2 = strOf.isEmpty() ? "NFT" : strOf;
        }
        final long extractFormPrice = extractFormPrice(objArr[0], obj);
        int i = 0;
        while (true) {
            if (i >= objArr.length) {
                currentBuyDialogId = currentBuyDialogId();
                break;
            }
            Object obj2 = objArr[i];
            if (obj2 instanceof Long) {
                currentBuyDialogId = ((Long) obj2).longValue();
                if (currentBuyDialogId != 0 && currentBuyDialogId != this.myId) {
                    break;
                }
            }
            i++;
        }
        final boolean z = (currentBuyDialogId == 0 || currentBuyDialogId == this.myId || this.sync == null) ? false : true;
        final String serializeUniqueGift = GiftCodec.serializeUniqueGift(obj);
        if (serializeUniqueGift == null || serializeUniqueGift.isEmpty()) {
            this.lastBuyDiag = "buy serialize FAIL slug=" + strOf + " (" + GiftCodec.lastError + ")";
            return;
        }
        methodHookParam.setResult((Object) null);
        int i2 = 2;
        while (true) {
            if (i2 >= objArr.length) {
                break;
            }
            if (isCallback2(objArr[i2])) {
                runCallback2(objArr[i2], Boolean.TRUE, null);
                break;
            }
            i2++;
        }
        final String str = strOf2;
        final long j3 = currentBuyDialogId;
        Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.GiftHook.22
            @Override // java.lang.Runnable
            public void run() {
                try {
                    GiftHook.this.buyPersist(serializeUniqueGift, j, j2, strOf, str, extractFormPrice, j3, z);
                } catch (Throwable th) {
                    GiftHook.this.lastError = "buyBg: " + Main.stringify(th);
                }
            }
        }, "eblannft-buy");
        thread.setDaemon(true);
        thread.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:42:0x0126  */
    /* JADX WARN: Unreachable blocks removed: 2, instructions: 3 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void buyPersist(String str, long j, long j2, String str2, String str3, long j3, long j4, boolean z) {
        long j5;
        GiftHook giftHook;
        long j6;
        long j7;
        long j8 = z ? j4 : this.myId;
        long randomLibId = randomLibId();
        if (entryWithUniqueId(randomLibId)) {
            randomLibId = randomLibId();
        }
        long j9 = randomLibId;
        String str4 = str3.replace(" ", "") + "-" + j9;
        Object deserialize = GiftCodec.deserialize(str);
        Object obj = deserialize == null ? null : Refl.get(deserialize, "gift");
        if (obj == null) {
            this.lastBuyDiag = "buy deserialize FAIL slug=" + str2 + " (" + GiftCodec.lastError + ")";
            return;
        }
        cleanBoughtGift(obj, j9, str4, j8);
        String serializeUniqueGift = GiftCodec.serializeUniqueGift(obj);
        if (serializeUniqueGift == null || serializeUniqueGift.isEmpty()) {
            this.lastBuyDiag = "buy reserialize FAIL slug=" + str2 + " (" + GiftCodec.lastError + ")";
            return;
        }
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("b64", serializeUniqueGift);
            jSONObject.put("inject", true);
            jSONObject.put("title", str3);
            jSONObject.put("slug", str4);
            jSONObject.put("num", j2);
            jSONObject.put("unique_id", j9);
            jSONObject.put("saved_id", j9);
            jSONObject.put("base_gift_id", j);
            jSONObject.put("gift_kind", "resale_bought");
            if (z) {
                GiftReveal giftReveal = this.reveal;
                if (giftReveal != null && j4 > 0) {
                    try {
                        giftReveal.showBoughtFor(serializeUniqueGift, j4, j3, true);
                    } catch (Throwable th) {
                        this.lastError = "buySendReveal: " + Main.stringify(th);
                    }
                }
                try {
                    j5 = j4;
                    j6 = 0;
                    giftHook = this;
                    j7 = j3;
                } catch (Throwable th2) {
                    th = th2;
                    j5 = j4;
                    giftHook = this;
                    j6 = 0;
                    j7 = j3;
                }
                try {
                    giftHook.sendGiftDeliver(serializeUniqueGift, str3, myDisplayName(), j5, "", true);
                } catch (Throwable th3) {
                    th = th3;
                    giftHook.lastError = "buySendBg: " + Main.stringify(th);
                    giftHook.lastBuyDiag = "buy->SEND to=" + j5 + (j5 < j6 ? "(channel)" : "") + " price=" + j7 + " slug=" + str2;
                    return;
                }
                giftHook.lastBuyDiag = "buy->SEND to=" + j5 + (j5 < j6 ? "(channel)" : "") + " price=" + j7 + " slug=" + str2;
                return;
            }
            String addGiftEntry = this.store.addGiftEntry(jSONObject.toString());
            configure(this.store.getInjectableEntries());
            this.buyAdded++;
            this.lastBuyDiag = "buy[slug=" + str2 + " num=" + j2 + " uid=" + j9 + " price=" + j3 + " " + addGiftEntry + "]";
            reloadSelfGifts();
            GiftReveal giftReveal2 = this.reveal;
            if (giftReveal2 != null) {
                try {
                    if (j4 > 0) {
                        giftReveal2.showBoughtFor(serializeUniqueGift, j4, j3, true);
                    } else {
                        giftReveal2.showPurchase(serializeUniqueGift, j3);
                    }
                } catch (Throwable th4) {
                    this.lastError = "buyReveal: " + Main.stringify(th4);
                }
            }
        } catch (Throwable th5) {
            this.lastBuyDiag = "buy entry FAIL: " + Main.stringify(th5);
        }
    }

    private long extractFormPrice(Object obj, Object obj2) {
        try {
            Object obj3 = Refl.get(obj2, "resell_amount");
            if (obj3 instanceof List) {
                for (Object obj4 : (List) obj3) {
                    if (obj4 != null && !obj4.getClass().getSimpleName().toLowerCase().contains("ton")) {
                        long j = Refl.getLong(obj4, "amount");
                        if (j > 0 && j <= MAX_SANE_STARS) {
                            return j;
                        }
                    }
                }
            }
        } catch (Throwable unused) {
        }
        try {
            Object obj5 = Refl.get(obj, "invoice");
            Object obj6 = obj5 == null ? null : Refl.get(obj5, "prices");
            if (obj6 instanceof List) {
                Iterator it = ((List) obj6).iterator();
                long j2 = 0;
                while (it.hasNext()) {
                    j2 += Refl.getLong(it.next(), "amount");
                }
                if (j2 > 0 && j2 <= MAX_SANE_STARS) {
                    return j2;
                }
            }
        } catch (Throwable unused2) {
        }
        return 0L;
    }

    private boolean entryWithUniqueId(long j) {
        for (JSONObject jSONObject : this.entries) {
            if (jSONObject.optLong("unique_id", 0L) == j) {
                return true;
            }
        }
        return false;
    }

    private void cleanBoughtGift(Object obj, long j, String str, long j2) {
        if (obj == null) {
            return;
        }
        Refl.setNumeric(obj, "id", j);
        Refl.setString(obj, "slug", str);
        Object buildPeerUser = buildPeerUser(j2);
        if (buildPeerUser != null) {
            setOwner(obj, buildPeerUser, j2);
        }
        Refl.setString(obj, "owner_name", "");
        Refl.setString(obj, "owner_address", "");
        Refl.setString(obj, "gift_address", "");
        Refl.setObject(obj, "host_id", null);
        Refl.setObject(obj, "resell_amount", null);
        Refl.setObject(obj, "resale_ton_only", Boolean.FALSE);
        Refl.setNumeric(obj, "flags", Refl.getLong(obj, "flags") & (-145));
    }

    private long randomLibId() {
        return (Math.abs((System.nanoTime() ^ (this.buySeen * 2654435761L)) ^ this.myId) % 900000000) + 100000000;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isCallback2(Object obj) {
        if (obj == null) {
            return false;
        }
        for (Method method : obj.getClass().getMethods()) {
            if (method.getName().equals("run") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 2) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void runCallback2(Object obj, Object obj2, Object obj3) {
        try {
            for (Method method : obj.getClass().getMethods()) {
                if (method.getName().equals("run") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 2) {
                    method.setAccessible(true);
                    method.invoke(obj, obj2, obj3);
                    return;
                }
            }
        } catch (Throwable th) {
            this.lastError = "buycb: " + Main.stringify(th);
        }
    }

    private Inj findInjByTok(Tok tok) {
        Object obj;
        for (Inj inj : injectedList()) {
            long wrapperSavedId = wrapperSavedId(inj.wrapper);
            long optLong = inj.entry.optLong("saved_id", 0L);
            if ((tok.savedId > 0 && (tok.savedId == wrapperSavedId || tok.savedId == optLong || tok.savedId == inj.giftId)) || ((tok.uniqueId > 0 && tok.uniqueId == inj.giftId) || (!tok.slug.isEmpty() && inj.inner != null && (obj = Refl.get(inj.inner, "slug")) != null && tok.slug.equals(obj.toString())))) {
                return inj;
            }
        }
        return null;
    }

    private String installChatOpenHook() {
        Method method;
        try {
            Class<?> cls = Refl.cls("org.telegram.ui.ChatActivity");
            if (cls == null) {
                return "chatOpenHook: no ChatActivity";
            }
            Method[] declaredMethods = cls.getDeclaredMethods();
            int length = declaredMethods.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    method = null;
                    break;
                }
                method = declaredMethods[i];
                if (method.getName().equals("onBecomeFullyVisible") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 0) {
                    break;
                }
                i++;
            }
            if (method == null) {
                return "chatOpenHook: method not found";
            }
            method.setAccessible(true);
            this.unhooks.add(XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.GiftHook.23
                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                    try {
                        Object call = Refl.call(methodHookParam.thisObject, "getDialogId", new Class[0], new Object[0]);
                        if (call instanceof Number) {
                            long longValue = ((Number) call).longValue();
                            if (GiftHook.this.reveal != null) {
                                GiftHook.this.reveal.onChatBecameVisible(longValue);
                            }
                            GiftHook.this.maybeHideSpamBar(longValue);
                        }
                    } catch (Throwable th) {
                        GiftHook.this.lastError = "chatOpen: " + Main.stringify(th);
                    }
                }
            }));
            return "chatOpenHook=ok";
        } catch (Throwable th) {
            return "chatOpenHook FAIL: " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void maybeHideSpamBar(long j) {
        if (j > 0) {
            try {
                if (this.giftFromUids.contains(Long.valueOf(j)) && this.spamBarHidden.add(Long.valueOf(j))) {
                    Object callStatic = Refl.callStatic(MC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(Refl.staticInt(UC, "selectedAccount", 0))});
                    if (callStatic == null) {
                        return;
                    }
                    invokeHidePeerSettingsBar(callStatic, j, Refl.call(callStatic, "getUser", new Class[]{Long.class}, new Object[]{Long.valueOf(j)}));
                }
            } catch (Throwable th) {
                this.lastError = "spamBar: " + Main.stringify(th);
            }
        }
    }

    private void invokeHidePeerSettingsBar(Object obj, long j, Object obj2) {
        try {
            for (Method method : obj.getClass().getMethods()) {
                if (method.getName().equals("hidePeerSettingsBar") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 3) {
                    Class<?>[] parameterTypes = method.getParameterTypes();
                    if (parameterTypes[0] == Long.TYPE || parameterTypes[0] == Long.class) {
                        method.setAccessible(true);
                        method.invoke(obj, Long.valueOf(j), obj2, null);
                        return;
                    }
                }
            }
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void interceptTransfer(XC_MethodHook.MethodHookParam methodHookParam) {
        long j;
        Object[] objArr = methodHookParam.args;
        if (objArr == null || objArr.length < 1) {
            return;
        }
        Object obj = objArr[0];
        if (obj instanceof Number) {
            final long longValue = ((Number) obj).longValue();
            if (longValue == 0 || this.store == null) {
                return;
            }
            ensureOurIds();
            Object sheetGift = sheetGift(methodHookParam.thisObject);
            if (sheetGift == null) {
                return;
            }
            long j2 = Refl.getLong(sheetGift, "id");
            final String strOf = strOf(Refl.get(sheetGift, "slug"));
            if ((j2 <= 0 || !this.ourUniqueIds.contains(Long.valueOf(j2))) && (strOf.isEmpty() || !this.ourSlugs.contains(strOf))) {
                return;
            }
            Inj findInjByGift = findInjByGift(j2, strOf);
            if (findInjByGift == null || findInjByGift.entry == null) {
                this.lastTransferDiag = "doXfer no-entry gid=" + j2;
                return;
            }
            final JSONObject jSONObject = findInjByGift.entry;
            this.transferSeen++;
            methodHookParam.setResult((Object) null);
            if (objArr.length >= 2) {
                invokeCallbackSuccess(objArr[1]);
            }
            GiftReveal giftReveal = this.reveal;
            if (giftReveal == null || longValue <= 0) {
                j = j2;
            } else {
                try {
                    j = j2;
                } catch (Throwable th) {
                    th = th;
                    j = j2;
                }
                try {
                    giftReveal.show(jSONObject.optString("b64", ""), longValue, "", true, true);
                } catch (Throwable th2) {
                    th = th2;
                    longValue = longValue;
                    this.lastError = "sxferReveal: " + Main.stringify(th);
                    final long j3 = j;
                    Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.GiftHook.24
                        @Override // java.lang.Runnable
                        public void run() {
                            try {
                                GiftHook.this.transferPushRemove(jSONObject, j3, strOf, longValue);
                            } catch (Throwable th3) {
                                GiftHook.this.lastError = "doXferBg: " + Main.stringify(th3);
                            }
                        }
                    }, "eblannft-xfer-do");
                    thread.setDaemon(true);
                    thread.start();
                }
            }
            final long j32 = j;
            Thread thread2 = new Thread(new Runnable() { // from class: com.eblannft.core.GiftHook.24
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        GiftHook.this.transferPushRemove(jSONObject, j32, strOf, longValue);
                    } catch (Throwable th3) {
                        GiftHook.this.lastError = "doXferBg: " + Main.stringify(th3);
                    }
                }
            }, "eblannft-xfer-do");
            thread2.setDaemon(true);
            thread2.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void invokeCallbackSuccess(Object obj) {
        if (obj == null) {
            return;
        }
        try {
            for (Method method : obj.getClass().getMethods()) {
                if (method.getName().equals("run") && method.getParameterTypes().length == 1) {
                    method.setAccessible(true);
                    method.invoke(obj, null);
                    return;
                }
            }
        } catch (Throwable th) {
            this.lastError = "xfercb: " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x00d2, code lost:
    
        if (r7.pushTransfer(r23, r6.toString()) != false) goto L21;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void transferPushRemove(JSONObject jSONObject, long j, String str, long j2) {
        try {
            String myDisplayName = myDisplayName();
            long currentTimeMillis = System.currentTimeMillis() / 1000;
            long optLong = jSONObject.optLong("unique_id", j);
            String str2 = this.myId + ":" + j2 + ":" + currentTimeMillis + ":" + optLong;
            JSONObject jSONObject2 = new JSONObject(jSONObject.toString());
            jSONObject2.put("inject", true);
            if (!myDisplayName.isEmpty()) {
                jSONObject2.put("custom_from_name", myDisplayName);
                String myUsername = myUsername();
                if (!myUsername.isEmpty()) {
                    jSONObject2.put("custom_from_username", myUsername);
                }
            }
            JSONObject optJSONObject = jSONObject2.optJSONObject("identity_config");
            if (optJSONObject == null) {
                optJSONObject = new JSONObject();
            }
            optJSONObject.put("from_user_id", this.myId);
            optJSONObject.put("to_user_id", 0);
            jSONObject2.put("identity_config", optJSONObject);
            JSONObject jSONObject3 = new JSONObject();
            jSONObject3.put("event_id", str2);
            jSONObject3.put("sender_id", this.myId);
            jSONObject3.put("receiver_id", j2);
            jSONObject3.put("sender_name", myDisplayName);
            jSONObject3.put("date", currentTimeMillis);
            jSONObject3.put("gift", jSONObject2);
            SyncClient syncClient = this.sync;
            if (syncClient != null) {
                if (j2 < 0) {
                    if (syncClient.mergeRemoteGift(j2, jSONObject2.toString())) {
                        long optLong2 = jSONObject.optLong("saved_id", 0L);
                        long j3 = optLong2 <= 0 ? optLong : optLong2;
                        String removeGiftById = this.store.removeGiftById(j3);
                        configure(this.store.getInjectableEntries());
                        reloadSelfGifts();
                        SyncClient syncClient2 = this.sync;
                        if (syncClient2 != null) {
                            syncClient2.pushAuthoritativeStateAsync();
                        }
                        this.transferMatched++;
                        this.lastTransferTo = j2;
                        this.lastTransferDiag = "doXfer[to=" + j2 + " gid=" + j + " slug=" + str + " ev=" + str2 + " rm=" + j3 + " (" + removeGiftById + ")]";
                        return;
                    }
                }
            }
            this.lastTransferTo = j2;
            SyncClient syncClient3 = this.sync;
            this.lastTransferDiag = "doXfer PUSH FAILED — gift KEPT. to=" + j2 + " (" + (syncClient3 == null ? "no-sync" : syncClient3.lastTransferResult) + ")";
        } catch (Throwable th) {
            this.lastError = "doXfer: " + Main.stringify(th);
        }
    }

    private Object sheetGift(Object obj) {
        Object obj2 = Refl.get(obj, "savedStarGift");
        Object obj3 = obj2 != null ? Refl.get(obj2, "gift") : null;
        return obj3 == null ? Refl.get(obj, "gift") : obj3;
    }

    private Inj findInjByGift(long j, String str) {
        Object obj;
        for (Inj inj : injectedList()) {
            if ((j > 0 && inj.giftId == j) || (!str.isEmpty() && inj.inner != null && (obj = Refl.get(inj.inner, "slug")) != null && str.equals(obj.toString()))) {
                return inj;
            }
        }
        return null;
    }

    private String myUsername() {
        Object obj;
        try {
            Object cachedUser = cachedUser(this.myId);
            if (cachedUser == null || (obj = Refl.get(cachedUser, "username")) == null) {
                return "";
            }
            return obj.toString();
        } catch (Throwable unused) {
            return "";
        }
    }

    private String myDisplayName() {
        try {
            Object call = Refl.call(Refl.callStatic(MC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(Refl.staticInt(UC, "selectedAccount", 0))}), "getUser", new Class[]{Long.class}, new Object[]{Long.valueOf(this.myId)});
            if (call == null) {
                return "";
            }
            String trim = (strOf(Refl.get(call, "first_name")) + " " + strOf(Refl.get(call, "last_name"))).trim();
            return trim.isEmpty() ? strOf(Refl.get(call, "username")) : trim;
        } catch (Throwable unused) {
            return "";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void maybeSkipInvalidate(XC_MethodHook.MethodHookParam methodHookParam) {
        Object[] objArr;
        this.invalSeen++;
        if (!hasGifts() || !this.haveInjectedSelf || (objArr = methodHookParam.args) == null || objArr.length < 1) {
            return;
        }
        Object obj = objArr[0];
        if ((obj instanceof Number) && ((Number) obj).longValue() == this.myId) {
            long currentTimeMillis = System.currentTimeMillis();
            if (currentTimeMillis - this.lastInvalAllowedMs > SELF_GIFTS_REFRESH_TTL_MS) {
                this.lastInvalAllowedMs = currentTimeMillis;
            } else {
                methodHookParam.setResult((Object) null);
                this.invalSkipped++;
            }
        }
    }

    private int delegateIndex(Class<?>[] clsArr) {
        for (int i = 0; i < clsArr.length; i++) {
            if (clsArr[i] == this.reqDelegateCls) {
                return i;
            }
        }
        return -1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onSend(XC_MethodHook.MethodHookParam methodHookParam, int i) {
        Object obj;
        Object[] objArr = methodHookParam.args;
        if (objArr == null || i >= objArr.length || (obj = objArr[0]) == null) {
            return;
        }
        this.sendReqSeen++;
        String simpleName = obj.getClass().getSimpleName();
        if (simpleName.indexOf("Gift") >= 0 || simpleName.indexOf("Star") >= 0 || simpleName.indexOf("EmojiStatus") >= 0 || simpleName.indexOf("Transfer") >= 0 || simpleName.indexOf("Withdraw") >= 0 || simpleName.indexOf("PaymentForm") >= 0) {
            String lowerCase = simpleName.toLowerCase();
            if (lowerCase.contains("getpaymentform")) {
                maybeArmResaleBuyGuard(obj);
                return;
            }
            if (lowerCase.contains("gift") && lowerCase.contains("get") && lowerCase.contains("saved")) {
                handleSavedGifts(objArr, i, obj);
                return;
            }
            if (lowerCase.contains("emojistatus") && lowerCase.contains("update")) {
                handleWear(objArr, i, obj);
                return;
            }
            if (lowerCase.contains("gift") && lowerCase.contains("price")) {
                handlePriceAction(objArr, i, obj);
            } else if (isSavedAction(lowerCase)) {
                handleSavedAction(objArr, i, obj, lowerCase);
            }
        }
    }

    private void handlePriceAction(Object[] objArr, int i, Object obj) {
        long j;
        Object makeFakeResponseWrapper;
        this.actionSeen++;
        ArrayList arrayList = new ArrayList();
        collectOrderedTokens(obj, arrayList, 0);
        Object obj2 = Refl.get(obj, "resell_amount");
        if (obj2 == null) {
            obj2 = Refl.get(obj, "price");
        }
        long j2 = 0;
        if (obj2 instanceof Number) {
            j = ((Number) obj2).longValue();
        } else if (obj2 != null) {
            long j3 = Refl.getLong(obj2, "amount");
            if (obj2.getClass().getSimpleName().toLowerCase().contains("ton")) {
                j = 0;
                j2 = j3;
            } else {
                j = j3;
            }
        } else {
            j = 0;
        }
        if (hasGifts() && requestTargetsOurGift(obj)) {
            this.actionMatched++;
            this.lastActionReq = obj.getClass().getSimpleName();
            this.resellSeen++;
            Inj findOurGiftForTokens = findOurGiftForTokens(arrayList);
            if (findOurGiftForTokens == null) {
                Iterator<Tok> it = arrayList.iterator();
                while (it.hasNext() && (findOurGiftForTokens = findInjByTok(it.next())) == null) {
                }
            }
            if (findOurGiftForTokens == null || findOurGiftForTokens.entry == null || !applyResaleUpdate(findOurGiftForTokens, j, j2) || (makeFakeResponseWrapper = makeFakeResponseWrapper(objArr[i], "org.telegram.tgnet.TLRPC$TL_updates")) == null) {
                return;
            }
            objArr[i] = makeFakeResponseWrapper;
            this.actionWrapped++;
            return;
        }
        Object obj3 = Refl.get(obj, "stargift");
        if (obj3 == null) {
            obj3 = Refl.get(obj, "saved_gift");
        }
        Object obj4 = obj3;
        if (obj4 == null || !applyChannelResale(obj4, arrayList, j, j2)) {
            return;
        }
        this.actionMatched++;
        Object makeFakeResponseWrapper2 = makeFakeResponseWrapper(objArr[i], "org.telegram.tgnet.TLRPC$TL_updates");
        if (makeFakeResponseWrapper2 != null) {
            objArr[i] = makeFakeResponseWrapper2;
            this.actionWrapped++;
        }
    }

    private boolean isSavedAction(String str) {
        if (str.contains("get") || !str.contains("gift")) {
            return false;
        }
        if (str.contains("saved") || str.contains("savestar")) {
            return true;
        }
        for (String str2 : ACTION_TOKENS) {
            if (str.contains(str2)) {
                return true;
            }
        }
        return false;
    }

    private void handleSavedAction(Object[] objArr, int i, Object obj, String str) {
        this.actionSeen++;
        if (hasGifts()) {
            boolean contains = str.contains("pin");
            this.lastActionName = obj.getClass().getSimpleName() + (contains ? "/pin" : "/nonpin") + " targets=" + requestTargetsOurGift(obj);
            if (contains || requestTargetsOurGift(obj)) {
                this.actionMatched++;
                this.lastActionReq = obj.getClass().getSimpleName();
                if (str.contains("transfer")) {
                    try {
                        handleTransfer(obj);
                    } catch (Throwable th) {
                        this.lastError = "transfer: " + Main.stringify(th);
                    }
                }
                if (contains) {
                    try {
                        applyPinOrderFromRequest(obj);
                    } catch (Throwable th2) {
                        this.lastError = "pinapply: " + Main.stringify(th2);
                    }
                }
                Object makeFakeSuccessWrapper = makeFakeSuccessWrapper(objArr[i], true);
                if (makeFakeSuccessWrapper != null) {
                    objArr[i] = makeFakeSuccessWrapper;
                    this.actionWrapped++;
                }
            }
        }
    }

    private void handleTransfer(Object obj) {
        String str;
        Object obj2;
        this.transferSeen++;
        long extractTransferRecipient = extractTransferRecipient(obj, 0);
        if (extractTransferRecipient > 0) {
            this.lastTransferTo = extractTransferRecipient;
            this.transferMatched++;
        }
        ArrayList arrayList = new ArrayList();
        collectOrderedTokens(obj, arrayList, 0);
        Inj findOurGiftForTokens = findOurGiftForTokens(arrayList);
        long j = findOurGiftForTokens != null ? findOurGiftForTokens.giftId : 0L;
        if (findOurGiftForTokens != null && findOurGiftForTokens.inner != null && (obj2 = Refl.get(findOurGiftForTokens.inner, "slug")) != null) {
            str = obj2.toString();
        } else {
            str = "?";
        }
        this.lastTransferDiag = "transfer[to=" + extractTransferRecipient + " gid=" + j + " slug=" + str + " toks=" + arrayList.size() + " req=" + obj.getClass().getSimpleName() + "]";
    }

    private long extractTransferRecipient(Object obj, int i) {
        if (obj != null && i <= 3) {
            for (String str : RECIPIENT_FIELDS) {
                Object obj2 = Refl.get(obj, str);
                if (obj2 != null) {
                    if (obj2 instanceof Number) {
                        long longValue = ((Number) obj2).longValue();
                        if (longValue > 0 && longValue != this.myId) {
                            return longValue;
                        }
                    } else {
                        long peerUid = peerUid(obj2);
                        if (peerUid > 0 && peerUid != this.myId) {
                            return peerUid;
                        }
                        long extractTransferRecipient = extractTransferRecipient(obj2, i + 1);
                        if (extractTransferRecipient > 0) {
                            return extractTransferRecipient;
                        }
                    }
                }
            }
        }
        return 0L;
    }

    private Inj findOurGiftForTokens(List<Tok> list) {
        Object obj;
        for (Tok tok : list) {
            for (Inj inj : injectedList()) {
                long wrapperSavedId = wrapperSavedId(inj.wrapper);
                if ((tok.savedId > 0 && (tok.savedId == wrapperSavedId || tok.savedId == inj.giftId)) || ((tok.uniqueId > 0 && tok.uniqueId == inj.giftId) || (!tok.slug.isEmpty() && inj.inner != null && (obj = Refl.get(inj.inner, "slug")) != null && tok.slug.equals(obj.toString())))) {
                    return inj;
                }
            }
        }
        return null;
    }

    private static final class Tok {
        final long savedId;
        final String slug;
        final long uniqueId;

        Tok(long j, long j2, String str) {
            this.savedId = j;
            this.uniqueId = j2;
            this.slug = str;
        }
    }

    private void applyPinOrderFromRequest(Object obj) {
        ArrayList arrayList = new ArrayList();
        boolean z = false;
        collectOrderedTokens(obj, arrayList, 0);
        this.lastPinDiag = buildPinDiag(arrayList);
        StringBuilder sb = new StringBuilder();
        boolean z2 = false;
        int i = 0;
        for (Inj inj : injectedList()) {
            int i2 = tokenPosition(inj, arrayList);
            boolean z3 = i2 > 0;
            if (z3) {
                i++;
            }
            long j = z3 ? i2 : 0L;
            sb.append(inj.giftId).append("@").append(i2).append(" ");
            setPinned(inj.wrapper, z3);
            if (j != 0) {
                String[] strArr = ORDER_FIELDS;
                int length = strArr.length;
                int i3 = 0;
                while (true) {
                    if (i3 >= length) {
                        break;
                    }
                    String str = strArr[i3];
                    if (Refl.get(inj.wrapper, str) != null) {
                        Refl.setNumeric(inj.wrapper, str, j);
                        break;
                    }
                    i3++;
                }
            }
            boolean has = inj.entry.has("pinned_override");
            boolean optBoolean = inj.entry.optBoolean("pinned_override", z);
            StringBuilder sb2 = sb;
            long optLong = inj.entry.optLong("order_hint", 0L);
            if (!has || optBoolean != z3 || optLong != j) {
                try {
                    inj.entry.put("pinned_override", z3);
                    inj.entry.put("order_hint", j);
                    z2 = true;
                } catch (Throwable unused) {
                }
            }
            sb = sb2;
            z = false;
        }
        StringBuilder sb3 = sb;
        String str2 = (!z2 || this.store == null) ? z2 ? "no-store" : "nochange" : "persist-queued";
        if (z2 && this.store != null) {
            schedulePinPersist();
        }
        this.lastActionStatus = "pin[tok=" + arrayList.size() + " matched=" + i + " pos{" + sb3.toString().trim() + "} " + str2 + "]";
        if (z2) {
            this.pinApplied++;
        }
        invalidateSelfGifts();
    }

    private void schedulePinPersist() {
        synchronized (this.pinPersistLock) {
            this.pinPersistDirty = true;
            if (this.pinPersistQueued) {
                return;
            }
            this.pinPersistQueued = true;
            Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.GiftHook.25
                @Override // java.lang.Runnable
                public void run() {
                    while (true) {
                        synchronized (GiftHook.this.pinPersistLock) {
                            GiftHook.this.pinPersistDirty = false;
                        }
                        try {
                            Store store = GiftHook.this.store;
                            if (store != null) {
                                store.saveRoot("pin");
                            }
                        } catch (Throwable th) {
                            GiftHook.this.lastError = "pinSave: " + Main.stringify(th);
                        }
                        synchronized (GiftHook.this.pinPersistLock) {
                            if (!GiftHook.this.pinPersistDirty) {
                                GiftHook.this.pinPersistQueued = false;
                                return;
                            }
                        }
                    }
                }
            }, "eblannft-pin-save");
            thread.setDaemon(true);
            thread.setPriority(1);
            thread.start();
        }
    }

    void reloadSelfGifts() {
        invalidateSelfGifts();
    }

    private void invalidateSelfGifts() {
        reloadProfileGifts(this.myId);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reloadProfileGifts(final long j) {
        this.lastInvalAllowedMs = 0L;
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.GiftHook.26
            @Override // java.lang.Runnable
            public void run() {
                int staticInt;
                StringBuilder sb = new StringBuilder(" inval[");
                try {
                    staticInt = Refl.staticInt(GiftHook.UC, "selectedAccount", 0);
                } catch (Throwable th) {
                    GiftHook.this.lastError = "invalidate: " + Main.stringify(th);
                    sb.append(" ERR");
                }
                if (Refl.cls(GiftHook.STARS_CTRL) == null) {
                    GiftHook.this.lastActionStatus += String.valueOf(sb) + "no-cls]";
                    return;
                }
                Object callStatic = Refl.callStatic(GiftHook.STARS_CTRL, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(staticInt)});
                sb.append("ctrl=").append(callStatic != null);
                if (callStatic == null) {
                    GiftHook.this.lastActionStatus += String.valueOf(sb) + "]";
                    return;
                }
                Method findSingleNumericMethod = GiftHook.findSingleNumericMethod(callStatic.getClass(), "invalidateProfileGifts");
                if (findSingleNumericMethod != null) {
                    GiftHook.invokeNumeric(findSingleNumericMethod, callStatic, j);
                    sb.append(" inv=ok");
                } else {
                    sb.append(" inv=miss");
                }
                GiftHook.this.giftsInvalidated++;
                GiftHook.this.lastActionStatus += String.valueOf(sb) + "]";
            }
        };
        try {
            if (Refl.cls(AU) != null) {
                Refl.callStatic(AU, "runOnUIThread", new Class[]{Runnable.class}, new Object[]{runnable});
            } else {
                runnable.run();
            }
        } catch (Throwable th) {
            this.lastError = "invalidateSetup: " + Main.stringify(th);
        }
    }

    private Object acquireGiftsList(Object obj, boolean z) {
        Object call = Refl.call(obj, "getProfileGiftsList", new Class[]{Long.TYPE, Boolean.TYPE}, new Object[]{Long.valueOf(this.myId), Boolean.valueOf(z)});
        return (call == null && z) ? Refl.call(obj, "getProfileGiftsList", new Class[]{Long.TYPE}, new Object[]{Long.valueOf(this.myId)}) : call;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void invokeNumeric(Method method, Object obj, long j) throws Exception {
        Class<?> cls = method.getParameterTypes()[0];
        Object valueOf = (cls == Long.TYPE || cls == Long.class) ? Long.valueOf(j) : Integer.valueOf((int) j);
        method.setAccessible(true);
        method.invoke(obj, valueOf);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static Method findSingleNumericMethod(Class<?> cls, String str) {
        Class<?> cls2;
        for (Method method : cls.getMethods()) {
            if (method.getName().equals(str) && GiftCodec$$ExternalSyntheticBackport0.m(method) == 1 && ((cls2 = method.getParameterTypes()[0]) == Long.TYPE || cls2 == Long.class || cls2 == Integer.TYPE || cls2 == Integer.class)) {
                return method;
            }
        }
        return null;
    }

    private String buildPinDiag(List<Tok> list) {
        Object obj;
        StringBuilder sb = new StringBuilder("toks=");
        sb.append(list.size()).append("[");
        for (int i = 0; i < list.size(); i++) {
            Tok tok = list.get(i);
            if (i > 0) {
                sb.append(",");
            }
            sb.append("(sid=").append(tok.savedId).append(",uid=").append(tok.uniqueId).append(",slug=").append(tok.slug).append(")");
        }
        sb.append("] ours=[");
        try {
            List<Inj> injectedList = injectedList();
            for (int i2 = 0; i2 < injectedList.size(); i2++) {
                Inj inj = injectedList.get(i2);
                if (i2 > 0) {
                    sb.append(",");
                }
                long optLong = inj.entry.optLong("saved_id", 0L);
                long wrapperSavedId = wrapperSavedId(inj.wrapper);
                String optString = inj.entry.optString("slug", "");
                if ((optString == null || optString.isEmpty()) && inj.inner != null && (obj = Refl.get(inj.inner, "slug")) != null) {
                    optString = obj.toString();
                }
                sb.append("(esid=").append(optLong).append(",wsid=").append(wrapperSavedId).append(",gid=").append(inj.giftId).append(",uniq=").append(inj.unique).append(",slug=").append(optString).append(")");
            }
        } catch (Throwable th) {
            sb.append("ERR ").append(Main.stringify(th));
        }
        sb.append("]");
        return sb.toString();
    }

    private long wrapperSavedId(Object obj) {
        for (String str : SAVED_ID_FIELDS) {
            long j = Refl.getLong(obj, str);
            if (j > 0) {
                return j;
            }
        }
        return 0L;
    }

    private void setSavedIdOnWrapper(Object obj, Object obj2, long j) {
        if (obj == null || j <= 0) {
            return;
        }
        for (String str : SAVED_ID_FIELDS) {
            Refl.setNumeric(obj, str, j);
        }
        long j2 = obj2 != null ? Refl.getLong(obj2, "id") : 0L;
        long j3 = Refl.getLong(obj, "id");
        if (j3 <= 0 || j2 <= 0 || j3 != j2) {
            Refl.setNumeric(obj, "id", j);
        }
    }

    private int tokenPosition(Inj inj, List<Tok> list) {
        Object obj;
        long wrapperSavedId = wrapperSavedId(inj.wrapper);
        long optLong = inj.entry.optLong("saved_id", 0L);
        long optLong2 = inj.giftId > 0 ? inj.giftId : inj.entry.optLong("unique_id", 0L);
        String optString = inj.entry.optString("slug", "");
        if ((optString == null || optString.isEmpty()) && inj.inner != null && (obj = Refl.get(inj.inner, "slug")) != null) {
            optString = obj.toString();
        }
        for (int i = 0; i < list.size(); i++) {
            Tok tok = list.get(i);
            if (wrapperSavedId > 0 && tok.savedId == wrapperSavedId) {
                return i + 1;
            }
            if (optLong > 0 && tok.savedId == optLong) {
                return i + 1;
            }
            if (optLong2 > 0 && tok.uniqueId == optLong2) {
                return i + 1;
            }
            if (optString != null && !optString.isEmpty() && optString.equals(tok.slug)) {
                return i + 1;
            }
        }
        return 0;
    }

    private void collectOrderedTokens(Object obj, List<Tok> list, int i) {
        if (obj == null || i > 3) {
            return;
        }
        for (String str : NESTED_FIELDS) {
            Object obj2 = Refl.get(obj, str);
            if (obj2 != null) {
                if (obj2 instanceof List) {
                    Iterator it = ((List) obj2).iterator();
                    while (it.hasNext()) {
                        addToken(it.next(), list);
                    }
                } else {
                    addToken(obj2, list);
                    collectOrderedTokens(obj2, list, i + 1);
                }
            }
        }
    }

    private void addToken(Object obj, List<Tok> list) {
        long j;
        long j2;
        if (obj == null) {
            return;
        }
        String[] strArr = SAVED_ID_FIELDS;
        int length = strArr.length;
        int i = 0;
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                j = 0;
                break;
            }
            j = Refl.getLong(obj, strArr[i2]);
            if (j > 0) {
                break;
            } else {
                i2++;
            }
        }
        String[] strArr2 = UNIQUE_ID_FIELDS;
        int length2 = strArr2.length;
        while (true) {
            if (i >= length2) {
                j2 = 0;
                break;
            }
            j2 = Refl.getLong(obj, strArr2[i]);
            if (j2 > 0) {
                break;
            } else {
                i++;
            }
        }
        Object obj2 = Refl.get(obj, "slug");
        String obj3 = obj2 != null ? obj2.toString() : "";
        if (j > 0 || j2 > 0 || !obj3.isEmpty()) {
            list.add(new Tok(j, j2, obj3));
        }
    }

    private boolean requestTargetsOurGift(Object obj) {
        ensureOurIds();
        if (this.ourSavedIds.isEmpty() && this.ourUniqueIds.isEmpty() && this.ourSlugs.isEmpty()) {
            return false;
        }
        return scanForMatch(obj, 0);
    }

    private boolean scanForMatch(Object obj, int i) {
        if (obj != null && i <= 3) {
            for (String str : SAVED_ID_FIELDS) {
                long j = Refl.getLong(obj, str);
                if (j > 0 && this.ourSavedIds.contains(Long.valueOf(j))) {
                    return true;
                }
            }
            for (String str2 : UNIQUE_ID_FIELDS) {
                long j2 = Refl.getLong(obj, str2);
                if (j2 > 0 && this.ourUniqueIds.contains(Long.valueOf(j2))) {
                    return true;
                }
            }
            long j3 = Refl.getLong(obj, "id");
            if (j3 >= 1000000000 && this.ourSavedIds.contains(Long.valueOf(j3))) {
                return true;
            }
            Object obj2 = Refl.get(obj, "slug");
            if (obj2 != null && this.ourSlugs.contains(obj2.toString())) {
                return true;
            }
            for (String str3 : NESTED_FIELDS) {
                Object obj3 = Refl.get(obj, str3);
                if (obj3 != null) {
                    if (obj3 instanceof List) {
                        Iterator it = ((List) obj3).iterator();
                        while (it.hasNext()) {
                            if (scanForMatch(it.next(), i + 1)) {
                                return true;
                            }
                        }
                    } else if (scanForMatch(obj3, i + 1)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    private void ensureOurIds() {
        if (this.ourIdsBuilt) {
            return;
        }
        synchronized (this) {
            if (this.ourIdsBuilt) {
                return;
            }
            for (JSONObject jSONObject : this.entries) {
                long optLong = jSONObject.optLong("saved_id", 0L);
                if (optLong > 0) {
                    this.ourSavedIds.add(Long.valueOf(optLong));
                }
                long optLong2 = jSONObject.optLong("unique_id", 0L);
                if (optLong2 > 0) {
                    this.ourUniqueIds.add(Long.valueOf(optLong2));
                }
                String optString = jSONObject.optString("slug", "");
                if (optString != null && !optString.isEmpty()) {
                    this.ourSlugs.add(optString);
                }
            }
            try {
                for (Inj inj : injectedList()) {
                    long wrapperSavedId = wrapperSavedId(inj.wrapper);
                    if (wrapperSavedId > 0) {
                        this.ourSavedIds.add(Long.valueOf(wrapperSavedId));
                    }
                    if (inj.giftId > 0) {
                        this.ourUniqueIds.add(Long.valueOf(inj.giftId));
                    }
                    Object obj = inj.inner == null ? null : Refl.get(inj.inner, "slug");
                    if (obj != null && !obj.toString().isEmpty()) {
                        this.ourSlugs.add(obj.toString());
                    }
                }
            } catch (Throwable th) {
                this.lastError = "ourIds: " + Main.stringify(th);
            }
            this.ourIdsBuilt = true;
        }
    }

    private void handleSavedGifts(Object[] objArr, int i, Object obj) {
        Object makeForeignWrapper;
        Main.ensureAccountNow();
        this.savedReqSeen++;
        Object obj2 = Refl.get(obj, "peer");
        this.lastReq = obj.getClass().getSimpleName() + "/peer:" + (obj2 == null ? "null" : obj2.getClass().getSimpleName());
        boolean isFirstPage = isFirstPage(obj);
        if (isSelf(obj2)) {
            if (hasGifts()) {
                this.selfMatched++;
                Object makeWrapper = makeWrapper(objArr[i], isFirstPage);
                if (makeWrapper != null) {
                    objArr[i] = makeWrapper;
                    this.wrapped++;
                    return;
                }
                return;
            }
            return;
        }
        if (this.sync == null) {
            return;
        }
        long peerSignedId = peerSignedId(obj2);
        if (peerSignedId == 0 || peerSignedId == this.myId) {
            return;
        }
        this.sync.requestRemoteState(peerSignedId);
        JSONObject cachedRecord = this.sync.getCachedRecord(peerSignedId);
        if (cachedRecord == null || SyncClient.remoteGiftCount(cachedRecord) <= 0) {
            return;
        }
        this.foreignSavedSeen++;
        scheduleForeignPrepare(peerSignedId, cachedRecord);
        if (isForeignCacheReady(peerSignedId, cachedRecord) && (makeForeignWrapper = makeForeignWrapper(objArr[i], peerSignedId, isFirstPage)) != null) {
            objArr[i] = makeForeignWrapper;
            this.foreignWrapped++;
        }
    }

    private boolean isForeignCacheReady(long j, JSONObject jSONObject) {
        synchronized (this.foreignCache) {
            ForeignCache foreignCache = this.foreignCache.get(Long.valueOf(j));
            boolean z = false;
            if (foreignCache == null) {
                return false;
            }
            long optLong = jSONObject.optLong("updated_at", 0L);
            int remoteGiftCount = SyncClient.remoteGiftCount(jSONObject);
            if (foreignCache.recordVersion == optLong && foreignCache.giftCount == remoteGiftCount && !foreignCache.wrappers.isEmpty()) {
                z = true;
            }
            return z;
        }
    }

    private void scheduleForeignPrepare(final long j, final JSONObject jSONObject) {
        if (jSONObject == null || SyncClient.remoteGiftCount(jSONObject) <= 0) {
            return;
        }
        long optLong = jSONObject.optLong("updated_at", 0L);
        int remoteGiftCount = SyncClient.remoteGiftCount(jSONObject);
        synchronized (this.foreignCache) {
            ForeignCache foreignCache = this.foreignCache.get(Long.valueOf(j));
            if (foreignCache == null || foreignCache.recordVersion != optLong || foreignCache.giftCount != remoteGiftCount || foreignCache.wrappers.isEmpty()) {
                if (this.foreignPrepareInFlight.add(Long.valueOf(j))) {
                    Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.GiftHook.27
                        @Override // java.lang.Runnable
                        public void run() {
                            try {
                                GiftHook.this.foreignWrappersFor(j, jSONObject);
                                GiftHook.this.reloadProfileGifts(j);
                                synchronized (GiftHook.this.foreignCache) {
                                    GiftHook.this.foreignPrepareInFlight.remove(Long.valueOf(j));
                                }
                            } catch (Throwable th) {
                                try {
                                    GiftHook.this.lastError = "foreignWarm: " + Main.stringify(th);
                                    synchronized (GiftHook.this.foreignCache) {
                                        GiftHook.this.foreignPrepareInFlight.remove(Long.valueOf(j));
                                    }
                                } catch (Throwable th2) {
                                    synchronized (GiftHook.this.foreignCache) {
                                        GiftHook.this.foreignPrepareInFlight.remove(Long.valueOf(j));
                                        throw th2;
                                    }
                                }
                            }
                        }
                    }, "eblannft-foreign-gifts");
                    thread.setDaemon(true);
                    thread.setPriority(1);
                    thread.start();
                }
            }
        }
    }

    private long peerSignedId(Object obj) {
        if (obj == null) {
            return 0L;
        }
        long j = Refl.getLong(obj, "user_id");
        if (j > 0) {
            return j;
        }
        long j2 = Refl.getLong(obj, "channel_id");
        if (j2 > 0) {
            return -j2;
        }
        long j3 = Refl.getLong(obj, "chat_id");
        return j3 > 0 ? -j3 : Refl.getLong(obj, "id");
    }

    private Object buildOwnerPeer(long j) {
        if (j >= 0) {
            return buildPeerUser(j);
        }
        try {
            Class<?> cls = Refl.cls(TL_PEER_CHANNEL);
            if (cls == null) {
                return null;
            }
            Object newInstance = cls.newInstance();
            Refl.setNumeric(newInstance, "channel_id", -j);
            return newInstance;
        } catch (Throwable unused) {
            return null;
        }
    }

    private boolean isFirstPage(Object obj) {
        Object obj2 = Refl.get(obj, "offset");
        if (obj2 == null) {
            return true;
        }
        return obj2 instanceof CharSequence ? ((CharSequence) obj2).length() == 0 : !(obj2 instanceof Number) || ((Number) obj2).longValue() == 0;
    }

    private long peerUid(Object obj) {
        if (obj == null) {
            return 0L;
        }
        long j = Refl.getLong(obj, "user_id");
        return j > 0 ? j : Refl.getLong(obj, "id");
    }

    private void handleWear(Object[] objArr, int i, Object obj) {
        long extractCollectibleId = extractCollectibleId(obj, 0);
        if (extractCollectibleId <= 0) {
            Identity identity = this.identity;
            if (identity == null || !identity.isWearActive()) {
                return;
            }
            this.wearReqSeen++;
            try {
                this.identity.setWear(0L, null);
                Store store = this.store;
                if (store != null) {
                    this.lastWearStatus = store.saveWear(0L, null);
                }
                Notifier notifier = this.notifier;
                if (notifier != null) {
                    notifier.refresh();
                }
                this.wearCleared++;
                this.lastWearCid = 0L;
                return;
            } catch (Throwable th) {
                this.lastError = "wearclear: " + Main.stringify(th);
                return;
            }
        }
        Object findInjectedGiftByCid = findInjectedGiftByCid(extractCollectibleId);
        if (findInjectedGiftByCid == null) {
            return;
        }
        this.wearReqSeen++;
        try {
            JSONObject computeWearData = computeWearData(findInjectedGiftByCid);
            Identity identity2 = this.identity;
            if (identity2 != null) {
                identity2.setWear(extractCollectibleId, computeWearData);
            }
            Store store2 = this.store;
            if (store2 != null) {
                this.lastWearStatus = store2.saveWear(extractCollectibleId, computeWearData);
            }
            Notifier notifier2 = this.notifier;
            if (notifier2 != null) {
                notifier2.refresh();
            }
            this.wearApplied++;
            this.lastWearCid = extractCollectibleId;
        } catch (Throwable th2) {
            this.lastError = "wear: " + Main.stringify(th2);
        }
        Object makeFakeSuccessWrapper = makeFakeSuccessWrapper(objArr[i], false);
        if (makeFakeSuccessWrapper != null) {
            objArr[i] = makeFakeSuccessWrapper;
        }
    }

    private long extractCollectibleId(Object obj, int i) {
        if (obj != null && i <= 3) {
            long j = Refl.getLong(obj, "collectible_id");
            if (j > 0) {
                return j;
            }
            String[] strArr = {"emoji_status", "status", "input_status", "emoticon"};
            for (int i2 = 0; i2 < 4; i2++) {
                Object obj2 = Refl.get(obj, strArr[i2]);
                if (obj2 != null) {
                    long extractCollectibleId = extractCollectibleId(obj2, i + 1);
                    if (extractCollectibleId > 0) {
                        return extractCollectibleId;
                    }
                }
            }
            if (i > 0) {
                return 0L;
            }
            try {
                for (Field field : obj.getClass().getFields()) {
                    String lowerCase = field.getName().toLowerCase();
                    if (lowerCase.contains("emoji") || lowerCase.contains("status") || lowerCase.contains("collectible")) {
                        try {
                            long extractCollectibleId2 = extractCollectibleId(field.get(obj), i + 1);
                            if (extractCollectibleId2 > 0) {
                                return extractCollectibleId2;
                            }
                        } catch (Throwable unused) {
                            continue;
                        }
                    }
                }
            } catch (Throwable unused2) {
            }
        }
        return 0L;
    }

    private Object findInjectedGiftByCid(long j) {
        for (Inj inj : injectedList()) {
            if (inj.inner != null && inj.giftId == j) {
                return inj.inner;
            }
        }
        return null;
    }

    private JSONObject computeWearData(Object obj) {
        long j;
        long j2;
        long j3;
        JSONObject jSONObject = new JSONObject();
        jput(jSONObject, "title", strOf(Refl.get(obj, "title")));
        jput(jSONObject, "slug", strOf(Refl.get(obj, "slug")));
        jput(jSONObject, "collectible_id", Refl.getLong(obj, "id"));
        Object obj2 = Refl.get(obj, "attributes");
        if (obj2 instanceof List) {
            j2 = 0;
            j3 = 0;
            for (Object obj3 : (List) obj2) {
                if (obj3 != null) {
                    String[] strArr = {"center_color", "edge_color", "pattern_color", "text_color"};
                    for (int i = 0; i < 4; i++) {
                        String str = strArr[i];
                        long j4 = Refl.getLong(obj3, str);
                        if (j4 != 0) {
                            jput(jSONObject, str, j4);
                        }
                    }
                    Object obj4 = Refl.get(obj3, "document");
                    if (obj4 != null) {
                        long j5 = Refl.getLong(obj4, "id");
                        if (j5 > 0) {
                            if (obj3.getClass().getSimpleName().toLowerCase().contains("pattern") && j3 <= 0) {
                                j3 = j5;
                            } else if (j2 <= 0) {
                                j2 = j5;
                            }
                        }
                    }
                }
            }
            j = 0;
        } else {
            j = 0;
            j2 = 0;
            j3 = 0;
        }
        if (j2 <= j) {
            long docIdOf = docIdOf(Refl.get(obj, "sticker"));
            if (docIdOf <= j) {
                docIdOf = docIdOf(Refl.get(obj, "document"));
            }
            if (docIdOf > j) {
                j2 = docIdOf;
            }
        }
        if (j2 > j) {
            jput(jSONObject, "document_id", j2);
        }
        if (j3 > j) {
            jput(jSONObject, "pattern_document_id", j3);
        }
        return jSONObject;
    }

    private static long docIdOf(Object obj) {
        if (obj == null) {
            return 0L;
        }
        return Refl.getLong(obj, "id");
    }

    private static String strOf(Object obj) {
        return obj == null ? "" : obj.toString();
    }

    private static void jput(JSONObject jSONObject, String str, long j) {
        try {
            jSONObject.put(str, j);
        } catch (Throwable unused) {
        }
    }

    private static void jput(JSONObject jSONObject, String str, String str2) {
        try {
            jSONObject.put(str, str2);
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Object invokeOriginal(Object obj, Method method, Object[] objArr) {
        if (obj == null) {
            return null;
        }
        try {
            return method.invoke(obj, objArr);
        } catch (Throwable th) {
            this.lastError = "coDelegate: " + Main.stringify(th);
            return null;
        }
    }

    private Object makeFakeSuccessWrapper(final Object obj, final boolean z) {
        try {
            return Proxy.newProxyInstance(this.reqDelegateCls.getClassLoader(), new Class[]{this.reqDelegateCls}, new InvocationHandler() { // from class: com.eblannft.core.GiftHook.28
                @Override // java.lang.reflect.InvocationHandler
                public Object invoke(Object obj2, Method method, Object[] objArr) throws Throwable {
                    if ("run".equals(method.getName()) && objArr != null && objArr.length >= 2 && objArr[1] != null) {
                        try {
                            Object newBoolTrue = GiftHook.this.newBoolTrue();
                            if (newBoolTrue != null) {
                                objArr[0] = newBoolTrue;
                                objArr[1] = null;
                                if (z) {
                                    GiftHook.this.actionFaked++;
                                }
                            }
                        } catch (Throwable th) {
                            GiftHook.this.lastError = "fakewrap: " + Main.stringify(th);
                        }
                    }
                    return GiftHook.this.invokeOriginal(obj, method, objArr);
                }
            });
        } catch (Throwable th) {
            this.lastError = "fakeproxy: " + Main.stringify(th);
            return null;
        }
    }

    private Object makeFakeResponseWrapper(final Object obj, final String str) {
        try {
            return Proxy.newProxyInstance(this.reqDelegateCls.getClassLoader(), new Class[]{this.reqDelegateCls}, new InvocationHandler() { // from class: com.eblannft.core.GiftHook.29
                @Override // java.lang.reflect.InvocationHandler
                public Object invoke(Object obj2, Method method, Object[] objArr) throws Throwable {
                    if ("run".equals(method.getName()) && objArr != null && objArr.length >= 2 && objArr[1] != null) {
                        try {
                            Object newInstance = Refl.newInstance(str);
                            if (newInstance == null) {
                                newInstance = GiftHook.this.newBoolTrue();
                            }
                            if (newInstance != null) {
                                objArr[0] = newInstance;
                                objArr[1] = null;
                                GiftHook.this.actionFaked++;
                            }
                        } catch (Throwable th) {
                            GiftHook.this.lastError = "fakewrap2: " + Main.stringify(th);
                        }
                    }
                    return GiftHook.this.invokeOriginal(obj, method, objArr);
                }
            });
        } catch (Throwable th) {
            this.lastError = "fakeproxy2: " + Main.stringify(th);
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Object newBoolTrue() {
        try {
            Class<?> cls = Refl.cls(TL_BOOL_TRUE);
            if (cls == null) {
                return null;
            }
            return cls.newInstance();
        } catch (Throwable unused) {
            return null;
        }
    }

    private boolean isSelf(Object obj) {
        if (obj == null) {
            return false;
        }
        if (obj.getClass().getSimpleName().toLowerCase().contains("self")) {
            return true;
        }
        long j = Refl.getLong(obj, "user_id");
        return j > 0 && j == this.myId;
    }

    private Object makeWrapper(final Object obj, final boolean z) {
        try {
            return Proxy.newProxyInstance(this.reqDelegateCls.getClassLoader(), new Class[]{this.reqDelegateCls}, new InvocationHandler() { // from class: com.eblannft.core.GiftHook.30
                @Override // java.lang.reflect.InvocationHandler
                public Object invoke(Object obj2, Method method, Object[] objArr) throws Throwable {
                    if ("run".equals(method.getName()) && objArr != null && objArr.length >= 2) {
                        try {
                            Object obj3 = objArr[0];
                            if (objArr[1] == null && obj3 != null) {
                                GiftHook.this.inject(obj3, z);
                            }
                        } catch (Throwable th) {
                            GiftHook.this.lastError = "wrap: " + Main.stringify(th);
                        }
                    }
                    return GiftHook.this.invokeOriginal(obj, method, objArr);
                }
            });
        } catch (Throwable th) {
            this.lastError = "proxy: " + Main.stringify(th);
            return null;
        }
    }

    private Object makeForeignWrapper(final Object obj, final long j, final boolean z) {
        GiftHook giftHook;
        try {
            giftHook = this;
            try {
                return Proxy.newProxyInstance(giftHook.reqDelegateCls.getClassLoader(), new Class[]{giftHook.reqDelegateCls}, new InvocationHandler() { // from class: com.eblannft.core.GiftHook.31
                    @Override // java.lang.reflect.InvocationHandler
                    public Object invoke(Object obj2, Method method, Object[] objArr) throws Throwable {
                        if ("run".equals(method.getName()) && objArr != null && objArr.length >= 2) {
                            try {
                                Object obj3 = objArr[0];
                                if (objArr[1] == null && obj3 != null) {
                                    GiftHook.this.injectForeign(obj3, j, z);
                                }
                            } catch (Throwable th) {
                                GiftHook.this.lastError = "fwrap: " + Main.stringify(th);
                            }
                        }
                        return GiftHook.this.invokeOriginal(obj, method, objArr);
                    }
                });
            } catch (Throwable th) {
                th = th;
                giftHook.lastError = "fproxy: " + Main.stringify(th);
                return null;
            }
        } catch (Throwable th2) {
            th = th2;
            giftHook = this;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void injectForeign(Object obj, long j, boolean z) {
        this.foreignInjectCalls++;
        try {
            Object obj2 = Refl.get(obj, "gifts");
            if (!(obj2 instanceof List)) {
                obj2 = findGiftsList(obj);
            }
            if (obj2 instanceof List) {
                List<Object> list = (List) obj2;
                SyncClient syncClient = this.sync;
                JSONObject cachedRecord = syncClient == null ? null : syncClient.getCachedRecord(j);
                if (cachedRecord == null) {
                    return;
                }
                List<Object> foreignWrappersFor = foreignWrappersFor(j, cachedRecord);
                if (!foreignWrappersFor.isEmpty() && z) {
                    HashSet hashSet = new HashSet();
                    Iterator<Object> it = foreignWrappersFor.iterator();
                    while (it.hasNext()) {
                        Object obj3 = Refl.get(it.next(), "gift");
                        long j2 = obj3 == null ? 0L : Refl.getLong(obj3, "id");
                        if (j2 > 0 && isUnique(obj3)) {
                            hashSet.add(Long.valueOf(j2));
                        }
                    }
                    boolean optBoolean = cachedRecord.optBoolean("hide_official_gifts", false);
                    int i = 0;
                    for (int size = list.size() - 1; size >= 0; size--) {
                        Object obj4 = Refl.get(list.get(size), "gift");
                        long j3 = obj4 == null ? 0L : Refl.getLong(obj4, "id");
                        boolean z2 = j3 > 0 && hashSet.contains(Long.valueOf(j3));
                        if (z2 || (optBoolean && !z2)) {
                            list.remove(size);
                            i++;
                        }
                    }
                    int i2 = 0;
                    for (Object obj5 : foreignWrappersFor) {
                        if (obj5 != null && !containsSameRef(list, obj5)) {
                            list.add(findInsertIndexBySort(list, obj5), obj5);
                            i2++;
                        }
                    }
                    int i3 = i2 - i;
                    if (i3 != 0) {
                        long j4 = this.foreignInjected;
                        if (i2 <= 0) {
                            i2 = 0;
                        }
                        this.foreignInjected = j4 + i2;
                        Refl.setNumeric(obj, "count", Math.max(0L, Refl.getLong(obj, "count") + i3));
                    }
                    try {
                        JSONArray optJSONArray = cachedRecord.optJSONArray("gifts");
                        ArrayList arrayList = new ArrayList();
                        if (optJSONArray != null) {
                            for (int i4 = 0; i4 < optJSONArray.length(); i4++) {
                                JSONObject optJSONObject = optJSONArray.optJSONObject(i4);
                                if (optJSONObject != null) {
                                    arrayList.add(optJSONObject);
                                }
                            }
                        }
                        injectSenderUsers(obj, arrayList);
                    } catch (Throwable unused) {
                    }
                }
            }
        } catch (Throwable th) {
            this.lastError = "injectForeign: " + Main.stringify(th);
        }
    }

    private void injectSenderUsers(Object obj, List<JSONObject> list) {
        String optString;
        Object obj2 = Refl.get(obj, "users");
        if (obj2 instanceof List) {
            List list2 = (List) obj2;
            for (JSONObject jSONObject : list) {
                if (jSONObject != null) {
                    JSONObject optJSONObject = jSONObject.optJSONObject("identity_config");
                    long optLong = optJSONObject != null ? optJSONObject.optLong("from_user_id", 0L) : 0L;
                    if (optLong > 0 && (optString = jSONObject.optString("custom_from_name", "")) != null && !optString.trim().isEmpty()) {
                        Iterator it = list2.iterator();
                        while (true) {
                            if (it.hasNext()) {
                                if (Refl.getLong(it.next(), "id") == optLong) {
                                    break;
                                }
                            } else if (cachedUser(optLong) == null) {
                                String optString2 = jSONObject.optString("custom_from_username", "");
                                if (optString2 != null && !optString2.trim().isEmpty()) {
                                    resolveSender(optLong, optString2);
                                }
                                Object buildSenderUser = buildSenderUser(optLong, optString.trim(), optString2);
                                if (buildSenderUser != null) {
                                    list2.add(buildSenderUser);
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    private void resolveSender(long j, String str) {
        if (j <= 0 || str == null) {
            return;
        }
        final String trim = str.trim();
        if (trim.startsWith("@")) {
            trim = trim.substring(1);
        }
        if (!trim.isEmpty() && this.resolveTried.add(Long.valueOf(j))) {
            Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.GiftHook.32
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        GiftHook.this.doResolveSender(trim);
                    } catch (Throwable th) {
                        GiftHook.this.lastError = "resolve: " + Main.stringify(th);
                    }
                }
            }, "eblannft-resolve");
            thread.setDaemon(true);
            thread.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doResolveSender(String str) {
        Object newInstance;
        Object callStatic = Refl.callStatic(CONN, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(Refl.staticInt(UC, "selectedAccount", 0))});
        if (callStatic == null || (newInstance = Refl.newInstance("org.telegram.tgnet.TLRPC$TL_contacts_resolveUsername")) == null) {
            return;
        }
        Refl.setString(newInstance, "username", str);
        Object newProxyInstance = Proxy.newProxyInstance(this.reqDelegateCls.getClassLoader(), new Class[]{this.reqDelegateCls}, new InvocationHandler() { // from class: com.eblannft.core.GiftHook.33
            @Override // java.lang.reflect.InvocationHandler
            public Object invoke(Object obj, Method method, Object[] objArr) {
                Object obj2;
                try {
                    if (!"run".equals(method.getName()) || objArr == null || objArr.length < 1 || (obj2 = objArr[0]) == null) {
                        return null;
                    }
                    Object obj3 = Refl.get(obj2, "users");
                    if (!(obj3 instanceof List) || ((List) obj3).isEmpty()) {
                        return null;
                    }
                    Object callStatic2 = Refl.callStatic(GiftHook.MC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(Refl.staticInt(GiftHook.UC, "selectedAccount", 0))});
                    if (callStatic2 == null) {
                        return null;
                    }
                    Refl.call(callStatic2, "putUsers", new Class[]{ArrayList.class, Boolean.TYPE}, new Object[]{new ArrayList((List) obj3), Boolean.FALSE});
                    return null;
                } catch (Throwable th) {
                    GiftHook.this.lastError = "resolveCb: " + Main.stringify(th);
                    return null;
                }
            }
        });
        for (Method method : callStatic.getClass().getMethods()) {
            if (method.getName().equals("sendRequest")) {
                Class<?>[] parameterTypes = method.getParameterTypes();
                if (parameterTypes.length == 2 && parameterTypes[1] == this.reqDelegateCls) {
                    try {
                        method.setAccessible(true);
                        method.invoke(callStatic, newInstance, newProxyInstance);
                        return;
                    } catch (Throwable th) {
                        this.lastError = "resolveSend: " + Main.stringify(th);
                    }
                }
            }
        }
    }

    private Object cachedUser(long j) {
        if (j <= 0) {
            return null;
        }
        try {
            Object callStatic = Refl.callStatic(MC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(Refl.staticInt(UC, "selectedAccount", 0))});
            if (callStatic == null) {
                return null;
            }
            return Refl.call(callStatic, "getUser", new Class[]{Long.class}, new Object[]{Long.valueOf(j)});
        } catch (Throwable unused) {
            return null;
        }
    }

    private Object buildSenderUser(long j, String str, String str2) {
        long j2;
        try {
            Class<?> cls = Refl.cls("org.telegram.tgnet.TLRPC$TL_user");
            if (cls == null) {
                return null;
            }
            Object newInstance = cls.newInstance();
            Refl.setNumeric(newInstance, "id", j);
            String str3 = "";
            int indexOf = str.indexOf(32);
            if (indexOf > 0) {
                String trim = str.substring(0, indexOf).trim();
                String trim2 = str.substring(indexOf + 1).trim();
                str = trim;
                str3 = trim2;
            }
            Refl.setString(newInstance, "first_name", str);
            if (str3.isEmpty()) {
                j2 = 2;
            } else {
                Refl.setString(newInstance, "last_name", str3);
                j2 = 6;
            }
            if (str2 != null) {
                String trim3 = str2.trim();
                if (trim3.startsWith("@")) {
                    trim3 = trim3.substring(1);
                }
                if (!trim3.isEmpty()) {
                    Refl.setString(newInstance, "username", trim3);
                    j2 |= 8;
                }
            }
            Refl.setNumeric(newInstance, "flags", j2);
            try {
                Refl.setObject(newInstance, "min", Boolean.TRUE);
            } catch (Throwable unused) {
            }
            return newInstance;
        } catch (Throwable unused2) {
            return null;
        }
    }

    private static boolean isUnique(Object obj) {
        return obj != null && obj.getClass().getSimpleName().toLowerCase().contains("unique");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public List<Object> foreignWrappersFor(long j, JSONObject jSONObject) {
        List<Object> foreignWrappersForLocked;
        synchronized (this.foreignCache) {
            foreignWrappersForLocked = foreignWrappersForLocked(j, jSONObject);
        }
        return foreignWrappersForLocked;
    }

    private List<Object> foreignWrappersForLocked(long j, JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray("gifts");
        if (optJSONArray == null || optJSONArray.length() == 0) {
            return Collections.emptyList();
        }
        String foreignSig = foreignSig(optJSONArray);
        ForeignCache foreignCache = this.foreignCache.get(Long.valueOf(j));
        if (foreignCache != null && foreignCache.sig.equals(foreignSig)) {
            return foreignCache.wrappers;
        }
        HashMap<String, Object> hashMap = foreignCache != null ? foreignCache.byB64 : null;
        ArrayList arrayList = new ArrayList();
        HashMap<String, Object> hashMap2 = new HashMap<>();
        for (int i = 0; i < optJSONArray.length(); i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                String optString = optJSONObject.optString("b64", "");
                if (optString == null || optString.isEmpty()) {
                    optString = optJSONObject.optString("payload_b64", "");
                }
                if (optString != null && optString.length() >= 16) {
                    Object obj = hashMap != null ? hashMap.get(optString) : null;
                    if (obj == null && (obj = GiftCodec.deserialize(optString)) == null) {
                        this.lastError = "fcodec: " + GiftCodec.lastError;
                    } else {
                        try {
                            enrich(obj, optJSONObject, j);
                        } catch (Throwable th) {
                            this.lastError = "fenrich: " + Main.stringify(th);
                        }
                        arrayList.add(obj);
                        hashMap2.put(optString, obj);
                    }
                }
            }
        }
        ForeignCache foreignCache2 = new ForeignCache();
        foreignCache2.sig = foreignSig;
        foreignCache2.recordVersion = jSONObject.optLong("updated_at", 0L);
        foreignCache2.giftCount = optJSONArray.length();
        foreignCache2.wrappers = arrayList;
        foreignCache2.byB64 = hashMap2;
        this.foreignCache.put(Long.valueOf(j), foreignCache2);
        return arrayList;
    }

    private static String foreignSig(JSONArray jSONArray) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < jSONArray.length(); i++) {
            JSONObject optJSONObject = jSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                sb.append(optJSONObject.optLong("unique_id", 0L)).append(':').append(optJSONObject.optString("slug", ""));
                JSONObject optJSONObject2 = optJSONObject.optJSONObject("identity_config");
                sb.append('|').append(optJSONObject2 != null ? optJSONObject2.optLong("from_user_id", 0L) : 0L);
                sb.append('|').append(optJSONObject.optLong("custom_date_ts", 0L));
                sb.append('|').append(optJSONObject.optString("custom_comment", ""));
                JSONObject optJSONObject3 = optJSONObject.optJSONObject("value_config");
                sb.append('|').append(optJSONObject3 != null ? optJSONObject3.optString("amount", "") : "");
                JSONObject optJSONObject4 = optJSONObject.optJSONObject("resale_config");
                sb.append('|').append(optJSONObject4 != null ? optJSONObject4.toString() : "");
                sb.append('|').append(optJSONObject.optString("ton_address", ""));
                sb.append(',');
            }
        }
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:104:0x0199, code lost:
    
        if (r2 > r20.maxInjectMs) goto L88;
     */
    /* JADX WARN: Code restructure failed: missing block: B:10:0x0049, code lost:
    
        if (r2 > r20.maxInjectMs) goto L11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:11:0x004b, code lost:
    
        r20.maxInjectMs = r2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x004d, code lost:
    
        r20.totalInjectMs += r2;
     */
    /* JADX WARN: Code restructure failed: missing block: B:13:0x0052, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:0x0069, code lost:
    
        if (r2 > r20.maxInjectMs) goto L11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x00b7, code lost:
    
        if (r2 > r20.maxInjectMs) goto L11;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x01d2, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void inject(Object obj, boolean z) {
        long j;
        long j2;
        long nanoTime;
        this.injectCalls++;
        long nanoTime2 = System.nanoTime();
        try {
            Object obj2 = Refl.get(obj, "gifts");
            if (!(obj2 instanceof List)) {
                obj2 = findGiftsList(obj);
            }
            if (obj2 instanceof List) {
                List<Object> list = (List) obj2;
                List<Inj> injectedList = injectedList();
                if (injectedList.isEmpty()) {
                    nanoTime = (System.nanoTime() - nanoTime2) / 1000000;
                } else {
                    Store store = this.store;
                    boolean z2 = store != null && store.isHideOfficialGifts();
                    try {
                        if (z) {
                            long j3 = 1000000;
                            int size = list.size();
                            Store store2 = this.store;
                            int removeExistingUniqueByIds = removeExistingUniqueByIds(list, injectedList) + ((store2 == null || !store2.isHideOfficialGifts()) ? 0 : stripNonOurs(list, injectedList));
                            int i = 0;
                            for (Inj inj : injectedList) {
                                j = j3;
                                try {
                                    if (inj.wrapper != null && !containsSameRef(list, inj.wrapper)) {
                                        list.add(findInsertIndexBySort(list, inj.wrapper), inj.wrapper);
                                        i++;
                                    }
                                    j3 = j;
                                } catch (Throwable th) {
                                    th = th;
                                    this.lastError = "inject: " + Main.stringify(th);
                                }
                            }
                            j = j3;
                            this.lastInjectDiag = "before=" + size + " removed=" + removeExistingUniqueByIds + " added=" + i + " after=" + list.size() + " mine=" + injectedList.size();
                            try {
                                ArrayList arrayList = new ArrayList();
                                for (Inj inj2 : injectedList) {
                                    if (inj2.entry != null) {
                                        arrayList.add(inj2.entry);
                                    }
                                }
                                injectSenderUsers(obj, arrayList);
                            } catch (Throwable unused) {
                            }
                            this.haveInjectedSelf = true;
                            int i2 = i - removeExistingUniqueByIds;
                            if (i2 != 0) {
                                this.injectedTotal += i > 0 ? i : 0;
                                Refl.setNumeric(obj, "count", Math.max(0L, Refl.getLong(obj, "count") + i2));
                            }
                            long nanoTime3 = (System.nanoTime() - nanoTime2) / j;
                        } else {
                            int stripNonOurs = z2 ? stripNonOurs(list, injectedList) : 0;
                            if (stripNonOurs != 0) {
                                try {
                                    j2 = 1000000;
                                    Refl.setNumeric(obj, "count", Math.max(0L, Refl.getLong(obj, "count") - stripNonOurs));
                                } catch (Throwable th2) {
                                    th = th2;
                                    j = 1000000;
                                    try {
                                        this.lastError = "inject: " + Main.stringify(th);
                                    } finally {
                                        long j4 = (System.nanoTime() - nanoTime2) / j;
                                        if (j4 > this.maxInjectMs) {
                                            this.maxInjectMs = j4;
                                        }
                                        this.totalInjectMs += j4;
                                    }
                                }
                            } else {
                                j2 = 1000000;
                            }
                            this.lastInjectDiag = "page>1 strip=" + stripNonOurs;
                            nanoTime = (System.nanoTime() - nanoTime2) / j2;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                    }
                }
            } else {
                this.lastError = "no gifts list in " + obj.getClass().getSimpleName();
                nanoTime = (System.nanoTime() - nanoTime2) / 1000000;
            }
        } catch (Throwable th4) {
            th = th4;
            j = 1000000;
        }
    }

    private int stripNonOurs(List<Object> list, List<Inj> list2) {
        HashSet hashSet = new HashSet();
        for (Inj inj : list2) {
            if (inj.giftId > 0) {
                hashSet.add(Long.valueOf(inj.giftId));
            }
        }
        int i = 0;
        for (int size = list.size() - 1; size >= 0; size--) {
            Object obj = Refl.get(list.get(size), "gift");
            long j = obj == null ? 0L : Refl.getLong(obj, "id");
            if (j <= 0 || !hashSet.contains(Long.valueOf(j))) {
                list.remove(size);
                i++;
            }
        }
        return i;
    }

    private int removeExistingUniqueByIds(List<Object> list, List<Inj> list2) {
        HashSet hashSet = new HashSet();
        for (Inj inj : list2) {
            if (inj.unique && inj.giftId > 0) {
                hashSet.add(Long.valueOf(inj.giftId));
            }
        }
        int i = 0;
        if (hashSet.isEmpty()) {
            return 0;
        }
        for (int size = list.size() - 1; size >= 0; size--) {
            Object obj = Refl.get(list.get(size), "gift");
            long j = obj == null ? 0L : Refl.getLong(obj, "id");
            if (j > 0 && hashSet.contains(Long.valueOf(j))) {
                list.remove(size);
                i++;
            }
        }
        return i;
    }

    private static boolean containsSameRef(List<Object> list, Object obj) {
        for (int i = 0; i < list.size(); i++) {
            if (list.get(i) == obj) {
                return true;
            }
        }
        return false;
    }

    private int findInsertIndexBySort(List<Object> list, Object obj) {
        long[] sortKey = sortKey(obj);
        int size = list.size();
        for (int i = 0; i < size; i++) {
            if (compareKey(sortKey(list.get(i)), sortKey) > 0) {
                return i;
            }
        }
        return size;
    }

    private long[] sortKey(Object obj) {
        long j = isPinned(obj) ? 0L : 1L;
        long j2 = isHidden(obj) ? 1L : 0L;
        long orderHint = orderHint(obj);
        if (orderHint == 0) {
            orderHint = 1000000000;
        }
        return new long[]{j, j2, orderHint, -Refl.getLong(obj, "date")};
    }

    private static int compareKey(long[] jArr, long[] jArr2) {
        for (int i = 0; i < jArr.length && i < jArr2.length; i++) {
            long j = jArr[i];
            long j2 = jArr2[i];
            if (j < j2) {
                return -1;
            }
            if (j > j2) {
                return 1;
            }
        }
        return 0;
    }

    private static boolean isPinned(Object obj) {
        for (String str : PIN_FIELDS) {
            Boolean boolOf = boolOf(Refl.get(obj, str));
            if (boolOf != null) {
                return boolOf.booleanValue();
            }
        }
        return false;
    }

    private static boolean isHidden(Object obj) {
        for (String str : HIDE_FIELDS) {
            Boolean boolOf = boolOf(Refl.get(obj, str));
            if (boolOf != null) {
                return boolOf.booleanValue();
            }
        }
        return false;
    }

    private static long orderHint(Object obj) {
        for (String str : ORDER_FIELDS) {
            long j = Refl.getLong(obj, str);
            if (j != 0) {
                return j;
            }
        }
        return 0L;
    }

    private static Boolean boolOf(Object obj) {
        if (obj instanceof Boolean) {
            return (Boolean) obj;
        }
        return null;
    }

    private static void setPinned(Object obj, boolean z) {
        for (String str : PIN_FIELDS) {
            Refl.setObject(obj, str, Boolean.valueOf(z));
        }
    }

    private Object findGiftsList(Object obj) {
        Object obj2;
        try {
            for (Field field : obj.getClass().getFields()) {
                try {
                    Object obj3 = field.get(obj);
                    if ((obj3 instanceof List) && ((List) obj3).size() > 0 && (obj2 = ((List) obj3).get(0)) != null && obj2.getClass().getSimpleName().toLowerCase().contains("gift")) {
                        return obj3;
                    }
                } catch (Throwable unused) {
                }
            }
            return null;
        } catch (Throwable unused2) {
            return null;
        }
    }

    private List<Inj> injectedList() {
        List<Inj> list = this.injected;
        return list != null ? list : buildInjected();
    }

    /* JADX WARN: Can't wrap try/catch for region: R(13:26|(1:28)(1:57)|(1:56)(1:32)|(1:34)|(2:36|(3:38|39|40)(1:(1:42)))|(1:44)|45|46|47|(1:49)(1:52)|50|51|40) */
    /* JADX WARN: Code restructure failed: missing block: B:54:0x00ae, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:55:0x00af, code lost:
    
        r17.lastError = "enrich: " + com.eblannft.core.Main.stringify(r0);
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private synchronized List<Inj> buildInjected() {
        if (this.injected != null) {
            return this.injected;
        }
        HashMap hashMap = new HashMap();
        JSONObject[] jSONObjectArr = this.entries;
        int length = jSONObjectArr.length;
        int i = 0;
        while (true) {
            int i2 = 1;
            if (i >= length) {
                break;
            }
            String optString = jSONObjectArr[i].optString("b64", "");
            if (!optString.isEmpty()) {
                Integer num = (Integer) hashMap.get(optString);
                if (num != null) {
                    i2 = 1 + num.intValue();
                }
                hashMap.put(optString, Integer.valueOf(i2));
            }
            i++;
        }
        HashSet hashSet = new HashSet();
        ArrayList arrayList = new ArrayList();
        for (JSONObject jSONObject : this.entries) {
            String optString2 = jSONObject.optString("b64", "");
            Integer num2 = optString2.isEmpty() ? null : (Integer) hashMap.get(optString2);
            boolean z = num2 != null && num2.intValue() == 1;
            Object obj = z ? this.dzCache.get(optString2) : null;
            if (obj == null) {
                obj = GiftCodec.deserialize(optString2);
                if (obj == null) {
                    this.lastError = "codec: " + GiftCodec.lastError;
                } else if (z) {
                    this.dzCache.put(optString2, obj);
                }
            }
            if (z) {
                hashSet.add(optString2);
            }
            enrich(obj, jSONObject, this.myId);
            Object obj2 = Refl.get(obj, "gift");
            arrayList.add(new Inj(jSONObject, obj, obj2, obj2 == null ? 0L : Refl.getLong(obj2, "id"), isUnique(obj2)));
        }
        if (this.dzCache.size() > hashSet.size()) {
            this.dzCache.keySet().retainAll(hashSet);
        }
        this.injected = arrayList;
        return arrayList;
    }

    void warmInjection() {
        try {
            injectedList();
        } catch (Throwable th) {
            this.lastError = "warm: " + Main.stringify(th);
        }
    }

    private void enrich(Object obj, JSONObject jSONObject, long j) {
        char c;
        long j2;
        Object buildTextWithEntities;
        this.enriched++;
        Object obj2 = Refl.get(obj, "gift");
        long optLong = jSONObject.optLong("saved_id", 0L);
        if (optLong <= 0 && obj2 != null) {
            optLong = Refl.getLong(obj2, "id");
        }
        setSavedIdOnWrapper(obj, obj2, optLong);
        Object buildOwnerPeer = buildOwnerPeer(j);
        if (setOwner(obj, buildOwnerPeer, j) | setOwner(obj2, buildOwnerPeer, j)) {
            this.ownerSet++;
        }
        if (j == this.myId && jSONObject.optBoolean("upgradable", false)) {
            Refl.setObject(obj, "can_upgrade", Boolean.TRUE);
            long optLong2 = jSONObject.optLong("upgrade_stars", 0L);
            if (optLong2 > 0) {
                Refl.setNumeric(obj, "upgrade_stars", optLong2);
            }
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("value_config");
        if (obj2 != null && optJSONObject != null && applyValue(obj2, optJSONObject)) {
            this.valueSet++;
        }
        long optLong3 = jSONObject.optLong("custom_date_ts", 0L);
        if (optLong3 > 0) {
            Refl.setNumeric(obj, "date", optLong3);
        }
        if (jSONObject.has("pinned_override")) {
            setPinned(obj, jSONObject.optBoolean("pinned_override", false));
        }
        long optLong4 = jSONObject.optLong("order_hint", 0L);
        if (optLong4 != 0) {
            String[] strArr = ORDER_FIELDS;
            int length = strArr.length;
            int i = 0;
            while (true) {
                if (i >= length) {
                    break;
                }
                String str = strArr[i];
                if (Refl.get(obj, str) != null) {
                    Refl.setNumeric(obj, str, optLong4);
                    break;
                }
                i++;
            }
        }
        long j3 = Refl.getLong(obj, "flags");
        JSONObject optJSONObject2 = jSONObject.optJSONObject("identity_config");
        long optLong5 = optJSONObject2 != null ? optJSONObject2.optLong("from_user_id", 0L) : 0L;
        Object buildPeerUser = (optLong5 <= 0 || j != this.myId) ? null : buildPeerUser(optLong5);
        if (buildPeerUser != null) {
            String[] strArr2 = {"from_id", "fromId"};
            for (int i2 = 0; i2 < 2; i2++) {
                Refl.setObject(obj, strArr2[i2], buildPeerUser);
            }
            j2 = 2 | j3;
            c = 0;
        } else {
            c = 0;
            String[] strArr3 = {"from_id", "fromId", "saved_from_id", "savedFromId", "sender_id", "senderId", "sender"};
            for (int i3 = 0; i3 < 7; i3++) {
                Refl.setObject(obj, strArr3[i3], null);
            }
            j2 = (-3) & j3;
        }
        String optString = jSONObject.optString("custom_comment", "");
        if (optString != null && !optString.trim().isEmpty() && (buildTextWithEntities = buildTextWithEntities(optString)) != null) {
            String[] strArr4 = new String[2];
            strArr4[c] = "message";
            strArr4[1] = "text";
            for (int i4 = 0; i4 < 2; i4++) {
                if (Refl.setObject(obj, strArr4[i4], buildTextWithEntities)) {
                    c = 1;
                }
            }
            if (c != 0) {
                j2 |= 4;
            }
        }
        Refl.setNumeric(obj, "flags", j2);
        applyTonStorage(obj2, jSONObject, j);
        applyResale(obj2, jSONObject);
    }

    private void applyResale(Object obj, JSONObject jSONObject) {
        if (obj == null || !isUnique(obj)) {
            return;
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("resale_config");
        long optLong = optJSONObject != null ? optJSONObject.optLong("stars", 0L) : 0L;
        long optLong2 = optJSONObject != null ? optJSONObject.optLong("nanoton", 0L) : 0L;
        boolean z = false;
        if (optJSONObject != null && optJSONObject.optBoolean("ton_only", false)) {
            z = true;
        }
        long j = Refl.getLong(obj, "flags");
        if (optLong <= 0 && optLong2 <= 0) {
            Refl.setObject(obj, "resell_amount", null);
            Refl.setNumeric(obj, "resell_stars", 0L);
            Refl.setObject(obj, "resale_ton_only", Boolean.FALSE);
            Refl.setNumeric(obj, "flags", (-145) & j);
            return;
        }
        if (optLong <= 0) {
            optLong = Math.max(1L, Math.round((optLong2 / 1.0E9d) * STARS_PER_TON));
        }
        if (optLong2 <= 0) {
            optLong2 = Math.round((optLong / STARS_PER_TON) * 1.0E9d);
        }
        ArrayList arrayList = new ArrayList();
        Object newInstance = Refl.newInstance("org.telegram.tgnet.tl.TL_stars$TL_starsAmount");
        if (newInstance != null) {
            Refl.setNumeric(newInstance, "amount", optLong);
            arrayList.add(newInstance);
        }
        Object newInstance2 = Refl.newInstance("org.telegram.tgnet.tl.TL_stars$TL_starsTonAmount");
        if (newInstance2 != null) {
            Refl.setNumeric(newInstance2, "amount", optLong2);
            arrayList.add(newInstance2);
        }
        if (arrayList.isEmpty()) {
            return;
        }
        Refl.setObject(obj, "resell_amount", arrayList);
        Refl.setNumeric(obj, "resell_stars", optLong);
        Refl.setObject(obj, "resale_ton_only", z ? Boolean.TRUE : Boolean.FALSE);
        Refl.setNumeric(obj, "flags", z ? 144 | j : (16 | j) & (-129));
        this.resaleApplied++;
    }

    private void applyTonStorage(Object obj, JSONObject jSONObject, long j) {
        Object buildPeerUser;
        if (obj == null) {
            return;
        }
        String optString = jSONObject.optString("ton_address", "");
        String trim = optString == null ? "" : optString.trim();
        if (trim.isEmpty()) {
            Refl.setString(obj, "owner_address", "");
            Refl.setString(obj, "gift_address", "");
            Refl.setString(obj, "owner_name", "");
            Refl.setObject(obj, "host_id", null);
            return;
        }
        Refl.setString(obj, "owner_address", trim);
        Refl.setString(obj, "owner_name", trim);
        Refl.setString(obj, "gift_address", synthTonAddress(jSONObject, obj));
        if (j <= 0 || (buildPeerUser = buildPeerUser(j)) == null) {
            return;
        }
        Refl.setObject(obj, "host_id", buildPeerUser);
    }

    private String synthTonAddress(JSONObject jSONObject, Object obj) {
        Object obj2;
        String optString = jSONObject.optString("slug", "");
        if (optString.isEmpty() && obj != null && (obj2 = Refl.get(obj, "slug")) != null) {
            optString = obj2.toString();
        }
        String str = optString + ":" + jSONObject.optLong("unique_id", 0L);
        long j = 1125899906842597L;
        for (int i = 0; i < str.length(); i++) {
            j = (j * 31) + str.charAt(i);
        }
        return "EQ" + Long.toHexString(j & Long.MAX_VALUE) + Long.toHexString(Long.MAX_VALUE & (j * 2654435761L));
    }

    private Object buildTextWithEntities(String str) {
        try {
            Class<?> cls = Refl.cls("org.telegram.tgnet.TLRPC$TL_textWithEntities");
            if (cls == null) {
                return null;
            }
            Object newInstance = cls.newInstance();
            Refl.setString(newInstance, "text", str);
            try {
                Refl.setObject(newInstance, "entities", new ArrayList());
            } catch (Throwable unused) {
            }
            return newInstance;
        } catch (Throwable unused2) {
            return null;
        }
    }

    private boolean setOwner(Object obj, Object obj2, long j) {
        if (obj == null) {
            return false;
        }
        String[] strArr = {"owner_id", "owner", "ownerId"};
        boolean z = false;
        for (int i = 0; i < 3; i++) {
            String str = strArr[i];
            if ((obj2 != null && Refl.setObject(obj, str, obj2)) || Refl.setNumeric(obj, str, j)) {
                z = true;
            }
        }
        return z;
    }

    private Object buildPeerUser(long j) {
        try {
            Class<?> cls = Refl.cls(TL_PEER_USER);
            if (cls == null) {
                return null;
            }
            Object newInstance = cls.newInstance();
            Refl.setNumeric(newInstance, "user_id", j);
            return newInstance;
        } catch (Throwable unused) {
            return null;
        }
    }

    private boolean applyValue(Object obj, JSONObject jSONObject) {
        String optString = jSONObject.optString("amount", "");
        if (optString != null && !optString.trim().isEmpty()) {
            try {
                double parseDouble = Double.parseDouble(optString.trim().replace(",", "."));
                if (parseDouble <= 0.0d) {
                    return false;
                }
                long round = Math.round(parseDouble * 100.0d);
                if (round <= 0) {
                    return false;
                }
                String optString2 = jSONObject.optString("currency", "USD");
                if (optString2 == null) {
                    optString2 = "USD";
                }
                String upperCase = optString2.trim().toUpperCase();
                String str = (upperCase.equals("USD") || upperCase.equals("EUR") || upperCase.equals("RUB")) ? upperCase : "USD";
                boolean numeric = Refl.setNumeric(obj, "value_amount", round);
                if (Refl.setString(obj, "value_currency", str)) {
                    numeric = true;
                }
                long j = Refl.getLong(obj, "flags");
                if ((j & 256) == 0) {
                    Refl.setNumeric(obj, "flags", j | 256);
                }
                return numeric;
            } catch (Exception unused) {
            }
        }
        return false;
    }

    void uninstall() {
        Iterator<XC_MethodHook.Unhook> it = this.unhooks.iterator();
        while (it.hasNext()) {
            try {
                it.next().unhook();
            } catch (Throwable unused) {
            }
        }
        this.unhooks.clear();
        this.injected = null;
    }
}
