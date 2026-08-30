package com.eblannft.core;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class SyncClient {
    static final int BADGE_INTERVAL_MS = 120000;
    private static final String CHANNEL_KEY_PREFIX = "tg-channel:";
    static final String DEFAULT_KEY = "";
    static final String DEFAULT_SERVER = "";
    static final long FULL_PUSH_INTERVAL_MS = 45000;
    static final int INITIAL_DELAY_MS = 8000;
    static final int PULL_INTERVAL_MS = 6000;
    static final int PULL_TICK_MS = 1000;
    static final int PUSH_INTERVAL_MS = 12000;
    static final int TIMEOUT_MS = 6000;
    static final int TRANSFER_INTERVAL_MS = 8000;
    private static final String USER_KEY_PREFIX = "tg-main:";
    static final long WATCH_REPULL_MS = 10000;
    static final long WATCH_TTL_MS = 20000;
    private volatile Badges badges;
    private volatile long myId;
    private volatile String pluginKey;
    private Thread pullThread;
    private Thread pushThread;
    private volatile RecordSink recordSink;
    private volatile String serverUrl;
    private volatile Store store;
    private volatile TransferSink transferSink;
    private volatile boolean enabled = true;
    private volatile boolean running = false;
    private volatile long lastBadgeFetchMs = 0;
    volatile long badgeAttempts = 0;
    volatile long badgeOk = 0;
    volatile long badgeFail = 0;
    volatile String lastBadgeResult = "(none)";
    private volatile long lastTransferFetchMs = 0;
    volatile long xferPushOk = 0;
    volatile long xferPushFail = 0;
    volatile long xferPolls = 0;
    volatile long xferApplied = 0;
    volatile String lastTransferResult = "(none)";
    private final ConcurrentHashMap<Long, JSONObject> cache = new ConcurrentHashMap<>();
    private final ConcurrentHashMap<Long, Long> cacheTs = new ConcurrentHashMap<>();
    private final ConcurrentHashMap<Long, Integer> cacheFingerprint = new ConcurrentHashMap<>();
    private final LinkedHashSet<Long> pullQueue = new LinkedHashSet<>();
    private final Object lock = new Object();
    volatile long pushAttempts = 0;
    volatile long pushOk = 0;
    volatile long pushFail = 0;
    volatile int lastPayloadBytes = 0;
    volatile String lastPushResult = "(none)";
    volatile long pullAttempts = 0;
    volatile long pullOk = 0;
    volatile long pullFail = 0;
    volatile long pullUnchanged = 0;
    volatile String lastPullResult = "(none)";
    volatile String lastSelfTest = "(none)";
    volatile String lastError = "";
    private volatile long lastFullPushMs = 0;
    private volatile long lastPushedVersion = -1;
    private final ConcurrentHashMap<Long, Long> watched = new ConcurrentHashMap<>();

    interface RecordSink {
        void onRecord(long j, JSONObject jSONObject);
    }

    interface TransferSink {
        String apply(JSONObject jSONObject);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String[] http(String str, String str2, String str3) {
        return new String[]{"000", ""};
    }

    void start() {
    }

    private static String keyFor(long j) {
        StringBuilder sb;
        if (j >= 0) {
            sb = new StringBuilder(USER_KEY_PREFIX);
        } else {
            j = -j;
            sb = new StringBuilder(CHANNEL_KEY_PREFIX);
        }
        return sb.append(j).toString();
    }

    void bindRecordSink(RecordSink recordSink) {
        this.recordSink = recordSink;
    }

    SyncClient(long j, Store store, String str, String str2) {
        this.myId = j;
        this.store = store;
        this.serverUrl = trimUrl(str);
        this.pluginKey = str2 == null ? "" : str2;
    }

    private static String trimUrl(String str) {
        if (str == null || str.isEmpty()) {
            return "";
        }
        while (str.endsWith("/")) {
            str = str.substring(0, str.length() - 1);
        }
        return str;
    }

    void setEnabled(boolean z) {
        this.enabled = z;
    }

    void bindBadges(Badges badges) {
        this.badges = badges;
    }

    void bindTransferSink(TransferSink transferSink) {
        this.transferSink = transferSink;
    }

    void updateEndpoint(String str, String str2) {
        if (str != null && !str.isEmpty()) {
            this.serverUrl = trimUrl(str);
        }
        if (str2 != null) {
            this.pluginKey = str2;
        }
        synchronized (this.lock) {
            this.cache.clear();
            this.cacheTs.clear();
            this.cacheFingerprint.clear();
            this.pullQueue.clear();
        }
        this.watched.clear();
    }

    synchronized void switchAccount(long j, Store store) {
        this.myId = j;
        if (store != null) {
            this.store = store;
        }
        this.lastPushedVersion = -1L;
        this.lastTransferFetchMs = 0L;
        synchronized (this.lock) {
            this.cache.clear();
            this.cacheTs.clear();
            this.cacheFingerprint.clear();
            this.pullQueue.clear();
        }
        this.watched.clear();
    }

    String getServer() {
        return this.serverUrl;
    }

    /* renamed from: com.eblannft.core.SyncClient$1, reason: invalid class name */
    class AnonymousClass1 implements Runnable {
        AnonymousClass1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            SyncClient.this.pushLoop();
        }
    }

    /* renamed from: com.eblannft.core.SyncClient$2, reason: invalid class name */
    class AnonymousClass2 implements Runnable {
        AnonymousClass2() {
        }

        @Override // java.lang.Runnable
        public void run() {
            SyncClient.this.pullLoop();
        }
    }

    void stop() {
        this.running = false;
        Thread thread = this.pushThread;
        if (thread != null) {
            thread.interrupt();
            this.pushThread = null;
        }
        Thread thread2 = this.pullThread;
        if (thread2 != null) {
            thread2.interrupt();
            this.pullThread = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pushLoop() {
        try {
            Thread.sleep(8000L);
            while (this.running) {
                try {
                    Store store = this.store;
                    boolean z = true;
                    boolean z2 = (store == null || this.serverUrl.equals(store.getLastSyncServer())) ? false : true;
                    long currentTimeMillis = System.currentTimeMillis();
                    boolean z3 = currentTimeMillis - this.lastFullPushMs > FULL_PUSH_INTERVAL_MS;
                    if (!z2 && !z3) {
                        z = false;
                    }
                    String pushOnce = pushOnce(z);
                    if (pushOnce != null && (pushOnce.startsWith("OK") || pushOnce.startsWith("skip-empty"))) {
                        this.lastFullPushMs = currentTimeMillis;
                        if (z2) {
                            store.setLastSyncServer(this.serverUrl);
                        }
                    }
                } catch (Throwable th) {
                    this.lastError = "loop: " + Main.stringify(th);
                }
                Thread.sleep(12000L);
            }
        } catch (InterruptedException unused) {
        }
    }

    String pushNowAsync() {
        if (!this.enabled) {
            return "disabled";
        }
        Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.SyncClient.3
            @Override // java.lang.Runnable
            public void run() {
                try {
                    SyncClient.this.pushOnce(true);
                } catch (Throwable unused) {
                }
            }
        }, "eblannft-sync-pushnow");
        thread.setDaemon(true);
        thread.start();
        return "push scheduled — tap 'poll sync' for result";
    }

    void pushAuthoritativeStateAsync() {
        pushNowAsync();
    }

    synchronized String pushOnce() {
        return pushOnce(false);
    }

    synchronized String pushOnce(boolean z) {
        String str;
        if (!this.enabled) {
            this.lastPushResult = "disabled";
            return this.lastPushResult;
        }
        if (this.myId <= 0) {
            this.lastPushResult = "no-uid";
            return this.lastPushResult;
        }
        if (this.store == null) {
            this.lastPushResult = "no-store";
            return this.lastPushResult;
        }
        long writeVersion = this.store.getWriteVersion();
        if (!z && writeVersion == this.lastPushedVersion) {
            this.lastPushResult = "skip-unchanged (v" + writeVersion + ")";
            return this.lastPushResult;
        }
        this.pushAttempts++;
        try {
            JSONObject buildSyncSnapshot = this.store.buildSyncSnapshot(this.myId);
            if (snapshotEmpty(buildSyncSnapshot)) {
                this.lastPushResult = "skip-empty (no local data — server kept)";
                return this.lastPushResult;
            }
            String jSONObject = buildSyncSnapshot.toString();
            this.lastPayloadBytes = jSONObject.getBytes("UTF-8").length;
            String[] http = http("PUT", "" + (USER_KEY_PREFIX + this.myId) + "/state", jSONObject);
            int parseInt = parseInt(http[0]);
            if (parseInt >= 200 && parseInt < 300 && (str = http[1]) != null && str.contains("\"ok\"") && http[1].contains("true")) {
                this.pushOk++;
                this.lastPushedVersion = writeVersion;
                this.lastPushResult = "OK " + parseInt + " bytes=" + this.lastPayloadBytes;
            } else {
                this.pushFail++;
                this.lastPushResult = "FAIL code=" + http[0] + " body=" + trunc(http[1], 120);
            }
            return this.lastPushResult;
        } catch (Throwable th) {
            this.pushFail++;
            this.lastError = "push: " + Main.stringify(th);
            this.lastPushResult = "EXC " + trunc(this.lastError, 160);
            return this.lastPushResult;
        }
    }

    private static boolean snapshotEmpty(JSONObject jSONObject) {
        try {
            if (!jSONObject.optBoolean("authoritative_gift_state", false) && jSONObject.optLong("gift_deletion_epoch", 0L) <= 0) {
                JSONArray optJSONArray = jSONObject.optJSONArray("gifts");
                if ((optJSONArray != null && optJSONArray.length() > 0) || jSONObject.optBoolean("wear_active", false)) {
                    return false;
                }
                JSONObject optJSONObject = jSONObject.optJSONObject("username_state");
                if (optJSONObject != null && optJSONObject.optBoolean("enabled", false)) {
                    return false;
                }
                JSONObject optJSONObject2 = jSONObject.optJSONObject("number_state");
                if (optJSONObject2 != null && optJSONObject2.optBoolean("enabled", false)) {
                    return false;
                }
                JSONObject optJSONObject3 = jSONObject.optJSONObject("rating_state");
                if (optJSONObject3 != null) {
                    return !optJSONObject3.optBoolean("enabled", false);
                }
                return true;
            }
        } catch (Throwable unused) {
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pullLoop() {
        Long l;
        try {
            Thread.sleep(4000L);
            while (this.running) {
                if (this.badges != null && System.currentTimeMillis() - this.lastBadgeFetchMs > 120000) {
                    try {
                        fetchBadges();
                    } catch (Throwable th) {
                        this.lastError = "badges: " + Main.stringify(th);
                    }
                }
                if (this.transferSink != null && this.enabled && this.myId > 0 && System.currentTimeMillis() - this.lastTransferFetchMs > 8000) {
                    try {
                        fetchTransfers();
                    } catch (Throwable th2) {
                        this.lastError = "xfer: " + Main.stringify(th2);
                    }
                }
                if (this.enabled) {
                    try {
                        requeueWatched();
                    } catch (Throwable th3) {
                        this.lastError = "watch: " + Main.stringify(th3);
                    }
                }
                synchronized (this.lock) {
                    Iterator<Long> it = this.pullQueue.iterator();
                    if (it.hasNext()) {
                        l = it.next();
                        it.remove();
                    } else {
                        l = null;
                    }
                }
                if (l != null) {
                    try {
                        fetchOne(l.longValue());
                    } catch (Throwable th4) {
                        this.lastError = "pull: " + Main.stringify(th4);
                    }
                }
                try {
                    Thread.sleep(1000L);
                } catch (InterruptedException unused) {
                    return;
                }
            }
        } catch (InterruptedException unused2) {
        }
    }

    void requestRemoteState(long j) {
        if (this.enabled) {
            if (j == 0 || j == this.myId) {
                return;
            }
            this.watched.put(Long.valueOf(j), Long.valueOf(System.currentTimeMillis()));
            synchronized (this.lock) {
                if (this.pullQueue.contains(Long.valueOf(j))) {
                    return;
                }
                if (System.currentTimeMillis() - (this.cacheTs.containsKey(Long.valueOf(j)) ? this.cacheTs.get(Long.valueOf(j)).longValue() : 0L) > 6000) {
                    this.pullQueue.add(Long.valueOf(j));
                }
            }
        }
    }

    private void requeueWatched() {
        long currentTimeMillis = System.currentTimeMillis();
        for (Map.Entry<Long, Long> entry : this.watched.entrySet()) {
            long longValue = entry.getKey().longValue();
            if (currentTimeMillis - entry.getValue().longValue() > WATCH_TTL_MS) {
                this.watched.remove(entry.getKey());
            } else {
                synchronized (this.lock) {
                    if (!this.pullQueue.contains(Long.valueOf(longValue))) {
                        if (currentTimeMillis - (this.cacheTs.containsKey(Long.valueOf(longValue)) ? this.cacheTs.get(Long.valueOf(longValue)).longValue() : 0L) > WATCH_REPULL_MS) {
                            this.pullQueue.add(Long.valueOf(longValue));
                        }
                    }
                }
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x006e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void fetchOne(long j) {
        String str;
        boolean z;
        this.pullAttempts++;
        Long l = null;
        String[] http = http("GET", "" + keyFor(j) + "/state", null);
        boolean z2 = false;
        int parseInt = parseInt(http[0]);
        if (parseInt >= 200 && parseInt < 300 && (str = http[1]) != null && str.length() > 2) {
            try {
                JSONObject jSONObject = new JSONObject(http[1]);
                int hashCode = http[1].hashCode();
                Integer num = this.cacheFingerprint.get(Long.valueOf(j));
                if (num != null && num.intValue() == hashCode) {
                    z = false;
                    synchronized (this.lock) {
                        this.cache.put(Long.valueOf(j), jSONObject);
                        this.cacheTs.put(Long.valueOf(j), Long.valueOf(System.currentTimeMillis()));
                        this.cacheFingerprint.put(Long.valueOf(j), Integer.valueOf(hashCode));
                        if (this.cache.size() > 256) {
                            long j2 = Long.MAX_VALUE;
                            for (Map.Entry<Long, Long> entry : this.cacheTs.entrySet()) {
                                if (entry.getValue().longValue() < j2) {
                                    j2 = entry.getValue().longValue();
                                    l = entry.getKey();
                                }
                            }
                            if (l != null) {
                                this.cache.remove(l);
                                this.cacheTs.remove(l);
                                this.cacheFingerprint.remove(l);
                            }
                        }
                    }
                    this.pullOk++;
                    JSONObject optJSONObject = jSONObject.optJSONObject("username_state");
                    JSONObject optJSONObject2 = jSONObject.optJSONObject("number_state");
                    JSONObject optJSONObject3 = jSONObject.optJSONObject("rating_state");
                    int remoteGiftCount = remoteGiftCount(jSONObject);
                    boolean optBoolean = jSONObject.optBoolean("wear_active", false);
                    boolean z3 = optJSONObject != null && optJSONObject.optBoolean("enabled", false);
                    boolean z4 = optJSONObject2 != null && optJSONObject2.optBoolean("enabled", false);
                    if (optJSONObject3 != null && optJSONObject3.optBoolean("enabled", false)) {
                        z2 = true;
                    }
                    this.lastPullResult = "OK uid=" + j + " gifts=" + remoteGiftCount + " wear=" + optBoolean + " un=" + z3 + " num=" + z4 + " rat=" + z2;
                    RecordSink recordSink = this.recordSink;
                    if (!z || recordSink == null) {
                        if (z) {
                            return;
                        }
                        this.pullUnchanged++;
                        return;
                    } else {
                        try {
                            recordSink.onRecord(j, jSONObject);
                            return;
                        } catch (Throwable th) {
                            this.lastError = "recSink: " + Main.stringify(th);
                            return;
                        }
                    }
                }
                z = true;
                synchronized (this.lock) {
                }
            } catch (Throwable th2) {
                this.pullFail++;
                this.lastPullResult = "parse FAIL uid=" + j + " " + trunc(Main.stringify(th2), 120);
            }
        } else {
            this.pullFail++;
            this.lastPullResult = "FAIL uid=" + j + " code=" + http[0];
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void fetchBadges() {
        String str;
        if (this.badges == null) {
            return;
        }
        this.badgeAttempts++;
        this.lastBadgeFetchMs = System.currentTimeMillis();
        String[] http = http("GET", "", null);
        int parseInt = parseInt(http[0]);
        if (parseInt >= 200 && parseInt < 300 && (str = http[1]) != null && str.length() > 2) {
            if (this.badges.updateFromJson(http[1])) {
                this.badgeOk++;
                this.lastBadgeResult = "OK code=" + parseInt + " badges=" + this.badges.size();
                return;
            } else {
                this.badgeFail++;
                this.lastBadgeResult = "parse FAIL " + trunc(this.badges.lastError, 120);
                return;
            }
        }
        this.badgeFail++;
        this.lastBadgeResult = "FAIL code=" + http[0];
    }

    String fetchBadgesNowAsync() {
        Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.SyncClient.4
            @Override // java.lang.Runnable
            public void run() {
                try {
                    SyncClient.this.fetchBadges();
                } catch (Throwable unused) {
                }
            }
        }, "eblannft-badges-now");
        thread.setDaemon(true);
        thread.start();
        return "badge fetch scheduled — tap 'poll sync' for result";
    }

    boolean pushTransfer(long j, String str) {
        String str2;
        if (!this.enabled) {
            this.lastTransferResult = "push disabled";
            return false;
        }
        try {
            String[] http = http("PUT", "" + j, str);
            int parseInt = parseInt(http[0]);
            boolean z = parseInt >= 200 && parseInt < 300 && (str2 = http[1]) != null && str2.contains("\"ok\"");
            if (z) {
                this.xferPushOk++;
                this.lastTransferResult = "push OK -> " + j;
                return z;
            }
            this.xferPushFail++;
            this.lastTransferResult = "push FAIL code=" + http[0] + " " + trunc(http[1], 160);
            return z;
        } catch (Throwable th) {
            this.xferPushFail++;
            this.lastError = "xferpush: " + Main.stringify(th);
            this.lastTransferResult = "push EXC " + trunc(Main.stringify(th), 120);
            return false;
        }
    }

    boolean mergeRemoteGift(long j, String str) {
        String str2;
        if (!this.enabled) {
            this.lastTransferResult = "merge disabled";
            return false;
        }
        try {
            String[] http = http("POST", "" + keyFor(j) + "/gifts", "{\"gifts\":[" + str + "]}");
            int parseInt = parseInt(http[0]);
            boolean z = parseInt >= 200 && parseInt < 300 && (str2 = http[1]) != null && str2.contains("\"ok\"");
            if (z) {
                this.lastTransferResult = "merge OK -> " + j;
                return z;
            }
            this.lastTransferResult = "merge FAIL code=" + http[0] + " " + trunc(http[1], 160);
            return z;
        } catch (Throwable th) {
            this.lastError = "merge: " + Main.stringify(th);
            this.lastTransferResult = "merge EXC " + trunc(Main.stringify(th), 120);
            return false;
        }
    }

    String pushTransferAsync(final long j, final String str) {
        if (!this.enabled) {
            return "disabled";
        }
        Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.SyncClient.5
            @Override // java.lang.Runnable
            public void run() {
                String str2;
                try {
                    String[] http = SyncClient.this.http("PUT", "" + j, str);
                    int parseInt = SyncClient.parseInt(http[0]);
                    if (parseInt >= 200 && parseInt < 300 && (str2 = http[1]) != null && str2.contains("\"ok\"")) {
                        SyncClient.this.xferPushOk++;
                        SyncClient.this.lastTransferResult = "push OK -> " + j;
                    } else {
                        SyncClient.this.xferPushFail++;
                        SyncClient.this.lastTransferResult = "push FAIL code=" + http[0] + " " + SyncClient.trunc(http[1], 120);
                    }
                } catch (Throwable th) {
                    SyncClient.this.xferPushFail++;
                    SyncClient.this.lastError = "xferpush: " + Main.stringify(th);
                }
            }
        }, "eblannft-xfer-push");
        thread.setDaemon(true);
        thread.start();
        return "transfer push scheduled -> " + j;
    }

    private void fetchTransfers() {
        String str;
        String str2;
        this.lastTransferFetchMs = System.currentTimeMillis();
        this.xferPolls++;
        TransferSink transferSink = this.transferSink;
        if (transferSink == null) {
            return;
        }
        String[] http = http("GET", "" + this.myId, null);
        int parseInt = parseInt(http[0]);
        if (parseInt < 200 || parseInt >= 300 || (str = http[1]) == null || str.length() < 2) {
            this.lastTransferResult = "poll FAIL code=" + http[0];
            return;
        }
        try {
            JSONArray optJSONArray = new JSONObject(http[1]).optJSONArray("transfers");
            int length = optJSONArray == null ? 0 : optJSONArray.length();
            ArrayList arrayList = new ArrayList();
            for (int i = 0; i < length; i++) {
                JSONObject optJSONObject = optJSONArray.optJSONObject(i);
                if (optJSONObject != null) {
                    try {
                        str2 = transferSink.apply(optJSONObject);
                    } catch (Throwable th) {
                        this.lastError = "apply: " + Main.stringify(th);
                        str2 = null;
                    }
                    if (str2 != null && !str2.isEmpty()) {
                        arrayList.add(str2);
                        this.xferApplied++;
                    }
                }
            }
            if (!arrayList.isEmpty()) {
                ackTransfers(arrayList);
            }
            this.lastTransferResult = "poll OK got=" + length + " acked=" + arrayList.size();
        } catch (Throwable th2) {
            this.lastTransferResult = "poll parse FAIL " + trunc(Main.stringify(th2), 120);
        }
    }

    private void ackTransfers(List<String> list) {
        try {
            JSONArray jSONArray = new JSONArray();
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                jSONArray.put(it.next());
            }
            JSONObject jSONObject = new JSONObject();
            jSONObject.put("event_ids", jSONArray);
            http("POST", "" + this.myId + "/ack", jSONObject.toString());
        } catch (Throwable th) {
            this.lastError = "xferack: " + Main.stringify(th);
        }
    }

    JSONObject getCachedRecord(long j) {
        return this.cache.get(Long.valueOf(j));
    }

    int cacheSize() {
        return this.cache.size();
    }

    static int remoteGiftCount(JSONObject jSONObject) {
        JSONArray optJSONArray;
        if (jSONObject == null || (optJSONArray = jSONObject.optJSONArray("gifts")) == null) {
            return 0;
        }
        int i = 0;
        for (int i2 = 0; i2 < optJSONArray.length(); i2++) {
            JSONObject optJSONObject = optJSONArray.optJSONObject(i2);
            if (optJSONObject != null) {
                String optString = optJSONObject.optString("b64", "");
                if (optString == null || optString.isEmpty()) {
                    optString = optJSONObject.optString("payload_b64", "");
                }
                if (optString != null && optString.length() >= 16) {
                    i++;
                }
            }
        }
        return i;
    }

    String pullSelfTestAsync() {
        Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.SyncClient.6
            @Override // java.lang.Runnable
            public void run() {
                String str;
                SyncClient.this.pullAttempts++;
                SyncClient syncClient = SyncClient.this;
                String[] http = syncClient.http("GET", "" + syncClient.myId + "/state", null);
                boolean z = false;
                int parseInt = SyncClient.parseInt(http[0]);
                if (parseInt >= 200 && parseInt < 300 && (str = http[1]) != null && str.length() > 2) {
                    try {
                        JSONObject jSONObject = new JSONObject(http[1]);
                        JSONObject optJSONObject = jSONObject.optJSONObject("username_state");
                        SyncClient.this.pullOk++;
                        SyncClient syncClient2 = SyncClient.this;
                        int remoteGiftCount = SyncClient.remoteGiftCount(jSONObject);
                        boolean optBoolean = jSONObject.optBoolean("wear_active", false);
                        if (optJSONObject != null && optJSONObject.optBoolean("enabled", false)) {
                            z = true;
                        }
                        syncClient2.lastSelfTest = "OK code=" + parseInt + " gifts=" + remoteGiftCount + " wear=" + optBoolean + " username=" + z;
                        return;
                    } catch (Throwable th) {
                        SyncClient.this.pullFail++;
                        SyncClient.this.lastSelfTest = "parse FAIL " + SyncClient.trunc(Main.stringify(th), 120);
                        return;
                    }
                }
                SyncClient.this.pullFail++;
                SyncClient.this.lastSelfTest = "FAIL code=" + http[0];
            }
        }, "eblannft-sync-pulltest");
        thread.setDaemon(true);
        thread.start();
        return "pull self-test scheduled — tap 'poll sync' for result";
    }

    private static String readStream(InputStream inputStream) throws Exception {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[4096];
        while (true) {
            int read = inputStream.read(bArr);
            if (read == -1) {
                inputStream.close();
                return new String(byteArrayOutputStream.toByteArray(), "UTF-8");
            }
            byteArrayOutputStream.write(bArr, 0, read);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int parseInt(String str) {
        try {
            return Integer.parseInt(str.trim());
        } catch (Exception unused) {
            return -1;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String trunc(String str, int i) {
        if (str == null) {
            return "null";
        }
        if (str.length() <= i) {
            return str;
        }
        return str.substring(0, i) + "...";
    }

    String poll() {
        String str;
        String str2;
        String str3;
        boolean z = this.enabled;
        String str4 = this.serverUrl;
        long j = this.myId;
        long j2 = this.pushAttempts;
        long j3 = this.pushOk;
        long j4 = this.pushFail;
        int i = this.lastPayloadBytes;
        String str5 = this.lastPushResult;
        long j5 = this.pullAttempts;
        long j6 = this.pullOk;
        long j7 = this.pullFail;
        long j8 = this.pullUnchanged;
        int cacheSize = cacheSize();
        String str6 = this.lastPullResult;
        String str7 = this.lastSelfTest;
        long j9 = this.badgeAttempts;
        long j10 = this.badgeOk;
        long j11 = this.badgeFail;
        String str8 = this.lastBadgeResult;
        long j12 = this.xferPolls;
        long j13 = this.xferApplied;
        long j14 = this.xferPushOk;
        long j15 = this.xferPushFail;
        String str9 = this.lastTransferResult;
        if (this.lastError.isEmpty()) {
            str2 = str7;
            str3 = "";
            str = str9;
        } else {
            str = str9;
            str2 = str7;
            str3 = " err=[" + trunc(this.lastError, 200) + "]";
        }
        return "enabled=" + z + " server=" + str4 + " uid=" + j + " | push[attempts=" + j2 + " ok=" + j3 + " fail=" + j4 + " bytes=" + i + " last=" + str5 + "] | pull[attempts=" + j5 + " ok=" + j6 + " fail=" + j7 + " unchanged=" + j8 + " cache=" + cacheSize + " last=" + str6 + " selftest=" + str2 + "] | badge[attempts=" + j9 + " ok=" + j10 + " fail=" + j11 + " last=" + str8 + "] | XFER[polls=" + j12 + " applied=" + j13 + " pushOk=" + j14 + " pushFail=" + j15 + " last=" + str + "]" + str3;
    }
}
