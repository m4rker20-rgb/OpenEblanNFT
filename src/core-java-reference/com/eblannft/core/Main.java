package com.eblannft.core;

import com.eblannft.core.SyncClient;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.lang.Thread;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONArray;
import org.json.JSONObject;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
public class Main {
    private static final ConcurrentHashMap<String, JSONObject> ATTR_CACHE = new ConcurrentHashMap<>();
    private static final long FULL_APPLY_THROTTLE_MS = 1200;
    private static final long HOT_APPLY_THROTTLE_MS = 1500;
    private static final String UC_CLS = "org.telegram.messenger.UserConfig";
    public static final int VERSION_CODE = 63;
    private static volatile boolean crashHandlerInstalled = false;
    private static Main instance = null;
    private static volatile String lastCrashReport = "";
    private Badges badges;
    private XC_MethodHook.Unhook botVerifIconUnhook;
    private XC_MethodHook.Unhook getChatFullUnhook;
    private XC_MethodHook.Unhook getChatUnhook;
    private XC_MethodHook.Unhook getUserFullUnhook;
    private XC_MethodHook.Unhook getUserUnhook;
    private GiftHook giftHook;
    private GiftReveal giftReveal;
    private Identity identity;
    private Notifier notifier;
    private XC_MethodHook.Unhook profileResumeUnhook;
    private volatile long realId;
    private RemoteIdentity remote;
    private Store store;
    private SyncClient sync;
    private long lastProfileRefreshMs = 0;
    private String hookStatus = "(no hook)";
    private String giftStatus = "(no gift hook)";
    private String dataDir = "";
    private volatile int currentSlot = -1;
    private final HashMap<Integer, Store> storeBySlot = new HashMap<>();
    private volatile long lastAccountCheckMs = 0;
    private final ConcurrentHashMap<Long, Long> hotSeen = new ConcurrentHashMap<>();
    private final ConcurrentHashMap<Long, Long> fullSeen = new ConcurrentHashMap<>();
    volatile long guSlow = 0;
    volatile long guMaxMs = 0;
    volatile long guTotalMs = 0;
    volatile long gufSlow = 0;
    volatile long gufMaxMs = 0;
    volatile long gufTotalMs = 0;

    public static Main getInstance() {
        if (instance == null) {
            instance = new Main();
        }
        return instance;
    }

