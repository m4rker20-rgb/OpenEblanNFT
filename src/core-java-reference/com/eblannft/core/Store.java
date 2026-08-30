package com.eblannft.core;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
public class Store {
    private static final String DELETED_GIFT_IDS = "deleted_gift_ids";
    private static final String GIFT_DELETION_EPOCH = "gift_deletion_epoch";
    private final File cacheFile;
    private final String dataDir;
    private final long uid;
    private static final String[] GIFT_STR_KEYS = {"title", "slug", "key", "gift_kind", "source_gift_kind", "custom_from", "custom_from_name", "custom_from_username", "custom_date", "custom_comment", "ton_address"};
    private static final String[] GIFT_INT_KEYS = {"num", "base_gift_id", "unique_id", "saved_id", "standard_price_stars", "avail_total", "avail_issued", "limit_total", "order_hint", "updated_at", "created_at", "custom_date_ts"};
    private static final String[] GIFT_BOOL_KEYS = {"inject", "limited_flag", "pinned_override", "hidden_override", "official_import", "local_only", "crafted"};
    private static final String[] GIFT_CFG_KEYS = {"wear_status_data", "build_config", "identity_config", "value_config", "gift_stars_config", "ton_display_config", "local_upgrade_state", "legacy_meta", "resale_config"};
    private JSONObject root = new JSONObject();
    private boolean loadedFromDisk = false;
    private volatile boolean writeBlocked = false;
    private volatile long writeVersion = 0;

    public long getWriteVersion() {
        return this.writeVersion;
    }

    public Store(String str, long j) {
        this.dataDir = str;
        this.uid = j;
        this.cacheFile = new File(str, j > 0 ? "stolen_cache_" + j + ".json" : "stolen_cache.json");
    }

    public String load() {
        try {
            String readBestEffort = readBestEffort();
            if (readBestEffort != null) {
                this.root = new JSONObject(readBestEffort);
                this.loadedFromDisk = true;
                this.writeBlocked = false;
            } else {
                this.writeBlocked = anyDataFileExists();
            }
            return summary();
        } catch (Throwable th) {
            this.writeBlocked = anyDataFileExists();
            return "load FAIL: " + Main.stringify(th);
        }
    }

    public synchronized String reload() {
        try {
            String readBestEffort = readBestEffort();
            if (readBestEffort != null) {
                this.root = new JSONObject(readBestEffort);
                this.loadedFromDisk = true;
                this.writeBlocked = false;
            }
        } catch (Throwable th) {
            return "reload FAIL (kept previous root): " + Main.stringify(th);
        }
        return "reloaded " + summary();
    }

    private boolean anyDataFileExists() {
        try {
            File file = new File(this.cacheFile.getAbsolutePath() + ".bak");
            File file2 = new File(this.cacheFile.getAbsolutePath() + ".tmp");
            if ((!this.cacheFile.exists() || this.cacheFile.length() <= 2) && (!file.exists() || file.length() <= 2)) {
                if (!file2.exists()) {
                    return false;
                }
                if (file2.length() <= 2) {
                    return false;
                }
            }
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    private static int richness(JSONObject jSONObject) {
        if (jSONObject == null) {
            return 0;
        }
        try {
            JSONArray optJSONArray = jSONObject.optJSONArray("gift_library");
            int length = optJSONArray != null ? optJSONArray.length() * 4 : 0;
            try {
                if (jSONObject.optBoolean("nft_username_enabled", false)) {
                    length += 2;
                }
                if (jSONObject.optBoolean("nft_number_enabled", false)) {
                    length += 2;
                }
                if (jSONObject.optBoolean("local_rating_enabled", false)) {
                    length++;
                }
                return jSONObject.optBoolean("wear_active", false) ? length + 1 : length;
            } catch (Throwable unused) {
                return length;
            }
        } catch (Throwable unused2) {
            return 0;
        }
    }

    private String readBestEffort() {
        String readFile;
        File[] fileArr = {this.cacheFile, new File(this.cacheFile.getAbsolutePath() + ".bak"), new File(this.cacheFile.getAbsolutePath() + ".tmp")};
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        HashSet hashSet = new HashSet();
        for (int i = 0; i < 3; i++) {
            File file = fileArr[i];
            if (file != null) {
                try {
                    if (file.exists() && file.isFile() && (readFile = readFile(file)) != null && readFile.trim().length() != 0) {
                        JSONObject jSONObject = new JSONObject(readFile);
                        arrayList.add(jSONObject);
                        arrayList2.add(file);
                        collectDeletedIds(jSONObject, hashSet);
                    }
                } catch (Throwable unused) {
                }
            }
        }
        String str = null;
        File file2 = null;
        int i2 = -1;
        for (int i3 = 0; i3 < arrayList.size(); i3++) {
            try {
                JSONObject jSONObject2 = (JSONObject) arrayList.get(i3);
                File file3 = (File) arrayList2.get(i3);
                filterDeletedGifts(jSONObject2, hashSet);
                int richness = richness(jSONObject2);
                if (richness > i2) {
                    try {
                        str = jSONObject2.toString();
                        file2 = file3;
                    } catch (Throwable unused2) {
                    }
                    i2 = richness;
                }
            } catch (Throwable unused3) {
            }
        }
        if (str != null && file2 != null && !file2.equals(this.cacheFile)) {
            try {
                File file4 = new File(this.cacheFile.getAbsolutePath() + ".promo");
                writeFile(file4, str);
                file4.renameTo(this.cacheFile);
            } catch (Throwable unused4) {
            }
        }
        return str;
    }

    private static void collectDeletedIds(JSONObject jSONObject, Set<Long> set) {
        JSONArray optJSONArray;
        if (jSONObject == null || set == null || (optJSONArray = jSONObject.optJSONArray(DELETED_GIFT_IDS)) == null) {
            return;
        }
        for (int i = 0; i < optJSONArray.length(); i++) {
            long arrayLong = arrayLong(optJSONArray, i);
            if (arrayLong > 0) {
                set.add(Long.valueOf(arrayLong));
            }
        }
    }

    private static boolean giftMatchesIds(JSONObject jSONObject, Set<Long> set) {
        if (jSONObject != null && set != null && !set.isEmpty()) {
            long optLong = jSONObject.optLong("saved_id", 0L);
            long optLong2 = jSONObject.optLong("unique_id", 0L);
            if (optLong > 0 && set.contains(Long.valueOf(optLong))) {
                return true;
            }
            if (optLong2 > 0 && set.contains(Long.valueOf(optLong2))) {
                return true;
            }
        }
        return false;
    }

    private static long arrayLong(JSONArray jSONArray, int i) {
        try {
            Object opt = jSONArray.opt(i);
            if (opt instanceof Number) {
                return ((Number) opt).longValue();
            }
            if (opt != null) {
                return Long.parseLong(opt.toString());
            }
            return 0L;
        } catch (Throwable unused) {
            return 0L;
        }
    }

    private static void filterDeletedGifts(JSONObject jSONObject, Set<Long> set) {
        JSONArray optJSONArray;
        if (jSONObject == null || set == null || set.isEmpty() || (optJSONArray = jSONObject.optJSONArray("gift_library")) == null) {
            return;
        }
        JSONArray jSONArray = new JSONArray();
        for (int i = 0; i < optJSONArray.length(); i++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
            if (optJSONObject != null && !giftMatchesIds(optJSONObject, set)) {
                jSONArray.put(optJSONObject);
            }
        }
        try {
            jSONObject.put("gift_library", jSONArray);
        } catch (Throwable unused) {
        }
    }

    public String summary() {
        return "file=" + this.cacheFile.getName() + " exists=" + this.cacheFile.exists() + " loaded=" + this.loadedFromDisk + (this.writeBlocked ? " WRITE-BLOCKED" : "") + " gifts=" + getGiftCount() + " wear=" + isWearActive() + " username=" + isNftUsernameEnabled() + " number=" + isNftNumberEnabled() + " rating=" + getLocalRatingValue();
    }

    public int getGiftCount() {
        JSONArray optJSONArray = this.root.optJSONArray("gift_library");
        if (optJSONArray == null) {
            return 0;
        }
        return optJSONArray.length();
    }

    public JSONObject[] getAllGiftEntries() {
        ArrayList arrayList = new ArrayList();
        JSONArray optJSONArray = this.root.optJSONArray("gift_library");
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (optJSONObject != null) {
                    arrayList.add(optJSONObject);
                }
            }
        }
        return (JSONObject[]) arrayList.toArray(new JSONObject[0]);
    }

