package com.eblannft.core;

import java.util.HashMap;
import java.util.Map;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class Badges {
    private Notifier notifier;
    private volatile HashMap<Long, Badge> userMap = new HashMap<>();
    private volatile HashMap<Long, Badge> chatMap = new HashMap<>();
    volatile long version = 0;
    volatile int count = 0;
    volatile long applyHits = 0;
    volatile String lastError = "";
    private volatile String chatSig = "";

    Badges() {
    }

    static final class Badge {
        volatile Object cachedBv;
        final long entityId;
        final long icon;
        final String text;

        Badge(long j, long j2, String str) {
            this.entityId = j;
            this.icon = j2;
            this.text = str == null ? "" : str;
        }

        Object bv() {
            Object obj = this.cachedBv;
            if (obj != null) {
                return obj;
            }
            Object build = Verification.build(this.icon, this.text);
            this.cachedBv = build;
            return build;
        }
    }

    void bindNotifier(Notifier notifier) {
        this.notifier = notifier;
    }

    boolean isEmpty() {
        return this.userMap.isEmpty() && this.chatMap.isEmpty();
    }

    int size() {
        return this.userMap.size() + this.chatMap.size();
    }

    boolean hasUser(long j) {
        return j != 0 && this.userMap.containsKey(Long.valueOf(j));
    }

    /* JADX WARN: Removed duplicated region for block: B:43:0x00aa A[Catch: all -> 0x015c, TryCatch #3 {all -> 0x015c, blocks: (B:13:0x0121, B:29:0x0068, B:35:0x007c, B:36:0x0088, B:38:0x0090, B:41:0x00a0, B:43:0x00aa, B:44:0x00b0, B:46:0x00bc, B:55:0x00d9, B:68:0x00f1, B:69:0x00fd, B:71:0x0108, B:73:0x010e, B:75:0x0116, B:76:0x011a, B:84:0x00c6, B:88:0x0072, B:103:0x0125, B:105:0x0149, B:107:0x014f), top: B:28:0x0068 }] */
    /* JADX WARN: Removed duplicated region for block: B:46:0x00bc A[Catch: all -> 0x015c, TryCatch #3 {all -> 0x015c, blocks: (B:13:0x0121, B:29:0x0068, B:35:0x007c, B:36:0x0088, B:38:0x0090, B:41:0x00a0, B:43:0x00aa, B:44:0x00b0, B:46:0x00bc, B:55:0x00d9, B:68:0x00f1, B:69:0x00fd, B:71:0x0108, B:73:0x010e, B:75:0x0116, B:76:0x011a, B:84:0x00c6, B:88:0x0072, B:103:0x0125, B:105:0x0149, B:107:0x014f), top: B:28:0x0068 }] */
    /* JADX WARN: Removed duplicated region for block: B:52:0x00d3  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x00e7  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x00ec  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x00f1 A[Catch: all -> 0x015c, TryCatch #3 {all -> 0x015c, blocks: (B:13:0x0121, B:29:0x0068, B:35:0x007c, B:36:0x0088, B:38:0x0090, B:41:0x00a0, B:43:0x00aa, B:44:0x00b0, B:46:0x00bc, B:55:0x00d9, B:68:0x00f1, B:69:0x00fd, B:71:0x0108, B:73:0x010e, B:75:0x0116, B:76:0x011a, B:84:0x00c6, B:88:0x0072, B:103:0x0125, B:105:0x0149, B:107:0x014f), top: B:28:0x0068 }] */
    /* JADX WARN: Removed duplicated region for block: B:78:0x00fc  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x00ee  */
    /* JADX WARN: Removed duplicated region for block: B:80:0x00e9  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x0121 A[ADDED_TO_REGION, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    synchronized boolean updateFromJson(String str) {
        boolean z;
        long j;
        long optLong;
        String optString;
        String str2;
        Badge badge;
        Badge badge2;
        try {
            JSONArray optJSONArray = new JSONObject(str).optJSONArray("badges");
            HashMap<Long, Badge> hashMap = this.userMap;
            HashMap<Long, Badge> hashMap2 = this.chatMap;
            HashMap<Long, Badge> hashMap3 = new HashMap<>();
            HashMap<Long, Badge> hashMap4 = new HashMap<>();
            if (optJSONArray != null) {
                for (int i = 0; i < optJSONArray.length(); i++) {
                    JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                    if (optJSONObject != null && optJSONObject.optBoolean("enabled", true)) {
                        String optString2 = optJSONObject.optString("entity_type", "user");
                        boolean z2 = optString2 != null && (optString2.equals("chat") || optString2.equals("channel"));
                        long optLong2 = optJSONObject.optLong("entity_id", 0L);
                        if (optLong2 == 0) {
                            z = false;
                            try {
                                String optString3 = optJSONObject.optString("key", "");
                                int indexOf = optString3 == null ? -1 : optString3.indexOf(58);
                                if (indexOf > 0) {
                                    try {
                                        optLong2 = Long.parseLong(optString3.substring(indexOf + 1).trim());
                                    } catch (Exception unused) {
                                    }
                                    if (optString3.startsWith("chat") || optString3.startsWith("channel")) {
                                        j = optLong2;
                                        z2 = true;
                                        optLong = optJSONObject.optLong("icon_emoji_id", 0L);
                                        if (optLong <= 0) {
                                            optLong = optJSONObject.optLong("icon", 0L);
                                        }
                                        long j2 = optLong;
                                        optString = optJSONObject.optString("text", "");
                                        if (optString != null) {
                                            if (!optString.isEmpty()) {
                                            }
                                            str2 = optString;
                                            if (j == 0 && j2 > 0 && str2 != null && !str2.isEmpty() && (z2 || j > 0)) {
                                                HashMap<Long, Badge> hashMap5 = !z2 ? hashMap2 : hashMap;
                                                HashMap<Long, Badge> hashMap6 = !z2 ? hashMap4 : hashMap3;
                                                badge = hashMap5 == null ? hashMap5.get(Long.valueOf(j)) : null;
                                                badge2 = new Badge(j, j2, str2);
                                                if (badge != null && badge.icon == j2 && badge.text.equals(str2)) {
                                                    badge2.cachedBv = badge.cachedBv;
                                                }
                                                hashMap6.put(Long.valueOf(j), badge2);
                                            }
                                        }
                                        optString = optJSONObject.optString("description", "");
                                        str2 = optString;
                                        if (j == 0) {
                                            if (!z2) {
                                            }
                                            if (!z2) {
                                            }
                                            if (hashMap5 == null) {
                                            }
                                            badge2 = new Badge(j, j2, str2);
                                            if (badge != null) {
                                                badge2.cachedBv = badge.cachedBv;
                                            }
                                            hashMap6.put(Long.valueOf(j), badge2);
                                        }
                                    }
                                }
                            } catch (Throwable th) {
                                th = th;
                                this.lastError = "update: " + Main.stringify(th);
                                return z;
                            }
                        }
                        j = optLong2;
                        optLong = optJSONObject.optLong("icon_emoji_id", 0L);
                        if (optLong <= 0) {
                        }
                        long j22 = optLong;
                        optString = optJSONObject.optString("text", "");
                        if (optString != null) {
                        }
                        optString = optJSONObject.optString("description", "");
                        str2 = optString;
                        if (j == 0) {
                        }
                    }
                }
            }
            z = false;
            this.userMap = hashMap3;
            this.chatMap = hashMap4;
            this.count = hashMap3.size() + hashMap4.size();
            this.version++;
            String chatSignature = chatSignature(hashMap4);
            if (!chatSignature.equals(this.chatSig)) {
                this.chatSig = chatSignature;
                if (this.notifier != null) {
                    if (!hashMap4.isEmpty()) {
                        try {
                            this.notifier.reloadDialogs();
                        } catch (Throwable unused2) {
                        }
                    }
                }
            }
            return true;
        } catch (Throwable th2) {
            th = th2;
            z = false;
        }
    }

    boolean apply(Object obj) {
        Badge badgeForId;
        boolean z = false;
        if (obj == null) {
            return false;
        }
        HashMap<Long, Badge> hashMap = this.userMap;
        if (hashMap.isEmpty()) {
            return false;
        }
        Badge badgeForId2 = badgeForId(hashMap, Refl.getLong(obj, "id"));
        if (badgeForId2 != null && stamp(obj, badgeForId2)) {
            z = true;
        }
        Object obj2 = Refl.get(obj, "user");
        boolean z2 = (obj2 == null || obj2 == obj || (badgeForId = badgeForId(hashMap, Refl.getLong(obj2, "id"))) == null || !stamp(obj2, badgeForId)) ? z : true;
        if (z2) {
            this.applyHits++;
        }
        return z2;
    }

    boolean applyChat(Object obj) {
        if (obj == null) {
            return false;
        }
        HashMap<Long, Badge> hashMap = this.chatMap;
        if (hashMap.isEmpty()) {
            return false;
        }
        long j = Refl.getLong(obj, "id");
        if (j == 0) {
            return false;
        }
        Badge badge = hashMap.get(Long.valueOf(j));
        if (badge == null) {
            badge = hashMap.get(Long.valueOf(-j));
        }
        if (badge == null) {
            badge = hashMap.get(Long.valueOf((-1000000000000L) - j));
        }
        if (badge == null && j < 0) {
            badge = hashMap.get(Long.valueOf(j - 1000000000000L));
        }
        if (badge == null) {
            return false;
        }
        boolean stamp = stamp(obj, badge);
        if (stamp) {
            this.applyHits++;
        }
        return stamp;
    }

    private static Badge badgeForId(HashMap<Long, Badge> hashMap, long j) {
        if (j <= 0) {
            return null;
        }
        return hashMap.get(Long.valueOf(j));
    }

    long iconForEntity(Object obj) {
        Badge badge;
        if (obj == null) {
            return 0L;
        }
        long j = Refl.getLong(obj, "id");
        if (j == 0) {
            return 0L;
        }
        String simpleName = obj.getClass().getSimpleName();
        if (simpleName.contains("Chat") || simpleName.contains("Channel")) {
            HashMap<Long, Badge> hashMap = this.chatMap;
            Badge badge2 = hashMap.get(Long.valueOf(j));
            if (badge2 == null) {
                badge2 = hashMap.get(Long.valueOf(-j));
            }
            if (badge2 == null) {
                badge2 = hashMap.get(Long.valueOf((-1000000000000L) - j));
            }
            badge = (badge2 != null || j >= 0) ? badge2 : hashMap.get(Long.valueOf(j - 1000000000000L));
        } else {
            badge = badgeForId(this.userMap, j);
        }
        if (badge != null) {
            return badge.icon;
        }
        return 0L;
    }

    private static String chatSignature(HashMap<Long, Badge> hashMap) {
        if (hashMap.isEmpty()) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (Map.Entry<Long, Badge> entry : hashMap.entrySet()) {
            sb.append(entry.getKey()).append(':').append(entry.getValue().icon).append('|');
        }
        return sb.toString();
    }

    private boolean stamp(Object obj, Badge badge) {
        Object bv = badge.bv();
        if (bv != null && Refl.get(obj, "bot_verification") == bv && Refl.getLong(obj, "bot_verification_icon") == badge.icon && !Boolean.TRUE.equals(Refl.get(obj, "verified"))) {
            return false;
        }
        boolean numeric = Refl.setNumeric(obj, "bot_verification_icon", badge.icon);
        if (bv != null && Refl.get(obj, "bot_verification") != bv && Refl.setObject(obj, "bot_verification", bv)) {
            numeric = true;
        }
        if (Boolean.TRUE.equals(Refl.get(obj, "verified")) && Refl.setObject(obj, "verified", Boolean.FALSE)) {
            return true;
        }
        return numeric;
    }

    String poll() {
        String str;
        int i = this.count;
        int size = this.userMap.size();
        int size2 = this.chatMap.size();
        long j = this.version;
        long j2 = this.applyHits;
        if (this.lastError.isEmpty()) {
            str = "";
        } else {
            str = " err=" + this.lastError;
        }
        return "badges=" + i + "(u=" + size + " c=" + size2 + ") v=" + j + " hits=" + j2 + str;
    }
}