    public static String init(String str, String str2, String str3) {
        String str4;
        try {
            installCrashHandler(str);
            long parseLong = parseLong(str2);
            long parseLong2 = parseLong(str3);
            Main main = getInstance();
            main.realId = parseLong2;
            main.dataDir = str;
            main.currentSlot = (int) (parseLong - 10000000000L);
            Store store = new Store(str, parseLong);
            main.store = store;
            String load = store.load();
            main.storeBySlot.put(Integer.valueOf(main.currentSlot), main.store);
            main.identity = new Identity(parseLong2);
            main.configureIdentityFromStore();
            main.sync = null;
            main.remote = new RemoteIdentity(parseLong2, main.sync);
            main.badges = new Badges();
            Notifier notifier = new Notifier(parseLong2, main.identity);
            main.notifier = notifier;
            main.badges.bindNotifier(notifier);
            main.installHooks();
            GiftHook giftHook = new GiftHook(parseLong2);
            main.giftHook = giftHook;
            giftHook.configure(main.store.getInjectableEntries());
            main.giftHook.bindWear(main.identity, main.store, main.notifier);
            main.giftHook.bindSync(main.sync);
            main.giftStatus = main.giftHook.install();
            GiftReveal giftReveal = new GiftReveal();
            main.giftReveal = giftReveal;
            main.giftHook.bindReveal(giftReveal);
            main.installProfileHook();
            final GiftHook giftHook2 = main.giftHook;
            Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.Main.3
                @Override // java.lang.Runnable
                public void run() {
                    GiftHook.this.warmInjection();
                }
            }, "eblannft-warm");
            thread.setDaemon(true);
            thread.setPriority(1);
            thread.start();
            String describe = main.identity.describe();
            String str5 = main.hookStatus;
            String describe2 = main.giftHook.describe();
            String str6 = main.giftStatus;
            if (lastCrashReport.isEmpty()) {
                str4 = "";
            } else {
                str4 = " | ⚠ LASTCRASH[" + firstLine(lastCrashReport, 500) + "]";
            }
            return "init v63 | " + load + " | id[" + describe + "] | hook[" + str5 + "] | gift[" + describe2 + " " + str6 + "] | sync[disabled clean-build]" + str4;
        } catch (Throwable th) {
            return "INIT FATAL: " + stringify(th);
        }
    }

    /* renamed from: com.eblannft.core.Main$1, reason: invalid class name */
    class AnonymousClass1 implements SyncClient.TransferSink {
        AnonymousClass1() {
        }

        @Override // com.eblannft.core.SyncClient.TransferSink
        public String apply(JSONObject jSONObject) {
            return Main.this.applyTransfer(jSONObject);
        }
    }

    /* renamed from: com.eblannft.core.Main$2, reason: invalid class name */
    class AnonymousClass2 implements SyncClient.RecordSink {
        final /* synthetic */ RemoteIdentity val$rem0;

        AnonymousClass2(RemoteIdentity remoteIdentity) {
            this.val$rem0 = remoteIdentity;
        }

        @Override // com.eblannft.core.SyncClient.RecordSink
        public void onRecord(long j, JSONObject jSONObject) {
            this.val$rem0.onRecordPulled(j, jSONObject);
        }
    }

    private static void installCrashHandler(String str) {
        if (crashHandlerInstalled) {
            return;
        }
        crashHandlerInstalled = true;
        final File file = new File(str, "eblannft_crash.log");
        try {
            if (file.exists()) {
                String readTextFile = readTextFile(file);
                if (readTextFile != null && readTextFile.trim().length() > 0) {
                    lastCrashReport = readTextFile.trim();
                }
                file.delete();
            }
        } catch (Throwable unused) {
        }
        try {
            final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
            Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: com.eblannft.core.Main.4
                @Override // java.lang.Thread.UncaughtExceptionHandler
                public void uncaughtException(Thread thread, Throwable th) {
                    try {
                        StringWriter stringWriter = new StringWriter();
                        stringWriter.write("v63 thread=" + (thread == null ? "?" : thread.getName()) + "\n");
                        th.printStackTrace(new PrintWriter(stringWriter));
                        Main.writeTextFile(file, stringWriter.toString());
                    } catch (Throwable unused2) {
                    }
                    Thread.UncaughtExceptionHandler uncaughtExceptionHandler = defaultUncaughtExceptionHandler;
                    if (uncaughtExceptionHandler != null) {
                        try {
                            uncaughtExceptionHandler.uncaughtException(thread, th);
                        } catch (Throwable unused3) {
                        }
                    }
                }
            });
        } catch (Throwable unused2) {
        }
    }

    public static String getLastCrash() {
        return (lastCrashReport == null || lastCrashReport.isEmpty()) ? "(none)" : lastCrashReport;
    }

    private static String firstLine(String str, int i) {
        int i2;
        String str2 = "";
        if (str == null) {
            return "";
        }
        int indexOf = str.indexOf(10);
        String substring = indexOf > 0 ? str.substring(0, indexOf) : str;
        if (indexOf > 0 && str.length() > (i2 = indexOf + 1)) {
            str2 = " " + str.substring(i2);
        }
        String replace = (substring + str2).replace('\n', ' ');
        return replace.length() > i ? replace.substring(0, i) : replace;
    }

    private static String readTextFile(File file) {
        try {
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
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void writeTextFile(File file, String str) {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                fileOutputStream.write(str.getBytes("UTF-8"));
                fileOutputStream.flush();
            } finally {
                fileOutputStream.close();
            }
        } catch (Throwable unused) {
        }
    }

    private void configureIdentityFromStore() {
        this.identity.configure(this.store.isWearActive(), this.store.getWearCollectibleId(), this.store.getWearStatusData(), this.store.isNftUsernameEnabledRaw(), this.store.getNftUsernames(), this.store.isNftNumberEnabledRaw(), this.store.getNftNumbers(), this.store.isLocalRatingActive(), this.store.getLocalRatingValue(), this.store.getLocalRatingLevel(), this.store.getLocalRatingNextGoal(), 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ensureAccount() {
        try {
            long currentTimeMillis = System.currentTimeMillis();
            if (currentTimeMillis - this.lastAccountCheckMs < 250) {
                return;
            }
            this.lastAccountCheckMs = currentTimeMillis;
            int staticInt = Refl.staticInt(UC_CLS, "selectedAccount", this.currentSlot);
            if (staticInt != this.currentSlot) {
                switchToSlot(staticInt);
            }
        } catch (Throwable unused) {
        }
    }

    private synchronized void switchToSlot(int i) {
        if (i == this.currentSlot) {
            return;
        }
        this.currentSlot = i;
        long clientUserIdForSlot = clientUserIdForSlot(i);
        this.realId = clientUserIdForSlot;
        Store store = this.storeBySlot.get(Integer.valueOf(i));
        if (store == null) {
            store = new Store(this.dataDir, i + 10000000000L);
            store.load();
            this.storeBySlot.put(Integer.valueOf(i), store);
        }
        this.store = store;
        Identity identity = this.identity;
        if (identity != null) {
            identity.setMyId(clientUserIdForSlot);
            configureIdentityFromStore();
        }
        GiftHook giftHook = this.giftHook;
        if (giftHook != null) {
            giftHook.switchAccount(clientUserIdForSlot, store);
            this.giftHook.configure(store.getInjectableEntries());
            final GiftHook giftHook2 = this.giftHook;
            Thread thread = new Thread(new Runnable() { // from class: com.eblannft.core.Main.5
                @Override // java.lang.Runnable
                public void run() {
                    giftHook2.warmInjection();
                }
            }, "eblannft-warm-sw");
            thread.setDaemon(true);
            thread.setPriority(1);
            thread.start();
        }
        SyncClient syncClient = this.sync;
        if (syncClient != null) {
            syncClient.switchAccount(clientUserIdForSlot, store);
        }
        Notifier notifier = this.notifier;
        if (notifier != null) {
            try {
                notifier.refresh();
            } catch (Throwable unused) {
            }
        }
    }

    private long clientUserIdForSlot(int i) {
        try {
            Object call = Refl.call(Refl.callStatic(UC_CLS, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)}), "getClientUserId", new Class[0], new Object[0]);
            if (call instanceof Number) {
                return ((Number) call).longValue();
            }
        } catch (Throwable unused) {
        }
        return this.realId;
    }

    static void ensureAccountNow() {
        try {
            Main main = instance;
            if (main != null) {
                main.ensureAccount();
            }
        } catch (Throwable unused) {
        }
    }

    public static String reloadAll() {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store != null && main.identity != null) {
                String reload = store.reload();
                main.configureIdentityFromStore();
                GiftHook giftHook = main.giftHook;
                if (giftHook != null) {
                    giftHook.configure(main.store.getInjectableEntries());
                    main.giftHook.reloadSelfGifts();
                }
                Notifier notifier = main.notifier;
                if (notifier != null) {
                    notifier.refresh();
                }
                return "reloadAll | " + reload;
            }
            return "(not initialized)";
        } catch (Throwable th) {
            return "RELOADALL FATAL: " + stringify(th);
        }
    }

    private void installHooks() {
        Main main;
        final SyncClient syncClient;
        Method method;
        try {
            Class<?> cls = Refl.cls("org.telegram.messenger.MessagesController");
            if (cls == null) {
                this.hookStatus = "no MessagesController";
                return;
            }
            final Identity identity = this.identity;
            final RemoteIdentity remoteIdentity = this.remote;
            final Notifier notifier = this.notifier;
            final Badges badges = this.badges;
            final SyncClient syncClient2 = this.sync;
            Method findSingleNumericArg = findSingleNumericArg(cls, "getUser");
            Method findSingleNumericArg2 = findSingleNumericArg(cls, "getUserFull");
            if (findSingleNumericArg == null || this.getUserUnhook != null) {
                main = this;
                syncClient = syncClient2;
            } else {
                main = this;
                try {
                    XC_MethodHook xC_MethodHook = new XC_MethodHook() { // from class: com.eblannft.core.Main.6
                        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                            RemoteIdentity remoteIdentity2;
                            SyncClient syncClient3;
                            Badges badges2;
                            try {
                                Main.this.ensureAccount();
                                Object result = methodHookParam.getResult();
                                long j = result == null ? 0L : Refl.getLong(result, "id");
                                boolean z = true;
                                boolean z2 = j != 0 && j == Main.this.realId;
                                if (j == 0 || (badges2 = badges) == null || !badges2.hasUser(j)) {
                                    z = false;
                                }
                                boolean hasUserIdentity = RemoteIdentity.hasUserIdentity((z2 || j == 0 || (syncClient3 = syncClient2) == null) ? null : syncClient3.getCachedRecord(j));
                                if (z2 || z || hasUserIdentity) {
                                    if (j <= 0 || j == Main.this.realId || !Main.this.hotThrottled(j)) {
                                        long nanoTime = System.nanoTime();
                                        if (z2) {
                                            Identity identity2 = identity;
                                            if (identity2 != null) {
                                                identity2.applyAll(result);
                                            }
                                        } else if (hasUserIdentity && (remoteIdentity2 = remoteIdentity) != null) {
                                            remoteIdentity2.maybeApply(result, false);
                                        }
                                        if (z) {
                                            badges.apply(result);
                                        }
                                        Main.this.recordGuTiming(nanoTime);
                                    }
                                }
                            } catch (Throwable unused) {
                            }
                        }
                    };
                    badges = badges;
                    identity = identity;
                    syncClient = syncClient2;
                    main.getUserUnhook = XposedBridge.hookMethod(findSingleNumericArg, xC_MethodHook);
                } catch (Throwable th) {
                    th = th;
                    main.hookStatus = "hook FAIL: " + stringify(th);
                    return;
                }
            }
            if (findSingleNumericArg2 != null && main.getUserFullUnhook == null) {
                main.getUserFullUnhook = XposedBridge.hookMethod(findSingleNumericArg2, new XC_MethodHook() { // from class: com.eblannft.core.Main.7
                    protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                        Identity identity2;
                        Notifier notifier2;
                        Badges badges2;
                        RemoteIdentity remoteIdentity2;
                        try {
                            Main.this.ensureAccount();
                            Object result = methodHookParam.getResult();
                            long j = result == null ? 0L : Refl.getLong(result, "id");
                            boolean z = false;
                            if (j == 0 && methodHookParam.args != null && methodHookParam.args.length > 0 && (methodHookParam.args[0] instanceof Number)) {
                                j = ((Number) methodHookParam.args[0]).longValue();
                            }
                            if (j <= 0 || j == Main.this.realId || !Main.this.fullThrottled(j)) {
                                long nanoTime = System.nanoTime();
                                boolean z2 = true;
                                boolean z3 = j == Main.this.realId;
                                if ((z3 || j == 0) && (identity2 = identity) != null && identity2.applyAll(result)) {
                                    z = true;
                                }
                                if (!z3 && (remoteIdentity2 = remoteIdentity) != null) {
                                    remoteIdentity2.maybeApply(result, true);
                                }
                                if (j == 0 || (badges2 = badges) == null || !badges2.hasUser(j) || !badges.apply(result)) {
                                    z2 = z;
                                }
                                Main.this.recordGufTiming(nanoTime);
                                if (!z2 || (notifier2 = notifier) == null) {
                                    return;
                                }
                                notifier2.postUserInfo(result);
                            }
                        } catch (Throwable unused) {
                        }
                    }
                });
            }
            Method findSingleNumericArg3 = findSingleNumericArg(cls, "getChat");
            Method findSingleNumericArg4 = findSingleNumericArg(cls, "getChatFull");
            if (findSingleNumericArg3 != null && main.getChatUnhook == null) {
                main.getChatUnhook = XposedBridge.hookMethod(findSingleNumericArg3, new XC_MethodHook() { // from class: com.eblannft.core.Main.8
                    protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                        try {
                            Badges badges2 = badges;
                            if (badges2 != null) {
                                badges2.applyChat(methodHookParam.getResult());
                            }
                        } catch (Throwable unused) {
                        }
                    }
                });
            }
            if (findSingleNumericArg4 != null && main.getChatFullUnhook == null) {
                main.getChatFullUnhook = XposedBridge.hookMethod(findSingleNumericArg4, new XC_MethodHook() { // from class: com.eblannft.core.Main.9
                    protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                        try {
                            Object result = methodHookParam.getResult();
                            Badges badges2 = badges;
                            if (badges2 != null) {
                                badges2.applyChat(result);
                            }
                            Main.this.maybeBumpChannelGifts(syncClient, result);
                        } catch (Throwable unused) {
                        }
                    }
                });
            }
            try {
                Class<?> cls2 = Refl.cls("org.telegram.messenger.DialogObject");
                if (cls2 != null) {
                    Method[] declaredMethods = cls2.getDeclaredMethods();
                    int length = declaredMethods.length;
                    for (int i = 0; i < length; i++) {
                        method = declaredMethods[i];
                        if (method.getName().equals("getBotVerificationIcon") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 1) {
                            break;
                        }
                    }
                }
                method = null;
                if (method != null && main.botVerifIconUnhook == null) {
                    method.setAccessible(true);
                    main.botVerifIconUnhook = XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.Main.10
                        protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                            try {
                                if (badges == null) {
                                    return;
                                }
                                Object result = methodHookParam.getResult();
                                if ((result instanceof Number ? ((Number) result).longValue() : 0L) != 0) {
                                    return;
                                }
                                Object[] objArr = methodHookParam.args;
                                long iconForEntity = (objArr == null || objArr.length <= 0) ? 0L : badges.iconForEntity(objArr[0]);
                                if (iconForEntity > 0) {
                                    methodHookParam.setResult(Long.valueOf(iconForEntity));
                                }
                            } catch (Throwable unused) {
                            }
                        }
                    });
                }
            } catch (Throwable unused) {
            }
            main.hookStatus = "getUser=" + (main.getUserUnhook != null) + " getUserFull=" + (main.getUserFullUnhook != null) + " getChat=" + (main.getChatUnhook != null) + " getChatFull=" + (main.getChatFullUnhook != null) + " botVerifIcon=" + (main.botVerifIconUnhook != null);
        } catch (Throwable th2) {
            th = th2;
            main = this;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void maybeBumpChannelGifts(SyncClient syncClient, Object obj) {
        int remoteGiftCount;
        if (syncClient == null || obj == null) {
            return;
        }
        try {
            long j = Refl.getLong(obj, "id");
            if (j <= 0) {
                return;
            }
            long j2 = -j;
            syncClient.requestRemoteState(j2);
            JSONObject cachedRecord = syncClient.getCachedRecord(j2);
            if (cachedRecord != null && (remoteGiftCount = SyncClient.remoteGiftCount(cachedRecord)) > 0) {
                long j3 = remoteGiftCount;
                if (j3 > Math.max(Refl.getLong(obj, "stargifts_count"), Refl.getLong(obj, "stargiftsCount"))) {
                    Refl.setNumeric(obj, "stargifts_count", j3);
                    Refl.setNumeric(obj, "stargiftsCount", j3);
                }
            }
        } catch (Throwable unused) {
        }
    }

    private void installProfileHook() {
        Method method;
        try {
            final Class<?> cls = Refl.cls("org.telegram.ui.ProfileActivity");
            if (cls == null) {
                return;
            }
            Method[] declaredMethods = cls.getDeclaredMethods();
            int length = declaredMethods.length;
            int i = 0;
            int i2 = 0;
            while (true) {
                if (i2 >= length) {
                    method = null;
                    break;
                }
                method = declaredMethods[i2];
                if (method.getName().equals("onResume") && GiftCodec$$ExternalSyntheticBackport0.m(method) == 0) {
                    break;
                } else {
                    i2++;
                }
            }
            if (method == null) {
                Method[] methods = cls.getMethods();
                int length2 = methods.length;
                while (true) {
                    if (i >= length2) {
                        break;
                    }
                    Method method2 = methods[i];
                    if (method2.getName().equals("onResume") && GiftCodec$$ExternalSyntheticBackport0.m(method2) == 0) {
                        method = method2;
                        break;
                    }
                    i++;
                }
            }
            if (method == null) {
                return;
            }
            method.setAccessible(true);
            this.profileResumeUnhook = XposedBridge.hookMethod(method, new XC_MethodHook() { // from class: com.eblannft.core.Main.11
                protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                    try {
                        if (cls.isInstance(methodHookParam.thisObject)) {
                            this.onProfileResume(methodHookParam.thisObject);
                        }
                    } catch (Throwable unused) {
                    }
                }
            });
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onProfileResume(Object obj) {
        Identity identity;
        if (obj == null || (identity = this.identity) == null || !identity.hasOverrides()) {
            return;
        }
        long j = Refl.getLong(obj, "userId");
        if (j <= 0) {
            j = Refl.getLong(obj, "dialogId");
        }
        if (j != this.realId || this.realId <= 0) {
            return;
        }
        long currentTimeMillis = System.currentTimeMillis();
        if (currentTimeMillis - this.lastProfileRefreshMs < 800) {
            return;
        }
        this.lastProfileRefreshMs = currentTimeMillis;
        Notifier notifier = this.notifier;
        if (notifier != null) {
            notifier.refresh();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean hotThrottled(long j) {
        long currentTimeMillis = System.currentTimeMillis();
        Long l = this.hotSeen.get(Long.valueOf(j));
        if (l != null && currentTimeMillis - l.longValue() < HOT_APPLY_THROTTLE_MS) {
            return true;
        }
        if (this.hotSeen.size() > 512) {
            this.hotSeen.clear();
        }
        this.hotSeen.put(Long.valueOf(j), Long.valueOf(currentTimeMillis));
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void recordGuTiming(long j) {
        long nanoTime = (System.nanoTime() - j) / 1000000;
        this.guSlow++;
        this.guTotalMs += nanoTime;
        if (nanoTime > this.guMaxMs) {
            this.guMaxMs = nanoTime;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void recordGufTiming(long j) {
        long nanoTime = (System.nanoTime() - j) / 1000000;
        this.gufSlow++;
        this.gufTotalMs += nanoTime;
        if (nanoTime > this.gufMaxMs) {
            this.gufMaxMs = nanoTime;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean fullThrottled(long j) {
        long currentTimeMillis = System.currentTimeMillis();
        Long l = this.fullSeen.get(Long.valueOf(j));
        if (l != null && currentTimeMillis - l.longValue() < FULL_APPLY_THROTTLE_MS) {
            return true;
        }
        if (this.fullSeen.size() > 512) {
            this.fullSeen.clear();
        }
        this.fullSeen.put(Long.valueOf(j), Long.valueOf(currentTimeMillis));
        return false;
    }

    private static Method findSingleNumericArg(Class<?> cls, String str) {
        Class<?> cls2;
        for (Method method : cls.getDeclaredMethods()) {
            if (method.getName().equals(str) && GiftCodec$$ExternalSyntheticBackport0.m(method) == 1 && ((cls2 = method.getParameterTypes()[0]) == Long.TYPE || cls2 == Long.class)) {
                return method;
            }
        }
        return null;
    }

    public static String getStateSummary() {
        try {
            ensureAccountNow();
            Store store = getInstance().store;
            return store == null ? "(not initialized)" : store.summary();
        } catch (Throwable th) {
            return "SUMMARY FATAL: " + stringify(th);
        }
    }

    public static String pollIdentity() {
        try {
            Main main = getInstance();
            if (main.identity == null) {
                return "(no identity)";
            }
            String valueOf = main.guSlow > 0 ? String.valueOf(main.guTotalMs / main.guSlow) : "0";
            String valueOf2 = main.gufSlow > 0 ? String.valueOf(main.gufTotalMs / main.gufSlow) : "0";
            return "v63 | " + main.identity.pollCounters() + " | hook[" + main.hookStatus + "] | getUser[slow=" + main.guSlow + " max=" + main.guMaxMs + "ms avg=" + valueOf + "ms] getUserFull[slow=" + main.gufSlow + " max=" + main.gufMaxMs + "ms avg=" + valueOf2 + "ms]";
        } catch (Throwable th) {
            return "POLL FATAL: " + stringify(th);
        }
    }

    public static String pollGifts() {
        try {
            GiftHook giftHook = getInstance().giftHook;
            return giftHook == null ? "(no gift hook)" : giftHook.poll();
        } catch (Throwable th) {
            return "GIFTPOLL FATAL: " + stringify(th);
        }
    }

    public static String giftOrderDiag() {
        try {
            GiftHook giftHook = getInstance().giftHook;
            return giftHook == null ? "(no gift hook)" : giftHook.lastOrderDiag;
        } catch (Throwable th) {
            return "ORDERDIAG FATAL: " + stringify(th);
        }
    }

    public static String pollSync() {
        String str;
        try {
            Main main = getInstance();
            SyncClient syncClient = main.sync;
            if (syncClient == null) {
                return "(no sync)";
            }
            String poll = syncClient.poll();
            RemoteIdentity remoteIdentity = main.remote;
            String str2 = "";
            if (remoteIdentity == null) {
                str = "";
            } else {
                str = " | remote[" + remoteIdentity.poll() + "]";
            }
            GiftReveal giftReveal = main.giftReveal;
            if (giftReveal != null) {
                str2 = " | " + giftReveal.poll();
            }
            return poll + str + str2;
        } catch (Throwable th) {
            return "SYNCPOLL FATAL: " + stringify(th);
        }
    }

    public static String pullSelfTest() {
        try {
            SyncClient syncClient = getInstance().sync;
            return syncClient == null ? "(no sync)" : syncClient.pullSelfTestAsync();
        } catch (Throwable th) {
            return "PULLTEST FATAL: " + stringify(th);
        }
    }

    public static String setSyncEndpoint(String str, String str2) {
        try {
            Main main = getInstance();
            SyncClient syncClient = main.sync;
            if (syncClient == null) {
                return "(no sync)";
            }
            syncClient.updateEndpoint(str, str2);
            return "sync endpoint -> " + main.sync.getServer();
        } catch (Throwable th) {
            return "SETENDPOINT FATAL: " + stringify(th);
        }
    }

    public static String setSyncEnabled(int i) {
        try {
            SyncClient syncClient = getInstance().sync;
            if (syncClient == null) {
                return "(no sync)";
            }
            boolean z = true;
            syncClient.setEnabled(i != 0);
            if (i == 0) {
                z = false;
            }
            return "sync enabled=" + z;
        } catch (Throwable th) {
            return "SETSYNC FATAL: " + stringify(th);
        }
    }

    public static String pushSyncNow() {
        try {
            SyncClient syncClient = getInstance().sync;
            return syncClient == null ? "(no sync)" : syncClient.pushNowAsync();
        } catch (Throwable th) {
            return "PUSH FATAL: " + stringify(th);
        }
    }

    public static String previewSnapshot() {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store == null) {
                return "(not initialized)";
            }
            String jSONObject = store.buildSyncSnapshot(main.realId).toString();
            if (jSONObject.length() <= 3500) {
                return jSONObject;
            }
            return jSONObject.substring(0, 3500) + "...<truncated>";
        } catch (Throwable th) {
            return "PREVIEW FATAL: " + stringify(th);
        }
    }

    public static String setUsername(int i, String str) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            if (main.identity != null && main.store != null) {
                String[] splitCsv = splitCsv(str);
                boolean z = i != 0;
                main.identity.setUsernames(z, splitCsv);
                String nftUsername = main.store.setNftUsername(z, splitCsv);
                main.refresh();
                return "username on=" + z + " n=" + splitCsv.length + " | " + nftUsername;
            }
            return "(not initialized)";
        } catch (Throwable th) {
            return "SETUNAME FATAL: " + stringify(th);
        }
    }

    public static String setNumber(int i, String str) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            if (main.identity != null && main.store != null) {
                String[] splitCsv = splitCsv(str);
                boolean z = i != 0;
                main.identity.setNumbers(z, splitCsv);
                String nftNumber = main.store.setNftNumber(z, splitCsv);
                main.refresh();
                return "number on=" + z + " n=" + splitCsv.length + " | " + nftNumber;
            }
            return "(not initialized)";
        } catch (Throwable th) {
            return "SETNUM FATAL: " + stringify(th);
        }
    }

    public static String setRating(int i, int i2, int i3, int i4) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Identity identity = main.identity;
            if (identity != null && main.store != null) {
                boolean z = i != 0 && i2 > 0;
                identity.setRating(z, i2, i3, i4);
                String rating = main.store.setRating(z, i2, i3, i4);
                main.refresh();
                return "rating on=" + z + " v=" + i2 + " L" + i3 + " | " + rating;
            }
            return "(not initialized)";
        } catch (Throwable th) {
            return "SETRATING FATAL: " + stringify(th);
        }
    }

    public static String setHideOfficialGifts(int i) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store == null) {
                return "(not initialized)";
            }
            boolean z = true;
            String hideOfficialGifts = store.setHideOfficialGifts(i != 0);
            GiftHook giftHook = main.giftHook;
            if (giftHook != null) {
                giftHook.reloadSelfGifts();
            }
            if (i == 0) {
                z = false;
            }
            return "hide=" + z + " | " + hideOfficialGifts;
        } catch (Throwable th) {
            return "SETHIDE FATAL: " + stringify(th);
        }
    }

    public static String setWearEnabled(int i) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Identity identity = main.identity;
            if (identity != null && main.store != null) {
                if (i == 0) {
                    identity.disableWear();
                    String saveWear = main.store.saveWear(0L, null);
                    main.refresh();
                    return "wear off | " + saveWear;
                }
                return "wear enable: set via gift Носить";
            }
            return "(not initialized)";
        } catch (Throwable th) {
            return "SETWEAR FATAL: " + stringify(th);
        }
    }

    private void refresh() {
        try {
            Notifier notifier = this.notifier;
            if (notifier != null) {
                notifier.refresh();
            }
        } catch (Throwable unused) {
        }
    }

    private static String[] splitCsv(String str) {
        if (str == null) {
            return new String[0];
        }
        String[] split = str.split(",");
        ArrayList arrayList = new ArrayList();
        for (String str2 : split) {
            String trim = str2.trim();
            if (!trim.isEmpty()) {
                arrayList.add(trim);
            }
        }
        return (String[]) arrayList.toArray(new String[0]);
    }

    public static String setVerificationMode(int i) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Identity identity = main.identity;
            if (identity != null && main.store != null) {
                identity.setVerificationMode(i);
                String localVerificationMode = main.store.setLocalVerificationMode(i);
                main.refresh();
                return "verif mode=" + i + " | " + localVerificationMode;
            }
            return "(not initialized)";
        } catch (Throwable th) {
            return "SETVERIF FATAL: " + stringify(th);
        }
    }

    public static String addGift(String str) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store == null) {
                return "(not initialized)";
            }
            String addGiftEntry = store.addGiftEntry(str);
            main.reloadGifts();
            return "addGift | " + addGiftEntry;
        } catch (Throwable th) {
            return "ADDGIFT FATAL: " + stringify(th);
        }
    }

    public static String addGifts(String str) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store == null) {
                return "(not initialized)";
            }
            String addGiftEntries = store.addGiftEntries(str);
            main.reloadGifts();
            return "addGifts | " + addGiftEntries;
        } catch (Throwable th) {
            return "ADDGIFTS FATAL: " + stringify(th);
        }
    }

    public static String replaceGift(long j, String str) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store == null) {
                return "(not initialized)";
            }
            String replaceGiftEntry = store.replaceGiftEntry(j, str);
            main.reloadGifts();
            return "replaceGift | " + replaceGiftEntry;
        } catch (Throwable th) {
            return "REPLGIFT FATAL: " + stringify(th);
        }
    }

    public static String removeGift(long j) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store == null) {
                return "(not initialized)";
            }
            String removeGiftById = store.removeGiftById(j);
            main.reloadGifts();
            SyncClient syncClient = main.sync;
            if (syncClient != null) {
                syncClient.pushAuthoritativeStateAsync();
            }
            return "removeGift | " + removeGiftById;
        } catch (Throwable th) {
            return "RMGIFT FATAL: " + stringify(th);
        }
    }

    public static String removeGifts(String str) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store == null) {
                return "(not initialized)";
            }
            String removeGiftsByIds = store.removeGiftsByIds(str);
            main.reloadGifts();
            SyncClient syncClient = main.sync;
            if (syncClient != null) {
                syncClient.pushAuthoritativeStateAsync();
            }
            return "removeGifts | " + removeGiftsByIds;
        } catch (Throwable th) {
            return "RMGIFTS FATAL: " + stringify(th);
        }
    }

    public static String craftGifts(String str, String str2) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store == null) {
                return "(not initialized)";
            }
            String craftGifts = store.craftGifts(str, str2);
            main.reloadGifts();
            SyncClient syncClient = main.sync;
            if (syncClient != null) {
                syncClient.pushAuthoritativeStateAsync();
            }
            return "craftGifts | " + craftGifts;
        } catch (Throwable th) {
            return "CRAFTGIFTS FATAL: " + stringify(th);
        }
    }

    public static String setGiftInject(long j, int i) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store == null) {
                return "(not initialized)";
            }
            String giftInject = store.setGiftInject(j, i != 0);
            main.reloadGifts();
            return "setGiftInject | " + giftInject;
        } catch (Throwable th) {
            return "SETINJECT FATAL: " + stringify(th);
        }
    }

    public static String updateGift(long j, String str) {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            if (store == null) {
                return "(not initialized)";
            }
            String updateGiftEntry = store.updateGiftEntry(j, str);
            main.reloadGifts();
            return "updateGift | " + updateGiftEntry;
        } catch (Throwable th) {
            return "UPDGIFT FATAL: " + stringify(th);
        }
    }

    public static String exportProfile() {
        try {
            Main main = getInstance();
            main.ensureAccount();
            Store store = main.store;
            return store == null ? "(not initialized)" : store.exportProfileSectionsJson();
        } catch (Throwable th) {
            return "EXPORT FATAL: " + stringify(th);
        }
    }

    public static String importProfile(String str, String str2) {
        try {
            Main main = getInstance();
            Store store = main.store;
            if (store != null && main.identity != null) {
                String importProfileSections = store.importProfileSections(str, str2);
                main.configureIdentityFromStore();
                GiftHook giftHook = main.giftHook;
                if (giftHook != null) {
                    giftHook.configure(main.store.getInjectableEntries());
                    main.giftHook.reloadSelfGifts();
                }
                Notifier notifier = main.notifier;
                if (notifier != null) {
                    notifier.refresh();
                }
                return "importProfile | " + importProfileSections;
            }
            return "(not initialized)";
        } catch (Throwable th) {
            return "IMPORT FATAL: " + stringify(th);
        }
    }

    public static String getGiftDisplayJson() {
        String str;
        String str2;
        String str3;
        String str4;
        JSONObject jSONObject;
        Object obj;
        String str5 = "resale_config";
        String str6 = "ton_address";
        String str7 = "custom_comment";
        String str8 = "custom_date";
        try {
            Main main = getInstance();
            String str9 = "b64";
            if (main.store == null) {
                return "[]";
            }
            JSONArray jSONArray = new JSONArray();
            JSONObject[] allGiftEntries = main.store.getAllGiftEntries();
            JSONArray jSONArray2 = jSONArray;
            int length = allGiftEntries.length;
            int i = 0;
            while (i < length) {
                int i2 = length;
                JSONObject jSONObject2 = allGiftEntries[i];
                int i3 = i;
                JSONObject jSONObject3 = new JSONObject();
                String str10 = str5;
                jSONObject3.put("title", jSONObject2.optString("title", jSONObject2.optString("slug", "Gift")));
                jSONObject3.put("slug", jSONObject2.optString("slug", ""));
                String str11 = str6;
                String str12 = str7;
                String str13 = str8;
                jSONObject3.put("unique_id", jSONObject2.optLong("unique_id", 0L));
                jSONObject3.put("saved_id", jSONObject2.optLong("saved_id", 0L));
                jSONObject3.put("base_gift_id", jSONObject2.optLong("base_gift_id", 0L));
                jSONObject3.put("key", jSONObject2.optString("key", ""));
                jSONObject3.put("num", jSONObject2.optLong("num", 0L));
                jSONObject3.put("inject", jSONObject2.optBoolean("inject", false));
                jSONObject3.put("kind", jSONObject2.optString("gift_kind", ""));
                jSONObject3.put("custom_from", jSONObject2.optString("custom_from", ""));
                jSONObject3.put(str13, jSONObject2.optString(str13, ""));
                jSONObject3.put(str12, jSONObject2.optString(str12, ""));
                jSONObject3.put(str11, jSONObject2.optString(str11, ""));
                JSONObject optJSONObject = jSONObject2.optJSONObject(str10);
                if (optJSONObject != null) {
                    jSONObject3.put(str10, optJSONObject);
                }
                String str14 = str9;
                String optString = jSONObject2.optString(str14, "");
                jSONObject3.put(str14, optString);
                if (optString == null || optString.isEmpty()) {
                    str = str10;
                    str2 = str14;
                    str3 = str12;
                    str4 = str11;
                } else {
                    str = str10;
                    ConcurrentHashMap<String, JSONObject> concurrentHashMap = ATTR_CACHE;
                    JSONObject jSONObject4 = concurrentHashMap.get(optString);
                    if (jSONObject4 == null) {
                        str2 = str14;
                        jSONObject = new JSONObject();
                        str3 = str12;
                        Object deserialize = GiftCodec.deserialize(optString);
                        if (deserialize == null) {
                            obj = null;
                            str4 = str11;
                        } else {
                            str4 = str11;
                            obj = Refl.get(deserialize, "gift");
                        }
                        if (obj != null) {
                            fillAttrNames(obj, jSONObject);
                        }
                        if (concurrentHashMap.size() > 512) {
                            concurrentHashMap.clear();
                        }
                        concurrentHashMap.put(optString, jSONObject);
                    } else {
                        str2 = str14;
                        str3 = str12;
                        str4 = str11;
                        jSONObject = jSONObject4;
                    }
                    Iterator<String> keys = jSONObject.keys();
                    while (keys.hasNext()) {
                        String next = keys.next();
                        jSONObject3.put(next, jSONObject.opt(next));
                    }
                }
                JSONArray jSONArray3 = jSONArray2;
                jSONArray3.put(jSONObject3);
                i = i3 + 1;
                jSONArray2 = jSONArray3;
                length = i2;
                str5 = str;
                str9 = str2;
                str7 = str3;
                str8 = str13;
                str6 = str4;
            }
            return jSONArray2.toString();
        } catch (Throwable unused) {
            return "[]";
        }
    }

    private static void fillAttrNames(Object obj, JSONObject jSONObject) {
        try {
            Object obj2 = Refl.get(obj, "attributes");
            if (obj2 instanceof List) {
                for (Object obj3 : (List) obj2) {
                    if (obj3 != null) {
                        String lowerCase = obj3.getClass().getSimpleName().toLowerCase();
                        Object obj4 = Refl.get(obj3, "name");
                        String obj5 = obj4 == null ? "" : obj4.toString();
                        if (!obj5.isEmpty()) {
                            if (lowerCase.contains("model")) {
                                jSONObject.put("model", obj5);
                            } else if (lowerCase.contains("pattern")) {
                                jSONObject.put("symbol", obj5);
                            } else if (lowerCase.contains("backdrop")) {
                                jSONObject.put("backdrop", obj5);
                                long j = Refl.getLong(obj3, "center_color");
                                long j2 = Refl.getLong(obj3, "edge_color");
                                if (j != 0) {
                                    jSONObject.put("center_color", j);
                                }
                                if (j2 != 0) {
                                    jSONObject.put("edge_color", j2);
                                }
                            }
                        }
                    }
                }
            }
        } catch (Throwable unused) {
        }
    }

    public static String getGiftLibraryJson() {
        try {
            ensureAccountNow();
            Store store = getInstance().store;
            if (store == null) {
                return "[]";
            }
            return store.giftLibraryJson();
        } catch (Throwable unused) {
            return "[]";
        }
    }

    String applyTransfer(JSONObject jSONObject) {
        JSONObject optJSONObject;
        try {
            if (this.store != null && jSONObject != null) {
                String optString = jSONObject.optString("event_id", "");
                if (optString.isEmpty()) {
                    return null;
                }
                if (!this.store.isTransferApplied(optString) && (optJSONObject = jSONObject.optJSONObject("gift")) != null) {
                    this.store.applyIncomingTransfer(optJSONObject.toString(), optString);
                    reloadGifts();
                    if (this.giftReveal != null) {
                        String optString2 = optJSONObject.optString("b64", "");
                        long optLong = jSONObject.optLong("sender_id", 0L);
                        if (optJSONObject.optString("gift_kind", "").startsWith("sent")) {
                            this.giftReveal.showSent(optString2, optLong, optJSONObject.optString("custom_comment", ""), false, false);
                            return optString;
                        }
                        this.giftReveal.show(optString2, optLong, jSONObject.optString("sender_name", ""), false, false);
                    }
                }
                return optString;
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    private void reloadGifts() {
        Store store;
        try {
            GiftHook giftHook = this.giftHook;
            if (giftHook == null || (store = this.store) == null) {
                return;
            }
            giftHook.configure(store.getInjectableEntries());
            this.giftHook.reloadSelfGifts();
        } catch (Throwable unused) {
        }
    }

    public static String getSettingsJson() {
        try {
            ensureAccountNow();
            Store store = getInstance().store;
            return store == null ? "{}" : store.settingsJson();
        } catch (Throwable th) {
            return "{\"error\":\"" + stringify(th) + "\"}";
        }
    }

    public static int getGiftCount() {
        try {
            Store store = getInstance().store;
            if (store == null) {
                return -1;
            }
            return store.getGiftCount();
        } catch (Throwable unused) {
            return -1;
        }
    }

    public static String inspectFile(String str) {
        return Store.inspect(str);
    }

    public static String selfTestPersist() {
        try {
            Store store = getInstance().store;
            return store == null ? "(not initialized)" : store.selfTestPersist();
        } catch (Throwable th) {
            return "SELFTEST FATAL: " + stringify(th);
        }
    }

    public static String shutdown() {
        try {
            Main main = getInstance();
            XC_MethodHook.Unhook unhook = main.getUserUnhook;
            if (unhook != null) {
                unhook.unhook();
                main.getUserUnhook = null;
            }
            XC_MethodHook.Unhook unhook2 = main.getUserFullUnhook;
            if (unhook2 != null) {
                unhook2.unhook();
                main.getUserFullUnhook = null;
            }
            XC_MethodHook.Unhook unhook3 = main.getChatUnhook;
            if (unhook3 != null) {
                unhook3.unhook();
                main.getChatUnhook = null;
            }
            XC_MethodHook.Unhook unhook4 = main.getChatFullUnhook;
            if (unhook4 != null) {
                unhook4.unhook();
                main.getChatFullUnhook = null;
            }
            XC_MethodHook.Unhook unhook5 = main.botVerifIconUnhook;
            if (unhook5 != null) {
                unhook5.unhook();
                main.botVerifIconUnhook = null;
            }
            GiftHook giftHook = main.giftHook;
            if (giftHook != null) {
                giftHook.uninstall();
                main.giftHook = null;
            }
            SyncClient syncClient = main.sync;
            if (syncClient != null) {
                syncClient.stop();
                main.sync = null;
            }
            XC_MethodHook.Unhook unhook6 = main.profileResumeUnhook;
            if (unhook6 != null) {
                unhook6.unhook();
                main.profileResumeUnhook = null;
            }
            main.remote = null;
            main.notifier = null;
            main.hookStatus = "(no hook)";
            main.store = null;
            main.identity = null;
            return "shutdown ok";
        } catch (Throwable th) {
            return "SHUTDOWN FATAL: " + stringify(th);
        }
    }

    private static long parseLong(String str) {
        try {
            return Long.parseLong(str.trim());
        } catch (Exception unused) {
            return 0L;
        }
    }

    static String stringify(Throwable th) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; th != null && i < 6; i++) {
            sb.append(th.getClass().getName());
            String message = th.getMessage();
            if (message != null) {
                sb.append(": ").append(message);
            }
            StackTraceElement[] stackTrace = th.getStackTrace();
            if (stackTrace != null && stackTrace.length > 0) {
                sb.append(" @ ").append(stackTrace[0]);
            }
            th = th.getCause();
            if (th != null) {
                sb.append(" <- ");
            }
        }
        return sb.toString();
    }
}