    public JSONObject[] getInjectableEntries() {
        String optString;
        ArrayList arrayList = new ArrayList();
        JSONArray optJSONArray = this.root.optJSONArray("gift_library");
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (optJSONObject != null && optJSONObject.optBoolean("inject", false) && (optString = optJSONObject.optString("b64", "")) != null && !optString.isEmpty()) {
                    arrayList.add(optJSONObject);
                }
            }
        }
        return (JSONObject[]) arrayList.toArray(new JSONObject[0]);
    }

    public boolean isPickerWarnShown() {
        return this.root.optBoolean("picker_warn_shown", false);
    }

    public void markPickerWarnShown() {
        try {
            this.root.put("picker_warn_shown", true);
            saveRoot("pickerwarn");
        } catch (Throwable unused) {
        }
    }

    public boolean isWearActive() {
        return this.root.optBoolean("wear_active", false);
    }

    public long getWearCollectibleId() {
        return this.root.optLong("wear_collectible_id", 0L);
    }

    public JSONObject getWearStatusData() {
        return this.root.optJSONObject("wear_status_data");
    }

    public boolean isNftUsernameEnabledRaw() {
        return this.root.optBoolean("nft_username_enabled", false);
    }

    public boolean isNftNumberEnabledRaw() {
        return this.root.optBoolean("nft_number_enabled", false);
    }

    public String[] getNftUsernames() {
        return collect("nft_usernames", "nft_username");
    }

    public String[] getNftNumbers() {
        return collect("nft_numbers", "nft_number");
    }

    private String[] collect(String str, String str2) {
        ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        JSONArray optJSONArray = this.root.optJSONArray(str);
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                addUnique(arrayList, hashSet, optJSONArray.optString(i, ""));
            }
        }
        addUnique(arrayList, hashSet, this.root.optString(str2, ""));
        return (String[]) arrayList.toArray(new String[0]);
    }

    private static void addUnique(ArrayList<String> arrayList, HashSet<String> hashSet, String str) {
        if (str == null || str.isEmpty() || !hashSet.add(str.toLowerCase())) {
            return;
        }
        arrayList.add(str);
    }

    public boolean isNftUsernameEnabled() {
        return this.root.optBoolean("nft_username_enabled", false);
    }

    public boolean isNftNumberEnabled() {
        return this.root.optBoolean("nft_number_enabled", false);
    }

    public int getLocalRatingValue() {
        return this.root.optInt("local_rating_value", 0);
    }

    public int getLocalRatingLevel() {
        return this.root.optInt("local_rating_level", 1);
    }

    public int getLocalRatingNextGoal() {
        return this.root.optInt("local_rating_next_goal", 0);
    }

    public boolean isLocalRatingActive() {
        return this.root.optBoolean("local_rating_enabled", false) && getLocalRatingValue() > 0;
    }

    public int getLocalVerificationMode() {
        return this.root.optInt("local_verification_mode", 0);
    }

    public boolean isHideOfficialGifts() {
        return this.root.optBoolean("hide_official_gifts_local", false);
    }

    public synchronized String setLocalVerificationMode(int i) {
        int i2;
        try {
            JSONObject jSONObject = this.root;
            if (i != 1 && i != 2) {
                i2 = 0;
                jSONObject.put("local_verification_mode", i2);
            }
            i2 = i;
            jSONObject.put("local_verification_mode", i2);
        } catch (Throwable th) {
            return "setVerif FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("verifMode=" + i);
    }

    public synchronized String setNftUsername(boolean z, String[] strArr) {
        try {
            this.root.put("nft_username_enabled", z);
            this.root.put("nft_usernames", toArr(strArr));
            this.root.put("nft_username", (strArr == null || strArr.length <= 0) ? "" : strArr[0]);
        } catch (Throwable th) {
            return "setUsername FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("setUsername");
    }

    public synchronized String setNftNumber(boolean z, String[] strArr) {
        try {
            this.root.put("nft_number_enabled", z);
            this.root.put("nft_numbers", toArr(strArr));
            this.root.put("nft_number", (strArr == null || strArr.length <= 0) ? "" : strArr[0]);
        } catch (Throwable th) {
            return "setNumber FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("setNumber");
    }

    public synchronized String setRating(boolean z, int i, int i2, int i3) {
        try {
            this.root.put("local_rating_enabled", z);
            this.root.put("local_rating_value", i);
            this.root.put("local_rating_level", i2);
            this.root.put("local_rating_next_goal", i3);
        } catch (Throwable th) {
            return "setRating FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("setRating");
    }

    public synchronized String setHideOfficialGifts(boolean z) {
        try {
            this.root.put("hide_official_gifts_local", z);
        } catch (Throwable th) {
            return "setHideGifts FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("setHideGifts");
    }

    public String getLastSyncServer() {
        return this.root.optString("last_sync_server", "");
    }

    public synchronized String setLastSyncServer(String str) {
        try {
            JSONObject jSONObject = this.root;
            if (str == null) {
                str = "";
            }
            jSONObject.put("last_sync_server", str);
        } catch (Throwable th) {
            return "setLastSyncServer FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("setLastSyncServer");
    }

    private static JSONArray toArr(String[] strArr) {
        JSONArray jSONArray = new JSONArray();
        if (strArr != null) {
            for (String str : strArr) {
                if (str != null && !str.isEmpty()) {
                    jSONArray.put(str);
                }
            }
        }
        return jSONArray;
    }

    public synchronized String addGiftEntry(String str) {
        JSONArray optJSONArray;
        try {
            JSONObject jSONObject = new JSONObject(str);
            clearDeletedIdsForEntry(jSONObject);
            optJSONArray = this.root.optJSONArray("gift_library");
            if (optJSONArray == null) {
                optJSONArray = new JSONArray();
                this.root.put("gift_library", optJSONArray);
            }
            optJSONArray.put(jSONObject);
        } catch (Throwable th) {
            return "addGift FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("addGift") + " total=" + optJSONArray.length();
    }

    public synchronized String addGiftEntries(String str) {
        JSONArray optJSONArray;
        int i;
        try {
            JSONArray jSONArray = new JSONArray(str);
            optJSONArray = this.root.optJSONArray("gift_library");
            if (optJSONArray == null) {
                optJSONArray = new JSONArray();
                this.root.put("gift_library", optJSONArray);
            }
            i = 0;
            for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                JSONObject optJSONObject = jSONArray.optJSONObject(i2);
                if (optJSONObject != null) {
                    clearDeletedIdsForEntry(optJSONObject);
                    optJSONArray.put(optJSONObject);
                    i++;
                }
            }
        } catch (Throwable th) {
            return "addGifts FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("addGifts") + " added=" + i + " total=" + optJSONArray.length();
    }

    public synchronized String replaceGiftEntry(long j, String str) {
        JSONArray jSONArray;
        int i;
        try {
            JSONObject jSONObject = new JSONObject(str);
            clearDeletedIdsForEntry(jSONObject);
            JSONArray optJSONArray = this.root.optJSONArray("gift_library");
            jSONArray = new JSONArray();
            i = 0;
            if (optJSONArray != null) {
                int i2 = 0;
                while (i < optJSONArray.length()) {
                    JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                    if (optJSONObject != null) {
                        if (j <= 0 || !(optJSONObject.optLong("saved_id", 0L) == j || optJSONObject.optLong("unique_id", 0L) == j)) {
                            jSONArray.put(optJSONObject);
                        } else {
                            i2++;
                        }
                    }
                    i++;
                }
                i = i2;
            }
            jSONArray.put(jSONObject);
            this.root.put("gift_library", jSONArray);
        } catch (Throwable th) {
            return "replaceGift FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("replaceGift") + " removed=" + i + " total=" + jSONArray.length();
    }

    public synchronized String removeGiftById(long j) {
        JSONArray jSONArray;
        jSONArray = new JSONArray();
        if (j > 0) {
            jSONArray.put(Long.valueOf(j));
        }
        return removeGiftsByIds(jSONArray.toString());
    }

    public synchronized String removeGiftsByIds(String str) {
        try {
            if (str == null) {
                str = "[]";
            }
            JSONArray jSONArray = new JSONArray(str);
            HashSet hashSet = new HashSet();
            int i = 0;
            for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                long arrayLong = arrayLong(jSONArray, i2);
                if (arrayLong > 0) {
                    hashSet.add(Long.valueOf(arrayLong));
                }
            }
            if (hashSet.isEmpty()) {
                return "removeGifts: no ids";
            }
            JSONArray optJSONArray = this.root.optJSONArray("gift_library");
            JSONArray jSONArray2 = new JSONArray();
            if (optJSONArray != null) {
                int i3 = 0;
                while (i < optJSONArray.length()) {
                    JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                    if (giftMatchesIds(optJSONObject, hashSet)) {
                        i3++;
                        long optLong = optJSONObject.optLong("saved_id", 0L);
                        long optLong2 = optJSONObject.optLong("unique_id", 0L);
                        if (optLong > 0) {
                            hashSet.add(Long.valueOf(optLong));
                        }
                        if (optLong2 > 0) {
                            hashSet.add(Long.valueOf(optLong2));
                        }
                    } else if (optJSONObject != null) {
                        jSONArray2.put(optJSONObject);
                    }
                    i++;
                }
                i = i3;
            }
            this.root.put("gift_library", jSONArray2);
            appendDeletedIds(hashSet);
            this.root.put(GIFT_DELETION_EPOCH, System.currentTimeMillis() / 1000);
            return writeRootAtomic("removeGifts") + " removed=" + i;
        } catch (Throwable th) {
            return "removeGifts FAIL: " + Main.stringify(th);
        }
    }

    public synchronized String craftGifts(String str, String str2) {
        try {
            if (str == null) {
                str = "[]";
            }
            JSONArray jSONArray = new JSONArray(str);
            HashSet hashSet = new HashSet();
            int i = 0;
            for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                long arrayLong = arrayLong(jSONArray, i2);
                if (arrayLong > 0) {
                    hashSet.add(Long.valueOf(arrayLong));
                }
            }
            if (!hashSet.isEmpty() && hashSet.size() <= 4) {
                if (str2 == null) {
                    str2 = "{}";
                }
                JSONObject jSONObject = new JSONObject(str2);
                String optString = jSONObject.optString("b64", "");
                if (optString != null && optString.length() >= 16) {
                    JSONArray optJSONArray = this.root.optJSONArray("gift_library");
                    JSONArray jSONArray2 = new JSONArray();
                    if (optJSONArray != null) {
                        int i3 = 0;
                        while (i < optJSONArray.length()) {
                            JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                            if (giftMatchesIds(optJSONObject, hashSet)) {
                                i3++;
                                long optLong = optJSONObject.optLong("saved_id", 0L);
                                long optLong2 = optJSONObject.optLong("unique_id", 0L);
                                if (optLong > 0) {
                                    hashSet.add(Long.valueOf(optLong));
                                }
                                if (optLong2 > 0) {
                                    hashSet.add(Long.valueOf(optLong2));
                                }
                            } else if (optJSONObject != null) {
                                jSONArray2.put(optJSONObject);
                            }
                            i++;
                        }
                        i = i3;
                    }
                    if (i <= 0) {
                        return "craftGifts: ingredients not found";
                    }
                    appendDeletedIds(hashSet);
                    clearDeletedIdsForEntry(jSONObject);
                    jSONArray2.put(jSONObject);
                    this.root.put("gift_library", jSONArray2);
                    this.root.put(GIFT_DELETION_EPOCH, System.currentTimeMillis() / 1000);
                    return writeRootAtomic("craftGifts") + " burned=" + i + " total=" + jSONArray2.length();
                }
                return "craftGifts: invalid result";
            }
            return "craftGifts: need 1..4 ids";
        } catch (Throwable th) {
            return "craftGifts FAIL: " + Main.stringify(th);
        }
    }

    private void appendDeletedIds(Set<Long> set) throws Exception {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        JSONArray optJSONArray = this.root.optJSONArray(DELETED_GIFT_IDS);
        if (optJSONArray != null) {
            for (int i = 0; i < optJSONArray.length(); i++) {
                long arrayLong = arrayLong(optJSONArray, i);
                if (arrayLong > 0) {
                    linkedHashSet.add(Long.valueOf(arrayLong));
                }
            }
        }
        if (set != null) {
            linkedHashSet.addAll(set);
        }
        while (linkedHashSet.size() > 512) {
            linkedHashSet.remove(linkedHashSet.iterator().next());
        }
        JSONArray jSONArray = new JSONArray();
        Iterator it = linkedHashSet.iterator();
        while (it.hasNext()) {
            Long l = (Long) it.next();
            if (l != null && l.longValue() > 0) {
                jSONArray.put(Long.valueOf(l.longValue()));
            }
        }
        this.root.put(DELETED_GIFT_IDS, jSONArray);
    }

    private void clearDeletedIdsForEntry(JSONObject jSONObject) {
        JSONArray optJSONArray;
        if (jSONObject == null) {
            return;
        }
        long optLong = jSONObject.optLong("saved_id", 0L);
        long optLong2 = jSONObject.optLong("unique_id", 0L);
        if ((optLong > 0 || optLong2 > 0) && (optJSONArray = this.root.optJSONArray(DELETED_GIFT_IDS)) != null) {
            JSONArray jSONArray = new JSONArray();
            for (int i = 0; i < optJSONArray.length(); i++) {
                long arrayLong = arrayLong(optJSONArray, i);
                if (arrayLong > 0 && arrayLong != optLong && arrayLong != optLong2) {
                    jSONArray.put(Long.valueOf(arrayLong));
                }
            }
            try {
                this.root.put(DELETED_GIFT_IDS, jSONArray);
            } catch (Throwable unused) {
            }
        }
    }

    public synchronized boolean isTransferApplied(String str) {
        if (str != null) {
            if (!str.isEmpty()) {
                JSONArray optJSONArray = this.root.optJSONArray("applied_transfers");
                if (optJSONArray == null) {
                    return false;
                }
                for (int i = 0; i < optJSONArray.length(); i++) {
                    if (str.equals(optJSONArray.optString(i, ""))) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    }

    public synchronized String applyIncomingTransfer(String str, String str2) {
        JSONArray optJSONArray;
        try {
            JSONObject jSONObject = new JSONObject(str);
            clearDeletedIdsForEntry(jSONObject);
            optJSONArray = this.root.optJSONArray("gift_library");
            if (optJSONArray == null) {
                optJSONArray = new JSONArray();
                this.root.put("gift_library", optJSONArray);
            }
            optJSONArray.put(jSONObject);
            JSONArray optJSONArray2 = this.root.optJSONArray("applied_transfers");
            if (optJSONArray2 == null) {
                optJSONArray2 = new JSONArray();
                this.root.put("applied_transfers", optJSONArray2);
            }
            optJSONArray2.put(str2);
            if (optJSONArray2.length() > 500) {
                JSONArray jSONArray = new JSONArray();
                for (int length = optJSONArray2.length() - 500; length < optJSONArray2.length(); length++) {
                    jSONArray.put(optJSONArray2.optString(length, ""));
                }
                this.root.put("applied_transfers", jSONArray);
            }
        } catch (Throwable th) {
            return "applyXfer FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("xfer-in") + " total=" + optJSONArray.length();
    }

    public synchronized String setGiftInject(long j, boolean z) {
        try {
            JSONArray optJSONArray = this.root.optJSONArray("gift_library");
            if (optJSONArray == null) {
                return "setInject: no library";
            }
            int i = 0;
            for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                if (optJSONObject != null && (optJSONObject.optLong("saved_id", 0L) == j || optJSONObject.optLong("unique_id", 0L) == j)) {
                    optJSONObject.put("inject", z);
                    i++;
                }
            }
            return writeRootAtomic("setInject") + " matched=" + i;
        } catch (Throwable th) {
            return "setInject FAIL: " + Main.stringify(th);
        }
    }

    public synchronized String updateGiftEntry(long j, String str) {
        try {
            JSONArray optJSONArray = this.root.optJSONArray("gift_library");
            if (optJSONArray == null) {
                return "updateGift: no library";
            }
            JSONObject jSONObject = new JSONObject(str);
            int i = 0;
            for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                if (optJSONObject != null && (optJSONObject.optLong("saved_id", 0L) == j || optJSONObject.optLong("unique_id", 0L) == j)) {
                    Iterator<String> keys = jSONObject.keys();
                    while (keys.hasNext()) {
                        String next = keys.next();
                        optJSONObject.put(next, jSONObject.opt(next));
                    }
                    i++;
                }
            }
            return writeRootAtomic("updateGift") + " matched=" + i;
        } catch (Throwable th) {
            return "updateGift FAIL: " + Main.stringify(th);
        }
    }

    public synchronized String exportProfileSectionsJson() {
        JSONObject jSONObject;
        jSONObject = new JSONObject();
        try {
            JSONObject jSONObject2 = new JSONObject();
            JSONArray optJSONArray = this.root.optJSONArray("gift_library");
            if (optJSONArray == null) {
                optJSONArray = new JSONArray();
            }
            jSONObject2.put("gift_library", optJSONArray);
            jSONObject2.put("inject_active", this.root.optBoolean("inject_active", false));
            jSONObject2.put("wear_active", this.root.optBoolean("wear_active", false));
            jSONObject2.put("wear_collectible_id", this.root.optLong("wear_collectible_id", 0L));
            JSONObject optJSONObject = this.root.optJSONObject("wear_status_data");
            if (optJSONObject == null) {
                optJSONObject = new JSONObject();
            }
            jSONObject2.put("wear_status_data", optJSONObject);
            jSONObject2.put("cached_gift_id", this.root.optLong("cached_gift_id", 0L));
            putIfObj(jSONObject2, "build_config", this.root.optJSONObject("build_config"));
            putIfObj(jSONObject2, "identity_config", this.root.optJSONObject("identity_config"));
            putIfObj(jSONObject2, "value_config", this.root.optJSONObject("value_config"));
            putIfObj(jSONObject2, "gift_stars_config", this.root.optJSONObject("gift_stars_config"));
            jSONObject.put("nft_gifts", jSONObject2);
            JSONObject jSONObject3 = new JSONObject();
            jSONObject3.put("enabled", this.root.optBoolean("nft_username_enabled", false));
            jSONObject3.put("tokens", toJsonArray(getNftUsernames()));
            jSONObject3.put("selected", this.root.optString("nft_username", ""));
            jSONObject3.put("price_ton", this.root.optString("nft_username_price_ton", "10.8"));
            jSONObject3.put("price_usd", this.root.optString("nft_username_price_usd", "14.68"));
            jSONObject3.put("purchase_date", this.root.optString("nft_username_purchase_date", ""));
            jSONObject3.put("template_b64", this.root.optString("nft_collectible_template_b64", ""));
            jSONObject.put("nft_usernames", jSONObject3);
            JSONObject jSONObject4 = new JSONObject();
            jSONObject4.put("enabled", this.root.optBoolean("nft_number_enabled", false));
            jSONObject4.put("tokens", toJsonArray(getNftNumbers()));
            jSONObject4.put("selected", this.root.optString("nft_number", ""));
            jSONObject4.put("price_ton", this.root.optString("nft_number_price_ton", "10.8"));
            jSONObject4.put("price_usd", this.root.optString("nft_number_price_usd", "14.68"));
            jSONObject4.put("purchase_date", this.root.optString("nft_number_purchase_date", ""));
            jSONObject4.put("template_b64", this.root.optString("nft_number_collectible_template_b64", ""));
            jSONObject.put("nft_number", jSONObject4);
            JSONObject jSONObject5 = new JSONObject();
            jSONObject5.put("enabled", this.root.optBoolean("local_rating_enabled", false));
            jSONObject5.put("value", this.root.optInt("local_rating_value", 0));
            jSONObject5.put("level", this.root.optInt("local_rating_level", 1));
            jSONObject5.put("next_goal", this.root.optInt("local_rating_next_goal", 5000));
            jSONObject.put("local_rating", jSONObject5);
        } catch (Throwable th) {
            try {
                jSONObject.put("error", Main.stringify(th));
            } catch (Throwable unused) {
            }
        }
        return jSONObject.toString();
    }

    public synchronized String importProfileSections(String str, String str2) {
        int i;
        JSONObject optJSONObject;
        JSONObject optJSONObject2;
        JSONObject optJSONObject3;
        JSONObject optJSONObject4;
        try {
            JSONObject jSONObject = new JSONObject(str);
            HashSet hashSet = new HashSet();
            boolean z = false;
            if (str2 != null) {
                for (String str3 : str2.split(",")) {
                    String trim = str3.trim();
                    if (!trim.isEmpty()) {
                        hashSet.add(trim);
                    }
                }
            }
            if (!hashSet.contains("nft_gifts") || (optJSONObject4 = jSONObject.optJSONObject("nft_gifts")) == null) {
                i = 0;
            } else {
                JSONArray optJSONArray = optJSONObject4.optJSONArray("gift_library");
                JSONObject jSONObject2 = this.root;
                if (optJSONArray == null) {
                    optJSONArray = new JSONArray();
                }
                jSONObject2.put("gift_library", optJSONArray);
                this.root.put("inject_active", optJSONObject4.optBoolean("inject_active", false));
                this.root.put("wear_active", optJSONObject4.optBoolean("wear_active", false));
                this.root.put("wear_collectible_id", optJSONObject4.optLong("wear_collectible_id", 0L));
                JSONObject optJSONObject5 = optJSONObject4.optJSONObject("wear_status_data");
                if (optJSONObject5 != null) {
                    this.root.put("wear_status_data", optJSONObject5);
                }
                long optLong = optJSONObject4.optLong("cached_gift_id", 0L);
                if (optLong > 0) {
                    this.root.put("cached_gift_id", optLong);
                }
                putIfObj(this.root, "build_config", optJSONObject4.optJSONObject("build_config"));
                putIfObj(this.root, "identity_config", optJSONObject4.optJSONObject("identity_config"));
                putIfObj(this.root, "value_config", optJSONObject4.optJSONObject("value_config"));
                putIfObj(this.root, "gift_stars_config", optJSONObject4.optJSONObject("gift_stars_config"));
                i = 1;
            }
            if (hashSet.contains("nft_usernames") && (optJSONObject3 = jSONObject.optJSONObject("nft_usernames")) != null) {
                JSONArray optJSONArray2 = optJSONObject3.optJSONArray("tokens");
                this.root.put("nft_usernames", optJSONArray2 != null ? optJSONArray2 : new JSONArray());
                this.root.put("nft_username", firstToken(optJSONArray2, optJSONObject3.optString("selected", "")));
                this.root.put("nft_username_enabled", optJSONObject3.optBoolean("enabled", false));
                this.root.put("nft_username_price_ton", optJSONObject3.optString("price_ton", "10.8"));
                this.root.put("nft_username_price_usd", optJSONObject3.optString("price_usd", "14.68"));
                this.root.put("nft_username_purchase_date", optJSONObject3.optString("purchase_date", ""));
                this.root.put("nft_collectible_template_b64", optJSONObject3.optString("template_b64", ""));
                i++;
            }
            if (hashSet.contains("nft_number") && (optJSONObject2 = jSONObject.optJSONObject("nft_number")) != null) {
                JSONArray optJSONArray3 = optJSONObject2.optJSONArray("tokens");
                this.root.put("nft_numbers", optJSONArray3 != null ? optJSONArray3 : new JSONArray());
                this.root.put("nft_number", firstToken(optJSONArray3, optJSONObject2.optString("selected", "")));
                this.root.put("nft_number_enabled", optJSONObject2.optBoolean("enabled", false));
                this.root.put("nft_number_price_ton", optJSONObject2.optString("price_ton", "10.8"));
                this.root.put("nft_number_price_usd", optJSONObject2.optString("price_usd", "14.68"));
                this.root.put("nft_number_purchase_date", optJSONObject2.optString("purchase_date", ""));
                this.root.put("nft_number_collectible_template_b64", optJSONObject2.optString("template_b64", ""));
                i++;
            }
            if (hashSet.contains("local_rating") && (optJSONObject = jSONObject.optJSONObject("local_rating")) != null) {
                int optInt = optJSONObject.optInt("value", 0);
                this.root.put("local_rating_value", optInt);
                this.root.put("local_rating_level", optJSONObject.optInt("level", 1));
                this.root.put("local_rating_next_goal", optJSONObject.optInt("next_goal", 5000));
                JSONObject jSONObject3 = this.root;
                if (optJSONObject.optBoolean("enabled", false) && optInt > 0) {
                    z = true;
                }
                jSONObject3.put("local_rating_enabled", z);
                i++;
            }
            return i == 0 ? "importProfile: nothing to import" : writeRootAtomic("importProfile") + " sections=" + i;
        } catch (Throwable th) {
            return "importProfile FAIL: " + Main.stringify(th);
        }
    }

    private static void putIfObj(JSONObject jSONObject, String str, JSONObject jSONObject2) {
        if (jSONObject2 != null) {
            try {
                jSONObject.put(str, jSONObject2);
            } catch (Throwable unused) {
            }
        }
    }

    private static String firstToken(JSONArray jSONArray, String str) {
        String optString;
        if (jSONArray != null) {
            try {
                if (jSONArray.length() > 0 && (optString = jSONArray.optString(0, "")) != null) {
                    if (!optString.isEmpty()) {
                        return optString;
                    }
                }
            } catch (Throwable unused) {
            }
        }
        return str != null ? str : "";
    }

    public synchronized String giftLibraryJson() {
        String jSONArray;
        JSONArray optJSONArray = this.root.optJSONArray("gift_library");
        jSONArray = optJSONArray == null ? "[]" : optJSONArray.toString();
        if (jSONArray.length() > 60000) {
            jSONArray = jSONArray.substring(0, 60000) + "...<truncated>";
        }
        return jSONArray;
    }

    public synchronized String settingsJson() {
        JSONObject jSONObject;
        jSONObject = new JSONObject();
        try {
            jSONObject.put("username_enabled", isNftUsernameEnabled());
            jSONObject.put("username_tokens", toArr(getNftUsernames()));
            jSONObject.put("number_enabled", isNftNumberEnabled());
            jSONObject.put("number_tokens", toArr(getNftNumbers()));
            jSONObject.put("rating_enabled", this.root.optBoolean("local_rating_enabled", false));
            jSONObject.put("rating_value", getLocalRatingValue());
            jSONObject.put("rating_level", getLocalRatingLevel());
            jSONObject.put("rating_next_goal", getLocalRatingNextGoal());
            jSONObject.put("verification_mode", getLocalVerificationMode());
            jSONObject.put("hide_official_gifts", this.root.optBoolean("hide_official_gifts_local", false));
            jSONObject.put("wear_active", isWearActive());
            jSONObject.put("wear_collectible_id", getWearCollectibleId());
            jSONObject.put("gift_count", getGiftCount());
        } catch (Throwable th) {
            try {
                jSONObject.put("error", Main.stringify(th));
            } catch (Throwable unused) {
            }
        }
        return jSONObject.toString();
    }

    public synchronized JSONObject buildSyncSnapshot(long j) {
        JSONObject jSONObject;
        jSONObject = new JSONObject();
        try {
            jSONObject.put("plugin_id", "eblannft");
            jSONObject.put("updated_at", System.currentTimeMillis() / 1000);
            jSONObject.put("hide_official_gifts", this.root.optBoolean("hide_official_gifts_local", false));
            boolean z = this.root.optBoolean("wear_active", false) && this.root.optLong("wear_collectible_id", 0L) > 0;
            jSONObject.put("wear_active", z);
            jSONObject.put("wear_collectible_id", z ? this.root.optLong("wear_collectible_id", 0L) : 0L);
            JSONObject optJSONObject = this.root.optJSONObject("wear_status_data");
            jSONObject.put("wear_status_data", (!z || optJSONObject == null) ? new JSONObject() : scalarCopy(optJSONObject));
            String[] nftUsernames = getNftUsernames();
            JSONObject jSONObject2 = new JSONObject();
            jSONObject2.put("enabled", this.root.optBoolean("nft_username_enabled", false) && nftUsernames.length > 0);
            jSONObject2.put("tokens", toJsonArray(nftUsernames));
            jSONObject2.put("price_ton", this.root.optString("nft_username_price_ton", "0"));
            jSONObject2.put("price_usd", this.root.optString("nft_username_price_usd", "0"));
            jSONObject2.put("purchase_date", this.root.optString("nft_username_purchase_date", ""));
            jSONObject.put("username_state", jSONObject2);
            String[] nftNumbers = getNftNumbers();
            JSONObject jSONObject3 = new JSONObject();
            jSONObject3.put("enabled", this.root.optBoolean("nft_number_enabled", false) && nftNumbers.length > 0);
            jSONObject3.put("tokens", toJsonArray(nftNumbers));
            jSONObject3.put("price_ton", this.root.optString("nft_number_price_ton", "0"));
            jSONObject3.put("price_usd", this.root.optString("nft_number_price_usd", "0"));
            jSONObject3.put("purchase_date", this.root.optString("nft_number_purchase_date", ""));
            jSONObject.put("number_state", jSONObject3);
            JSONObject jSONObject4 = new JSONObject();
            jSONObject4.put("enabled", this.root.optBoolean("local_rating_enabled", false));
            jSONObject4.put("value", this.root.optInt("local_rating_value", 0));
            jSONObject4.put("level", this.root.optInt("local_rating_level", 1));
            jSONObject4.put("next_goal", this.root.optInt("local_rating_next_goal", 0));
            jSONObject.put("rating_state", jSONObject4);
            jSONObject.put("gifts", buildSyncGifts(j));
            JSONArray optJSONArray = this.root.optJSONArray(DELETED_GIFT_IDS);
            if (optJSONArray != null && optJSONArray.length() > 0) {
                jSONObject.put(DELETED_GIFT_IDS, new JSONArray(optJSONArray.toString()));
            }
            long optLong = this.root.optLong(GIFT_DELETION_EPOCH, 0L);
            if (optLong > 0) {
                jSONObject.put(GIFT_DELETION_EPOCH, optLong);
                jSONObject.put("authoritative_gift_state", true);
            }
        } catch (Throwable th) {
            try {
                jSONObject.put("error", Main.stringify(th));
            } catch (Throwable unused) {
            }
        }
        return jSONObject;
    }

    private JSONArray buildSyncGifts(long j) throws Exception {
        JSONArray jSONArray = new JSONArray();
        JSONArray optJSONArray = this.root.optJSONArray("gift_library");
        if (optJSONArray != null) {
            int i = 0;
            for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
                if (optJSONObject != null) {
                    String optString = optJSONObject.optString("b64", "");
                    if (optString == null || optString.isEmpty()) {
                        optString = optJSONObject.optString("payload_b64", "");
                    }
                    if (optString != null && optString.length() >= 16) {
                        JSONObject optJSONObject2 = optJSONObject.optJSONObject("identity_config");
                        long optLong = optJSONObject2 != null ? optJSONObject2.optLong("to_user_id", 0L) : 0L;
                        if (j <= 0 || optLong <= 0 || optLong == j) {
                            JSONObject jSONObject = new JSONObject();
                            jSONObject.put("b64", optString);
                            for (String str : GIFT_STR_KEYS) {
                                String optString2 = optJSONObject.optString(str, "");
                                if (optString2 != null && !optString2.isEmpty()) {
                                    jSONObject.put(str, optString2);
                                }
                            }
                            for (String str2 : GIFT_INT_KEYS) {
                                Object opt = optJSONObject.opt(str2);
                                if (opt instanceof Number) {
                                    jSONObject.put(str2, ((Number) opt).longValue());
                                }
                            }
                            for (String str3 : GIFT_BOOL_KEYS) {
                                if (optJSONObject.has(str3)) {
                                    jSONObject.put(str3, optJSONObject.optBoolean(str3, false));
                                }
                            }
                            for (String str4 : GIFT_CFG_KEYS) {
                                JSONObject optJSONObject3 = optJSONObject.optJSONObject(str4);
                                if (optJSONObject3 != null) {
                                    jSONObject.put(str4, scalarCopy(optJSONObject3));
                                }
                            }
                            jSONArray.put(jSONObject);
                            i++;
                            if (i >= 64) {
                                break;
                            }
                        }
                    }
                }
            }
        }
        return jSONArray;
    }

    private static JSONObject scalarCopy(JSONObject jSONObject) {
        JSONObject jSONObject2 = new JSONObject();
        Iterator<String> keys = jSONObject.keys();
        if (keys != null) {
            while (keys.hasNext()) {
                String next = keys.next();
                Object opt = jSONObject.opt(next);
                if (opt == null || JSONObject.NULL.equals(opt) || (opt instanceof String) || (opt instanceof Number) || (opt instanceof Boolean)) {
                    try {
                        jSONObject2.put(next, opt);
                    } catch (Throwable unused) {
                    }
                }
            }
        }
        return jSONObject2;
    }

    private static JSONArray toJsonArray(String[] strArr) {
        JSONArray jSONArray = new JSONArray();
        if (strArr != null) {
            for (String str : strArr) {
                if (str != null && !str.isEmpty()) {
                    jSONArray.put(str);
                }
            }
        }
        return jSONArray;
    }

    public String rawJson() {
        String jSONObject = this.root.toString();
        if (jSONObject.length() <= 4000) {
            return jSONObject;
        }
        return jSONObject.substring(0, 4000) + "...<truncated>";
    }

    public String selfTestPersist() {
        File file = new File(this.dataDir, "dex_store_selftest.json.tmp");
        File file2 = new File(this.dataDir, "dex_store_selftest.json");
        try {
            long j = (this.uid % 1000) + 1000;
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("marker", j);
            jSONObject.put("uid", this.uid);
            jSONObject.put("note", "phase1 round-trip");
            writeFile(file, jSONObject.toString());
            if (file2.exists()) {
                file2.delete();
            }
            if (!file.renameTo(file2)) {
                return "selftest FAIL: rename";
            }
            long optLong = new JSONObject(readFile(file2)).optLong("marker", -1L);
            return "selftest " + (optLong == j ? "OK" : "MISMATCH") + " marker=" + optLong + " path=" + file2.getAbsolutePath();
        } catch (Throwable th) {
            return "selftest FAIL: " + Main.stringify(th);
        }
    }

    public static String inspect(String str) {
        try {
            File file = new File(str);
            if (file.exists() && file.isFile()) {
                JSONObject jSONObject = new JSONObject(readFile(file));
                JSONArray optJSONArray = jSONObject.optJSONArray("gift_library");
                JSONArray optJSONArray2 = jSONObject.optJSONArray("nft_usernames");
                JSONArray optJSONArray3 = jSONObject.optJSONArray("nft_numbers");
                return "gifts=" + (optJSONArray == null ? 0 : optJSONArray.length()) + " wear=" + jSONObject.optBoolean("wear_active", false) + " username=" + jSONObject.optBoolean("nft_username_enabled", false) + "(" + (optJSONArray2 == null ? 0 : optJSONArray2.length()) + ") number=" + jSONObject.optBoolean("nft_number_enabled", false) + "(" + (optJSONArray3 == null ? 0 : optJSONArray3.length()) + ") rating=" + jSONObject.optInt("local_rating_value", 0) + " cache_uid=" + jSONObject.optLong("cache_user_id", 0L);
            }
            return "missing";
        } catch (Throwable th) {
            return "inspect FAIL: " + Main.stringify(th);
        }
    }

    public synchronized String saveWear(long j, JSONObject jSONObject) {
        try {
            this.root.put("wear_active", j > 0);
            this.root.put("wear_collectible_id", j);
            if (jSONObject != null) {
                this.root.put("wear_status_data", jSONObject);
            }
        } catch (Throwable th) {
            return "saveWear FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("saveWear cid=" + j);
    }

    public synchronized String saveRoot(String str) {
        try {
        } catch (Throwable th) {
            return "saveRoot FAIL: " + Main.stringify(th);
        }
        return writeRootAtomic("saveRoot[" + str + "]");
    }

    private String writeRootAtomic(String str) throws Exception {
        StringBuilder append;
        String str2;
        if (this.writeBlocked) {
            String reload = reload();
            if (this.writeBlocked) {
                try {
                    writeFile(new File(this.cacheFile.getAbsolutePath() + ".recover"), this.root.toString());
                } catch (Throwable unused) {
                }
                return str + " BLOCKED (cache unreadable at load; wrote .recover, live file kept) " + reload;
            }
        }
        String jSONObject = this.root.toString();
        if (!this.loadedFromDisk && richness(this.root) == 0 && anyDataFileExists()) {
            try {
                writeFile(new File(this.cacheFile.getAbsolutePath() + ".recover"), jSONObject);
            } catch (Throwable unused2) {
            }
            return str + " BLOCKED (empty root would wipe existing cache; wrote .recover)";
        }
        this.writeVersion++;
        File file = new File(this.cacheFile.getAbsolutePath() + ".tmp");
        File file2 = new File(this.cacheFile.getAbsolutePath() + ".bak");
        writeFile(file, jSONObject);
        if (this.cacheFile.exists()) {
            try {
                String readFile = readFile(this.cacheFile);
                new JSONObject(readFile);
                writeFile(file2, readFile);
            } catch (Throwable unused3) {
            }
        }
        boolean renameTo = file.renameTo(this.cacheFile);
        if (!renameTo) {
            try {
                this.cacheFile.delete();
                renameTo = file.renameTo(this.cacheFile);
            } catch (Throwable unused4) {
            }
        }
        if (renameTo) {
            this.loadedFromDisk = true;
        }
        if (renameTo) {
            str2 = this.cacheFile.getName();
            append = new StringBuilder().append(str).append(" OK -> ");
        } else {
            append = new StringBuilder().append(str);
            str2 = " rename FAIL";
        }
        return append.append(str2).toString();
    }

    private static String readFile(File file) throws Exception {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[8192];
            while (true) {
                int read = fileInputStream.read(bArr);
                if (read == -1) {
                    return new String(byteArrayOutputStream.toByteArray(), "UTF-8");
                }
                byteArrayOutputStream.write(bArr, 0, read);
            }
        } finally {
            fileInputStream.close();
        }
    }

    private static void writeFile(File file, String str) throws Exception {
        FileOutputStream fileOutputStream = new FileOutputStream(file);
        try {
            fileOutputStream.write(str.getBytes("UTF-8"));
            fileOutputStream.flush();
            try {
                fileOutputStream.getFD().sync();
            } catch (Throwable unused) {
            }
        } finally {
            fileOutputStream.close();
        }
    }
}
