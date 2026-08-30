package com.eblannft.core;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class Notifier {
    private static final String AU = "org.telegram.messenger.AndroidUtilities";
    private static final String MC = "org.telegram.messenger.MessagesController";
    private static final String NC = "org.telegram.messenger.NotificationCenter";
    private static final String UC = "org.telegram.messenger.UserConfig";
    private static final String USER = "org.telegram.tgnet.TLRPC$User";
    private final Identity identity;
    private final long myId;
    long refreshes = 0;
    long posts = 0;
    private volatile long lastPostMs = 0;
    String lastError = "";

    Notifier(long j, Identity identity) {
        this.myId = j;
        this.identity = identity;
    }

    void postUserInfo(final Object obj) {
        if (obj == null) {
            return;
        }
        long currentTimeMillis = System.currentTimeMillis();
        if (currentTimeMillis - this.lastPostMs < 250) {
            return;
        }
        this.lastPostMs = currentTimeMillis;
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.Notifier.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    Object callStatic = Refl.callStatic(Notifier.NC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(Refl.staticInt(Notifier.UC, "selectedAccount", 0))});
                    if (callStatic == null) {
                        return;
                    }
                    Notifier.this.post(callStatic, Refl.staticInt(Notifier.NC, "updateInterfaces", 0), new Object[]{Integer.valueOf(Refl.staticInt(Notifier.MC, "UPDATE_MASK_NAME", 2) | Refl.staticInt(Notifier.MC, "UPDATE_MASK_EMOJI_STATUS", 524288))});
                    int staticInt = Refl.staticInt(Notifier.NC, "userInfoDidLoad", 0);
                    if (staticInt > 0) {
                        Notifier notifier = Notifier.this;
                        notifier.post(callStatic, staticInt, new Object[]{Long.valueOf(notifier.myId), obj});
                    }
                    Notifier.this.posts++;
                } catch (Throwable th) {
                    Notifier.this.lastError = "postUserInfo: " + Main.stringify(th);
                }
            }
        };
        if (Refl.cls(AU) != null) {
            Refl.callStatic(AU, "runOnUIThread", new Class[]{Runnable.class}, new Object[]{runnable});
        } else {
            runnable.run();
        }
    }

    void reloadDialogs() {
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.Notifier.2
            @Override // java.lang.Runnable
            public void run() {
                int staticInt;
                try {
                    Object callStatic = Refl.callStatic(Notifier.NC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(Refl.staticInt(Notifier.UC, "selectedAccount", 0))});
                    if (callStatic != null && (staticInt = Refl.staticInt(Notifier.NC, "dialogsNeedReload", -1)) >= 0) {
                        Notifier.this.post(callStatic, staticInt, new Object[0]);
                    }
                } catch (Throwable th) {
                    Notifier.this.lastError = "reloadDialogs: " + Main.stringify(th);
                }
            }
        };
        if (Refl.cls(AU) != null) {
            Refl.callStatic(AU, "runOnUIThread", new Class[]{Runnable.class}, new Object[]{runnable});
        } else {
            runnable.run();
        }
    }

    void refresh() {
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.Notifier.3
            @Override // java.lang.Runnable
            public void run() {
                try {
                    Notifier.this.doRefresh();
                } catch (Throwable th) {
                    Notifier.this.lastError = "refresh: " + Main.stringify(th);
                }
            }
        };
        if (Refl.cls(AU) != null) {
            Refl.callStatic(AU, "runOnUIThread", new Class[]{Runnable.class}, new Object[]{runnable});
            return;
        }
        try {
            doRefresh();
        } catch (Throwable th) {
            this.lastError = "refreshInline: " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doRefresh() {
        this.refreshes++;
        int staticInt = Refl.staticInt(UC, "selectedAccount", 0);
        Object callStatic = Refl.callStatic(MC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(staticInt)});
        Object call = callStatic == null ? null : Refl.call(callStatic, "getUser", new Class[]{Long.TYPE}, new Object[]{Long.valueOf(this.myId)});
        if (call != null) {
            this.identity.applyToCachedUser(call);
            Class<?> cls = Refl.cls(USER);
            if (cls != null && Refl.call(callStatic, "putUser", new Class[]{cls, Boolean.TYPE, Boolean.TYPE}, new Object[]{call, Boolean.FALSE, Boolean.TRUE}) == null) {
                Refl.call(callStatic, "putUser", new Class[]{cls, Boolean.TYPE}, new Object[]{call, Boolean.FALSE});
            }
        }
        Object callStatic2 = Refl.callStatic(NC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(staticInt)});
        if (callStatic2 == null) {
            return;
        }
        post(callStatic2, Refl.staticInt(NC, "updateInterfaces", 0), new Object[]{Integer.valueOf(Refl.staticInt(MC, "UPDATE_MASK_NAME", 2) | Refl.staticInt(MC, "UPDATE_MASK_EMOJI_STATUS", 524288))});
        if (call != null) {
            post(callStatic2, Refl.staticInt(NC, "userEmojiStatusUpdated", 0), new Object[]{call});
        }
        post(callStatic2, Refl.staticInt(NC, "mainUserInfoChanged", 0), new Object[0]);
        Object call2 = Refl.call(callStatic, "getUserFull", new Class[]{Long.TYPE}, new Object[]{Long.valueOf(this.myId)});
        if (call2 != null) {
            this.identity.applyAll(call2);
            int staticInt2 = Refl.staticInt(NC, "userInfoDidLoad", 0);
            if (staticInt2 > 0) {
                post(callStatic2, staticInt2, new Object[]{Long.valueOf(this.myId), call2});
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void post(Object obj, int i, Object[] objArr) {
        if (i <= 0) {
            return;
        }
        Refl.call(obj, "postNotificationName", new Class[]{Integer.TYPE, Object[].class}, new Object[]{Integer.valueOf(i), objArr});
    }
}
