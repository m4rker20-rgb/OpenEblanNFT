package com.eblannft.core;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.WeakHashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class RemoteIdentity {
    private static final String AU = "org.telegram.messenger.AndroidUtilities";
    private static final String MC = "org.telegram.messenger.MessagesController";
    private static final String NC = "org.telegram.messenger.NotificationCenter";
    private static final long RESTAMP_THROTTLE_MS = 5000;
    private static final String STARS_CTRL = "org.telegram.ui.Stars.StarsController";
    private static final String TL_COLLECTIBLE = "org.telegram.tgnet.TLRPC$TL_emojiStatusCollectible";
    private static final String TL_USERNAME = "org.telegram.tgnet.TLRPC$TL_username";
    private static final String UC = "org.telegram.messenger.UserConfig";
    private final long myId;
    private final SyncClient sync;
    private final HashMap<Long, String> invalSig = new HashMap<>();
    long foreignInvalidations = 0;
    private final HashMap<Long, Object> statusCache = new HashMap<>();
    long applies = 0;
    long hits = 0;
    long announces = 0;
    String lastError = "";
    private final HashMap<Long, String> announceSig = new HashMap<>();
    private final HashMap<Long, Long> announceMs = new HashMap<>();
    private final HashMap<Long, Long> lastFullMs = new HashMap<>();
    private final ThreadLocal<Boolean> inAnnounce = new ThreadLocal<>();
    private final WeakHashMap<Object, long[]> applyState = new WeakHashMap<>();

    RemoteIdentity(long j, SyncClient syncClient) {
        this.myId = j;
        this.sync = syncClient;
    }

    /* JADX WARN: Removed duplicated region for block: B:31:0x006b A[ADDED_TO_REGION] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    void maybeApply(Object obj, boolean z) {
        boolean z2;
        boolean z3;
        long j;
        if (obj == null || this.sync == null) {
            return;
        }
        long uidOf = uidOf(obj);
        if (uidOf <= 0 || uidOf == this.myId) {
            return;
        }
        this.applies++;
        if (z) {
            try {
                this.sync.requestRemoteState(uidOf);
            } catch (Throwable th) {
                this.lastError = "maybeApply: " + Main.stringify(th);
                return;
            }
        }
        JSONObject cachedRecord = this.sync.getCachedRecord(uidOf);
        if (cachedRecord == null) {
            return;
        }
        long optLong = cachedRecord.optLong("updated_at", 0L);
        long currentTimeMillis = System.currentTimeMillis();
        synchronized (this.applyState) {
            long[] jArr = this.applyState.get(obj);
            if (jArr != null && jArr[0] == optLong) {
                z2 = false;
                if (jArr != null && currentTimeMillis - jArr[1] <= RESTAMP_THROTTLE_MS) {
                    z3 = false;
                    if (!z2 && !z3) {
                        j = 1;
                    }
                    j = 1;
                    this.applyState.put(obj, new long[]{optLong, currentTimeMillis});
                }
                z3 = true;
                if (!z2) {
                    j = 1;
                }
                j = 1;
                this.applyState.put(obj, new long[]{optLong, currentTimeMillis});
            }
            z2 = true;
            if (jArr != null) {
                z3 = false;
                if (!z2) {
                }
                j = 1;
                this.applyState.put(obj, new long[]{optLong, currentTimeMillis});
            }
            z3 = true;
            if (!z2) {
            }
            j = 1;
            this.applyState.put(obj, new long[]{optLong, currentTimeMillis});
        }
        if (z2 || z3) {
            boolean applyRecordToObj = applyRecordToObj(obj, cachedRecord);
            Object obj2 = Refl.get(obj, "user");
            if (obj2 != null && obj2 != obj && uidOf(obj2) == uidOf && applyRecordToObj(obj2, cachedRecord)) {
                applyRecordToObj = true;
            }
            if (applyRecordToObj) {
                this.hits += j;
            }
        }
        if (z2) {
            maybeInvalidateForeignGifts(uidOf, cachedRecord);
        }
        if (z) {
            maybeAnnounce(uidOf, cachedRecord, true);
        }
    }

    void onRecordPulled(final long j, final JSONObject jSONObject) {
        if (j <= 0 || j == this.myId || jSONObject == null) {
            return;
        }
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.RemoteIdentity.1
            @Override // java.lang.Runnable
            public void run() {
                boolean equals;
                Object call;
                try {
                    Object callStatic = Refl.callStatic(RemoteIdentity.MC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(Refl.staticInt(RemoteIdentity.UC, "selectedAccount", 0))});
                    if (callStatic != null) {
                        if (RemoteIdentity.hasUserIdentity(jSONObject) && (call = Refl.call(callStatic, "getUser", new Class[]{Long.TYPE}, new Object[]{Long.valueOf(j)})) != null) {
                            RemoteIdentity.this.applyRecordToObj(call, jSONObject);
                        }
                        Object call2 = Refl.call(callStatic, "getUserFull", new Class[]{Long.TYPE}, new Object[]{Long.valueOf(j)});
                        if (call2 != null) {
                            RemoteIdentity.this.applyRecordToObj(call2, jSONObject);
                            Object obj = Refl.get(call2, "user");
                            if (obj != null && obj != call2) {
                                RemoteIdentity.this.applyRecordToObj(obj, jSONObject);
                            }
                        }
                    }
                    RemoteIdentity.this.maybeInvalidateForeignGifts(j, jSONObject);
                    if (RemoteIdentity.hasUserIdentity(jSONObject)) {
                        synchronized (RemoteIdentity.this.announceSig) {
                            equals = RemoteIdentity.identitySig(jSONObject).equals(RemoteIdentity.this.announceSig.get(Long.valueOf(j)));
                        }
                        if (!equals) {
                            RemoteIdentity.this.announceNow(j);
                        }
                    }
                    RemoteIdentity.this.maybeAnnounce(j, jSONObject, false);
                } catch (Throwable th) {
                    RemoteIdentity.this.lastError = "onRecord: " + Main.stringify(th);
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
            this.lastError = "onRecordDispatch: " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void maybeAnnounce(long j, JSONObject jSONObject, boolean z) {
        if (!Boolean.TRUE.equals(this.inAnnounce.get()) && hasUserIdentity(jSONObject)) {
            String identitySig = identitySig(jSONObject);
            long currentTimeMillis = System.currentTimeMillis();
            synchronized (this.announceSig) {
                if (z) {
                    Long l = this.lastFullMs.get(Long.valueOf(j));
                    r3 = l == null || currentTimeMillis - l.longValue() > RESTAMP_THROTTLE_MS;
                    this.lastFullMs.put(Long.valueOf(j), Long.valueOf(currentTimeMillis));
                }
                boolean equals = identitySig.equals(this.announceSig.get(Long.valueOf(j)));
                if (r3 || !equals) {
                    Long l2 = this.announceMs.get(Long.valueOf(j));
                    if (l2 == null || currentTimeMillis - l2.longValue() >= 1500) {
                        this.announceSig.put(Long.valueOf(j), identitySig);
                        this.announceMs.put(Long.valueOf(j), Long.valueOf(currentTimeMillis));
                        scheduleAnnounce(j, 700L);
                    }
                }
            }
        }
    }

    private void scheduleAnnounce(final long j, long j2) {
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.RemoteIdentity.2
            @Override // java.lang.Runnable
            public void run() {
                RemoteIdentity.this.announceNow(j);
            }
        };
        try {
            if (Refl.cls(AU) != null) {
                Refl.callStatic(AU, "runOnUIThread", new Class[]{Runnable.class, Long.TYPE}, new Object[]{runnable, Long.valueOf(j2)});
            } else {
                runnable.run();
            }
        } catch (Throwable th) {
            this.lastError = "announceSetup: " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void announceNow(long j) {
        try {
            this.inAnnounce.set(Boolean.TRUE);
            JSONObject cachedRecord = this.sync.getCachedRecord(j);
            if (cachedRecord != null) {
                int staticInt = Refl.staticInt(UC, "selectedAccount", 0);
                Object callStatic = Refl.callStatic(MC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(staticInt)});
                if (callStatic != null) {
                    Object call = Refl.call(callStatic, "getUser", new Class[]{Long.TYPE}, new Object[]{Long.valueOf(j)});
                    if (call != null) {
                        applyRecordToObj(call, cachedRecord);
                    }
                    Object call2 = Refl.call(callStatic, "getUserFull", new Class[]{Long.TYPE}, new Object[]{Long.valueOf(j)});
                    if (call2 != null) {
                        applyRecordToObj(call2, cachedRecord);
                        Object obj = Refl.get(call2, "user");
                        if (obj != null && obj != call2) {
                            applyRecordToObj(obj, cachedRecord);
                        }
                    }
                    Object callStatic2 = Refl.callStatic(NC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(staticInt)});
                    if (callStatic2 != null) {
                        postNc(callStatic2, Refl.staticInt(NC, "updateInterfaces", 0), new Object[]{Integer.valueOf(Refl.staticInt(MC, "UPDATE_MASK_NAME", 2) | Refl.staticInt(MC, "UPDATE_MASK_EMOJI_STATUS", 524288))});
                        int staticInt2 = Refl.staticInt(NC, "userInfoDidLoad", 0);
                        if (staticInt2 > 0 && call2 != null) {
                            postNc(callStatic2, staticInt2, new Object[]{Long.valueOf(j), call2});
                        }
                        this.announces++;
                    }
                }
            }
        } finally {
            try {
            } finally {
            }
        }
    }

    private static void postNc(Object obj, int i, Object[] objArr) {
        if (i <= 0) {
            return;
        }
        Refl.call(obj, "postNotificationName", new Class[]{Integer.TYPE, Object[].class}, new Object[]{Integer.valueOf(i), objArr});
    }

    static boolean hasUserIdentity(JSONObject jSONObject) {
        if (jSONObject == null) {
            return false;
        }
        if (jSONObject.optBoolean("wear_active", false) && jSONObject.optLong("wear_collectible_id", 0L) > 0) {
            return true;
        }
        JSONObject optJSONObject = jSONObject.optJSONObject("username_state");
        if (optJSONObject != null && optJSONObject.optBoolean("enabled", false)) {
            return true;
        }
        JSONObject optJSONObject2 = jSONObject.optJSONObject("number_state");
        if (optJSONObject2 != null && optJSONObject2.optBoolean("enabled", false)) {
            return true;
        }
        JSONObject optJSONObject3 = jSONObject.optJSONObject("rating_state");
        return optJSONObject3 != null && optJSONObject3.optBoolean("enabled", false) && optJSONObject3.optInt("value", 0) > 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String identitySig(JSONObject jSONObject) {
        StringBuilder sb = new StringBuilder();
        sb.append(jSONObject.optBoolean("wear_active", false) ? jSONObject.optLong("wear_collectible_id", 0L) : 0L).append('|');
        JSONObject optJSONObject = jSONObject.optJSONObject("username_state");
        if (optJSONObject != null && optJSONObject.optBoolean("enabled", false)) {
            sb.append(optJSONObject.optJSONArray("tokens"));
        }
        sb.append('|');
        JSONObject optJSONObject2 = jSONObject.optJSONObject("number_state");
        if (optJSONObject2 != null && optJSONObject2.optBoolean("enabled", false)) {
            sb.append(optJSONObject2.optJSONArray("tokens"));
        }
        sb.append('|');
        JSONObject optJSONObject3 = jSONObject.optJSONObject("rating_state");
        if (optJSONObject3 != null && optJSONObject3.optBoolean("enabled", false)) {
            sb.append(optJSONObject3.optInt("value", 0));
        }
        return sb.toString();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean applyRecordToObj(Object obj, JSONObject jSONObject) {
        Object collectibleFor;
        long optLong = jSONObject.optLong("wear_collectible_id", 0L);
        boolean z = jSONObject.optBoolean("wear_active", false) && optLong > 0 && (collectibleFor = collectibleFor(optLong, jSONObject.optJSONObject("wear_status_data"))) != null && Refl.get(obj, "emoji_status") != collectibleFor && Refl.setObject(obj, "emoji_status", collectibleFor);
        JSONObject optJSONObject = jSONObject.optJSONObject("username_state");
        if (optJSONObject != null && optJSONObject.optBoolean("enabled", false) && applyUsernameTokensTo(obj, tokensOf(optJSONObject.optJSONArray("tokens"), false))) {
            z = true;
        }
        JSONObject optJSONObject2 = jSONObject.optJSONObject("number_state");
        if (optJSONObject2 != null && optJSONObject2.optBoolean("enabled", false)) {
            String[] strArr = tokensOf(optJSONObject2.optJSONArray("tokens"), true);
            if (strArr.length > 0 && applyNumberStrTo(obj, strArr[0])) {
                z = true;
            }
        }
        JSONObject optJSONObject3 = jSONObject.optJSONObject("rating_state");
        if (optJSONObject3 != null && optJSONObject3.optBoolean("enabled", false) && optJSONObject3.optInt("value", 0) > 0 && Rating.apply(obj, optJSONObject3.optInt("value", 0), optJSONObject3.optInt("level", 1), optJSONObject3.optInt("next_goal", 0))) {
            z = true;
        }
        int remoteGiftCount = SyncClient.remoteGiftCount(jSONObject);
        if (remoteGiftCount <= 0 || !bumpStargiftsCount(obj, remoteGiftCount)) {
            return z;
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void maybeInvalidateForeignGifts(final long j, JSONObject jSONObject) {
        if (SyncClient.remoteGiftCount(jSONObject) <= 0) {
            return;
        }
        String giftSig = giftSig(jSONObject);
        synchronized (this.invalSig) {
            if (giftSig.equals(this.invalSig.get(Long.valueOf(j)))) {
                return;
            }
            this.invalSig.put(Long.valueOf(j), giftSig);
            Runnable runnable = new Runnable() { // from class: com.eblannft.core.RemoteIdentity.3
                @Override // java.lang.Runnable
                public void run() {
                    Object valueOf;
                    try {
                        Object callStatic = Refl.callStatic(RemoteIdentity.STARS_CTRL, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(Refl.staticInt(RemoteIdentity.UC, "selectedAccount", 0))});
                        if (callStatic == null) {
                            return;
                        }
                        for (Method method : callStatic.getClass().getMethods()) {
                            if (method.getName().equals("invalidateProfileGifts") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 1) {
                                Class<?> cls = method.getParameterTypes()[0];
                                if (cls != Long.TYPE && cls != Long.class) {
                                    valueOf = Integer.valueOf((int) j);
                                    method.setAccessible(true);
                                    method.invoke(callStatic, valueOf);
                                    RemoteIdentity.this.foreignInvalidations++;
                                    return;
                                }
                                valueOf = Long.valueOf(j);
                                method.setAccessible(true);
                                method.invoke(callStatic, valueOf);
                                RemoteIdentity.this.foreignInvalidations++;
                                return;
                            }
                        }
                    } catch (Throwable th) {
                        RemoteIdentity.this.lastError = "finval: " + Main.stringify(th);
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
                this.lastError = "finvalSetup: " + Main.stringify(th);
            }
        }
    }

    private static String giftSig(JSONObject jSONObject) {
        JSONArray optJSONArray = jSONObject.optJSONArray("gifts");
        if (optJSONArray == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < optJSONArray.length(); i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null) {
                sb.append(optJSONObject.optLong("unique_id", 0L)).append(':').append(optJSONObject.optString("slug", "")).append(',');
            }
        }
        return sb.toString();
    }

    private boolean bumpStargiftsCount(Object obj, int i) {
        if (obj == null || i <= 0) {
            return false;
        }
        String lowerCase = obj.getClass().getName().toLowerCase();
        boolean z = (Refl.field(obj.getClass(), "stargifts_count") == null && Refl.field(obj.getClass(), "stargiftsCount") == null) ? false : true;
        if (!lowerCase.contains("userfull") && !z) {
            return false;
        }
        long j = i;
        if (j <= Math.max(Refl.getLong(obj, "stargifts_count"), Refl.getLong(obj, "stargiftsCount"))) {
            return false;
        }
        boolean numeric = Refl.setNumeric(obj, "stargifts_count", j);
        if (Refl.setNumeric(obj, "stargiftsCount", j)) {
            return true;
        }
        return numeric;
    }

    private long uidOf(Object obj) {
        long j = Refl.getLong(obj, "id");
        if (j > 0) {
            return j;
        }
        Object obj2 = Refl.get(obj, "user");
        if (obj2 != null) {
            long j2 = Refl.getLong(obj2, "id");
            if (j2 > 0) {
                return j2;
            }
        }
        return 0L;
    }

    private Object collectibleFor(long j, JSONObject jSONObject) {
        synchronized (this.statusCache) {
            Object obj = this.statusCache.get(Long.valueOf(j));
            if (obj != null) {
                return obj;
            }
            Object buildCollectible = buildCollectible(j, jSONObject);
            if (buildCollectible != null) {
                this.statusCache.put(Long.valueOf(j), buildCollectible);
            }
            return buildCollectible;
        }
    }

    private Object buildCollectible(long j, JSONObject jSONObject) {
        try {
            Class<?> cls = Refl.cls(TL_COLLECTIBLE);
            if (cls == null) {
                this.lastError = "no TL_emojiStatusCollectible";
                return null;
            }
            Object newInstance = cls.newInstance();
            Refl.setNumeric(newInstance, "collectible_id", j);
            Refl.setNumeric(newInstance, "until", 0L);
            if (jSONObject != null) {
                String[] strArr = {"center_color", "edge_color", "pattern_color", "text_color", "document_id", "pattern_document_id"};
                for (int i = 0; i < 6; i++) {
                    String str = strArr[i];
                    long optLong = jSONObject.optLong(str, 0L);
                    if (optLong != 0) {
                        Refl.setNumeric(newInstance, str, optLong);
                    }
                }
                String[] strArr2 = {"title", "slug"};
                for (int i2 = 0; i2 < 2; i2++) {
                    String str2 = strArr2[i2];
                    String optString = jSONObject.optString(str2, "");
                    if (optString != null && optString.length() > 0) {
                        Refl.setString(newInstance, str2, optString);
                    }
                }
            }
            return newInstance;
        } catch (Throwable th) {
            this.lastError = "buildCollectible: " + Main.stringify(th);
            return null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x0023  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x0043  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x006c A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:41:0x006d A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean applyUsernameTokensTo(Object obj, String[] strArr) {
        boolean z;
        int i;
        if (strArr == null || strArr.length == 0) {
            return false;
        }
        Object obj2 = Refl.get(obj, "usernames");
        if (obj2 == null) {
            ArrayList arrayList = new ArrayList();
            if (Refl.setObject(obj, "usernames", arrayList)) {
                obj2 = arrayList;
                z = true;
                if (obj2 instanceof List) {
                    List<Object> list = (List) obj2;
                    for (String str : strArr) {
                        if (ensureUsernameInList(list, str)) {
                            z = true;
                        }
                    }
                }
                String[] strArr2 = {"active_usernames", "editable_usernames"};
                for (i = 0; i < 2; i++) {
                    Object obj3 = Refl.get(obj, strArr2[i]);
                    if (obj3 instanceof List) {
                        List<Object> list2 = (List) obj3;
                        for (String str2 : strArr) {
                            if (ensureStringInList(list2, str2)) {
                                z = true;
                            }
                        }
                    }
                }
                if (Refl.setString(obj, "username", strArr[0])) {
                    return z;
                }
                return true;
            }
        }
        z = false;
        if (obj2 instanceof List) {
        }
        String[] strArr22 = {"active_usernames", "editable_usernames"};
        while (i < 2) {
        }
        if (Refl.setString(obj, "username", strArr[0])) {
        }
    }

    private boolean ensureUsernameInList(List<Object> list, String str) {
        if (str != null && !str.isEmpty()) {
            for (int i = 0; i < list.size(); i++) {
                Object obj = list.get(i);
                if (obj != null && Identity.normalizeUsername(str(Refl.get(obj, "username"))).equalsIgnoreCase(str)) {
                    Refl.setObject(obj, "active", Boolean.TRUE);
                    Refl.setObject(obj, "editable", Boolean.FALSE);
                    Refl.setNumeric(obj, "flags", 2L);
                    return false;
                }
            }
            Object createTlUsername = createTlUsername(str);
            try {
                if (createTlUsername != null) {
                    list.add(0, createTlUsername);
                    return true;
                }
                list.add(str);
                return true;
            } catch (Throwable unused) {
            }
        }
        return false;
    }

    private boolean ensureStringInList(List<Object> list, String str) {
        if (str != null && !str.isEmpty()) {
            for (int i = 0; i < list.size(); i++) {
                Object obj = list.get(i);
                if (obj != null && str.equalsIgnoreCase(obj.toString())) {
                    return false;
                }
            }
            try {
                list.add(str);
                return true;
            } catch (Throwable unused) {
            }
        }
        return false;
    }

    private Object createTlUsername(String str) {
        try {
            Class<?> cls = Refl.cls(TL_USERNAME);
            if (cls == null) {
                return null;
            }
            Object newInstance = cls.newInstance();
            Refl.setString(newInstance, "username", str);
            Refl.setObject(newInstance, "active", Boolean.TRUE);
            Refl.setObject(newInstance, "editable", Boolean.FALSE);
            Refl.setNumeric(newInstance, "flags", 2L);
            return newInstance;
        } catch (Throwable unused) {
            return null;
        }
    }

    private boolean applyNumberStrTo(Object obj, String str) {
        if (str == null || str.isEmpty()) {
            return false;
        }
        boolean string = Refl.setString(obj, "phone", str);
        try {
            for (Field field : obj.getClass().getFields()) {
                if (field.getType() == String.class) {
                    String lowerCase = field.getName().toLowerCase();
                    if ((lowerCase.contains("phone") || lowerCase.equals("number")) && Refl.setString(obj, field.getName(), str)) {
                        string = true;
                    }
                }
            }
        } catch (Throwable unused) {
        }
        return string;
    }

    private static String[] tokensOf(JSONArray jSONArray, boolean z) {
        ArrayList arrayList = new ArrayList();
        if (jSONArray == null) {
            return new String[0];
        }
        for (int i = 0; i < jSONArray.length(); i++) {
            String optString = jSONArray.optString(i, "");
            String normalizeNumber = z ? Identity.normalizeNumber(optString) : Identity.normalizeUsername(optString);
            if (!normalizeNumber.isEmpty() && !arrayList.contains(normalizeNumber)) {
                arrayList.add(normalizeNumber);
            }
        }
        return (String[]) arrayList.toArray(new String[0]);
    }

    private static String str(Object obj) {
        return obj == null ? "" : obj.toString();
    }

    String poll() {
        String str;
        long j = this.applies;
        long j2 = this.hits;
        long j3 = this.foreignInvalidations;
        if (this.lastError.isEmpty()) {
            str = "";
        } else {
            str = " err=" + this.lastError;
        }
        return "applies=" + j + " hits=" + j2 + " finval=" + j3 + str;
    }
}
