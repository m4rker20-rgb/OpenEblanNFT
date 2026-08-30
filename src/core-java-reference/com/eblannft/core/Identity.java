package com.eblannft.core;

import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONObject;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class Identity {
    private static final String TL_COLLECTIBLE = "org.telegram.tgnet.TLRPC$TL_emojiStatusCollectible";
    private static final String TL_USERNAME = "org.telegram.tgnet.TLRPC$TL_username";
    private static final String[] USERNAME_ALT_LISTS = {"active_usernames", "editable_usernames"};
    private volatile Object cachedBotVerification;
    private volatile Object cachedStatus;
    private volatile long myId;
    private volatile boolean numberActive;
    private volatile boolean ratingActive;
    private int ratingLevel;
    private int ratingNextGoal;
    private int ratingValue;
    private volatile boolean usernameActive;
    private volatile int verificationMode;
    private volatile boolean wearActive;
    private long wearCollectibleId;
    private JSONObject wsd;
    private volatile String[] usernameTokens = new String[0];
    private volatile String numberPrimary = "";
    long applyCalls = 0;
    long applyHits = 0;
    long applySkips = 0;
    String lastError = "";

    Identity(long j) {
        this.myId = j;
    }

    void setMyId(long j) {
        this.myId = j;
    }

    void configure(boolean z, long j, JSONObject jSONObject, boolean z2, String[] strArr, boolean z3, String[] strArr2, boolean z4, int i, int i2, int i3, int i4) {
        this.ratingActive = z4;
        this.ratingValue = i;
        this.ratingLevel = i2;
        this.ratingNextGoal = i3;
        setVerificationMode(i4);
        this.wearActive = z;
        this.wearCollectibleId = j;
        this.wsd = jSONObject;
        this.cachedStatus = null;
        if (z && j > 0) {
            buildStatus();
        }
        this.usernameTokens = normalizeUsernames(strArr);
        this.usernameActive = z2 && this.usernameTokens.length > 0;
        String[] normalizeNumbers = normalizeNumbers(strArr2);
        this.numberPrimary = normalizeNumbers.length > 0 ? normalizeNumbers[0] : "";
        this.numberActive = z3 && !this.numberPrimary.isEmpty();
    }

    boolean hasOverrides() {
        return this.wearActive || this.usernameActive || this.numberActive || this.ratingActive || this.verificationMode != 0;
    }

    synchronized void setVerificationMode(int i) {
        if (i != 1 && i != 2) {
            i = 0;
        }
        this.verificationMode = i;
        this.cachedBotVerification = this.verificationMode != 0 ? Verification.build(this.verificationMode) : null;
    }

    int getVerificationMode() {
        return this.verificationMode;
    }

    synchronized void setWear(long j, JSONObject jSONObject) {
        this.wearActive = j > 0;
        this.wearCollectibleId = j;
        this.wsd = jSONObject;
        this.cachedStatus = null;
        if (this.wearActive) {
            buildStatus();
        }
    }

    synchronized void setUsernames(boolean z, String[] strArr) {
        this.usernameTokens = normalizeUsernames(strArr);
        this.usernameActive = z && this.usernameTokens.length > 0;
    }

    synchronized void setNumbers(boolean z, String[] strArr) {
        String[] normalizeNumbers = normalizeNumbers(strArr);
        boolean z2 = false;
        this.numberPrimary = normalizeNumbers.length > 0 ? normalizeNumbers[0] : "";
        if (z && !this.numberPrimary.isEmpty()) {
            z2 = true;
        }
        this.numberActive = z2;
    }

    synchronized void setRating(boolean z, int i, int i2, int i3) {
        this.ratingActive = z;
        this.ratingValue = i;
        this.ratingLevel = i2;
        this.ratingNextGoal = i3;
    }

    synchronized void disableWear() {
        setWear(0L, null);
    }

    boolean isWearActive() {
        return this.wearActive;
    }

    long getWearCid() {
        return this.wearCollectibleId;
    }

    JSONObject getWsd() {
        return this.wsd;
    }

    boolean applyToCachedUser(Object obj) {
        if (obj == null) {
            return false;
        }
        if (this.wearActive) {
            Object buildStatus = this.cachedStatus != null ? this.cachedStatus : buildStatus();
            if (buildStatus == null || Refl.get(obj, "emoji_status") == buildStatus) {
                return false;
            }
            return Refl.setObject(obj, "emoji_status", buildStatus);
        }
        if (Refl.get(obj, "emoji_status") != null) {
            return Refl.setObject(obj, "emoji_status", null);
        }
        return false;
    }

    String describe() {
        return "myId=" + this.myId + " wear=" + this.wearActive + " cid=" + this.wearCollectibleId + " status=" + (this.cachedStatus != null) + " username=" + this.usernameActive + "(" + this.usernameTokens.length + (this.usernameTokens.length > 0 ? ":" + this.usernameTokens[0] : "") + ") number=" + this.numberActive + "(" + this.numberPrimary + ") rating=" + this.ratingActive + "(" + this.ratingValue + "/L" + this.ratingLevel + ") verif=" + this.verificationMode;
    }

    String pollCounters() {
        String str;
        long j = this.applyCalls;
        long j2 = this.applyHits;
        long j3 = this.applySkips;
        if (this.lastError.isEmpty()) {
            str = "";
        } else {
            str = " err=" + this.lastError;
        }
        return "calls=" + j + " hits=" + j2 + " skips=" + j3 + str;
    }

    /* JADX WARN: Removed duplicated region for block: B:47:0x007d A[Catch: all -> 0x0089, TryCatch #0 {all -> 0x0089, blocks: (B:13:0x0021, B:16:0x002d, B:19:0x0034, B:22:0x003e, B:25:0x0045, B:28:0x004c, B:31:0x0053, B:33:0x0057, B:36:0x0064, B:38:0x0068, B:43:0x0073, B:47:0x007d, B:49:0x0083), top: B:12:0x0021 }] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0083 A[Catch: all -> 0x0089, TRY_LEAVE, TryCatch #0 {all -> 0x0089, blocks: (B:13:0x0021, B:16:0x002d, B:19:0x0034, B:22:0x003e, B:25:0x0045, B:28:0x004c, B:31:0x0053, B:33:0x0057, B:36:0x0064, B:38:0x0068, B:43:0x0073, B:47:0x007d, B:49:0x0083), top: B:12:0x0021 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    boolean applyAll(Object obj) {
        if (obj == null || this.myId <= 0 || !hasOverrides() || !isSelf(obj)) {
            return false;
        }
        this.applyCalls++;
        try {
            boolean applyWearTo = applyWearTo(obj);
            boolean z = true;
            if (applyUsernameTo(obj)) {
                applyWearTo = true;
            }
            if (applyNumberTo(obj)) {
                applyWearTo = true;
            }
            Object obj2 = Refl.get(obj, "user");
            if (obj2 != null && obj2 != obj) {
                if (applyWearTo(obj2)) {
                    applyWearTo = true;
                }
                if (applyUsernameTo(obj2)) {
                    applyWearTo = true;
                }
                if (applyNumberTo(obj2)) {
                    applyWearTo = true;
                }
            }
            if (this.ratingActive && Rating.apply(obj, this.ratingValue, this.ratingLevel, this.ratingNextGoal)) {
                applyWearTo = true;
            }
            if (this.verificationMode != 0) {
                if (applyVerificationTo(obj)) {
                    applyWearTo = true;
                }
                if (obj2 != null && obj2 != obj && applyVerificationTo(obj2)) {
                    if (z) {
                        this.applySkips++;
                        return z;
                    }
                    this.applyHits++;
                    return z;
                }
            }
            z = applyWearTo;
            if (z) {
            }
        } catch (Throwable th) {
            this.lastError = "applyAll: " + Main.stringify(th);
            return false;
        }
    }

    private boolean isSelf(Object obj) {
        long j = Refl.getLong(obj, "id");
        if (j > 0) {
            return j == this.myId;
        }
        Object obj2 = Refl.get(obj, "user");
        if (obj2 != null) {
            long j2 = Refl.getLong(obj2, "id");
            if (j2 > 0 && j2 == this.myId) {
                return true;
            }
        }
        return false;
    }

    private synchronized Object buildStatus() {
        if (this.cachedStatus != null) {
            return this.cachedStatus;
        }
        try {
            Class<?> cls = Refl.cls(TL_COLLECTIBLE);
            if (cls == null) {
                this.lastError = "no TL_emojiStatusCollectible";
                return null;
            }
            Object newInstance = cls.newInstance();
            Refl.setNumeric(newInstance, "collectible_id", this.wearCollectibleId);
            Refl.setNumeric(newInstance, "until", 0L);
            if (this.wsd != null) {
                setNum(newInstance, "center_color");
                setNum(newInstance, "edge_color");
                setNum(newInstance, "pattern_color");
                setNum(newInstance, "text_color");
                setNum(newInstance, "document_id");
                setNum(newInstance, "pattern_document_id");
                setStr(newInstance, "title");
                setStr(newInstance, "slug");
            }
            this.cachedStatus = newInstance;
            return newInstance;
        } catch (Throwable th) {
            this.lastError = "build: " + Main.stringify(th);
            return null;
        }
    }

    private void setNum(Object obj, String str) {
        long optLong = this.wsd.optLong(str, 0L);
        if (optLong != 0) {
            Refl.setNumeric(obj, str, optLong);
        }
    }

    private void setStr(Object obj, String str) {
        String optString = this.wsd.optString(str, "");
        if (optString == null || optString.length() <= 0) {
            return;
        }
        Refl.setString(obj, str, optString);
    }

    private boolean applyWearTo(Object obj) {
        if (!this.wearActive || this.wearCollectibleId <= 0) {
            return false;
        }
        Object buildStatus = this.cachedStatus != null ? this.cachedStatus : buildStatus();
        if (buildStatus == null || Refl.get(obj, "emoji_status") == buildStatus) {
            return false;
        }
        return Refl.setObject(obj, "emoji_status", buildStatus);
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x003f  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0059  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0084 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:46:0x0085 A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean applyUsernameTo(Object obj) {
        boolean z;
        if (!this.usernameActive || this.usernameTokens.length == 0) {
            return false;
        }
        Object obj2 = Refl.get(obj, "username");
        if ((obj2 instanceof String) && ((String) obj2).equals(this.usernameTokens[0])) {
            return false;
        }
        Object obj3 = Refl.get(obj, "usernames");
        if (obj3 == null) {
            ArrayList arrayList = new ArrayList();
            if (Refl.setObject(obj, "usernames", arrayList)) {
                obj3 = arrayList;
                z = true;
                if (obj3 instanceof List) {
                    List<Object> list = (List) obj3;
                    for (String str : this.usernameTokens) {
                        if (ensureUsernameInList(list, str)) {
                            z = true;
                        }
                    }
                }
                for (String str2 : USERNAME_ALT_LISTS) {
                    Object obj4 = Refl.get(obj, str2);
                    if (obj4 instanceof List) {
                        List<Object> list2 = (List) obj4;
                        for (String str3 : this.usernameTokens) {
                            if (ensureStringInList(list2, str3)) {
                                z = true;
                            }
                        }
                    }
                }
                if (Refl.setString(obj, "username", this.usernameTokens[0])) {
                    return z;
                }
                return true;
            }
        }
        z = false;
        if (obj3 instanceof List) {
        }
        while (r6 < r5) {
        }
        if (Refl.setString(obj, "username", this.usernameTokens[0])) {
        }
    }

    private boolean ensureUsernameInList(List<Object> list, String str) {
        if (str != null && !str.isEmpty()) {
            for (int i = 0; i < list.size(); i++) {
                Object obj = list.get(i);
                if (obj != null && normalizeUsername(strOf(Refl.get(obj, "username"))).equalsIgnoreCase(str)) {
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
        } catch (Throwable th) {
            this.lastError = "tlusername: " + Main.stringify(th);
            return null;
        }
    }

    private boolean applyVerificationTo(Object obj) {
        if (this.verificationMode != 1 && this.verificationMode != 2) {
            return false;
        }
        Object obj2 = this.cachedBotVerification;
        if (obj2 != null && Refl.get(obj, "bot_verification") == obj2 && Refl.getLong(obj, "bot_verification_icon") == Verification.iconFor(this.verificationMode) && !Boolean.TRUE.equals(Refl.get(obj, "verified"))) {
            return false;
        }
        boolean numeric = Refl.setNumeric(obj, "bot_verification_icon", Verification.iconFor(this.verificationMode));
        if (obj2 != null && Refl.get(obj, "bot_verification") != obj2 && Refl.setObject(obj, "bot_verification", obj2)) {
            numeric = true;
        }
        if (Boolean.TRUE.equals(Refl.get(obj, "verified")) && Refl.setObject(obj, "verified", Boolean.FALSE)) {
            return true;
        }
        return numeric;
    }

    private boolean applyNumberTo(Object obj) {
        if (!this.numberActive || this.numberPrimary.isEmpty()) {
            return false;
        }
        Object obj2 = Refl.get(obj, "phone");
        if ((obj2 instanceof String) && this.numberPrimary.equals(obj2)) {
            return false;
        }
        boolean string = Refl.setString(obj, "phone", this.numberPrimary);
        try {
            for (Field field : obj.getClass().getFields()) {
                if (field.getType() == String.class) {
                    String lowerCase = field.getName().toLowerCase();
                    if ((lowerCase.contains("phone") || lowerCase.equals("number")) && Refl.setString(obj, field.getName(), this.numberPrimary)) {
                        string = true;
                    }
                }
            }
        } catch (Throwable unused) {
        }
        return string;
    }

    private static String strOf(Object obj) {
        return obj == null ? "" : obj.toString();
    }

    static String normalizeUsername(String str) {
        String trim = str == null ? "" : str.trim();
        if (trim.startsWith("@")) {
            trim = trim.substring(1);
        }
        String replaceAll = trim.replaceAll("[^A-Za-z0-9_]+", "");
        return replaceAll.length() > 32 ? replaceAll.substring(0, 32) : replaceAll;
    }

    private static String[] normalizeUsernames(String[] strArr) {
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        if (strArr != null) {
            for (String str : strArr) {
                String normalizeUsername = normalizeUsername(str);
                if (!normalizeUsername.isEmpty()) {
                    String lowerCase = normalizeUsername.toLowerCase();
                    if (!arrayList2.contains(lowerCase)) {
                        arrayList2.add(lowerCase);
                        arrayList.add(normalizeUsername);
                    }
                }
            }
        }
        return (String[]) arrayList.toArray(new String[0]);
    }

    static String normalizeNumber(String str) {
        String replaceAll = str == null ? "" : str.replaceAll("[^0-9]+", "");
        return (!replaceAll.isEmpty() && replaceAll.startsWith("888") && replaceAll.length() >= 7 && replaceAll.length() <= 15) ? replaceAll : "";
    }

    private static String[] normalizeNumbers(String[] strArr) {
        ArrayList arrayList = new ArrayList();
        if (strArr != null) {
            for (String str : strArr) {
                String normalizeNumber = normalizeNumber(str);
                if (!normalizeNumber.isEmpty() && !arrayList.contains(normalizeNumber)) {
                    arrayList.add(normalizeNumber);
                }
            }
        }
        return (String[]) arrayList.toArray(new String[0]);
    }
}
