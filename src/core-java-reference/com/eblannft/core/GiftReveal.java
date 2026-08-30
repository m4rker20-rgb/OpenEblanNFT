package com.eblannft.core;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class GiftReveal {
    private static final String AU = "org.telegram.messenger.AndroidUtilities";
    private static final int FLAG_FROM_ID = 256;
    private static final int FLAG_OUT = 2;
    private static final int FLAG_RESALE_AMOUNT = 256;
    private static final String LA = "org.telegram.ui.LaunchActivity";
    private static final String MC = "org.telegram.messenger.MessagesController";
    private static final String MO = "org.telegram.messenger.MessageObject";
    private static final String MS = "org.telegram.messenger.MessagesStorage";
    private static final Object NO_MATCH = new Object();
    private static final String TL_ACTION = "org.telegram.tgnet.TLRPC$TL_messageActionStarGiftUnique";
    private static final String TL_ACTION_SENT = "org.telegram.tgnet.TLRPC$TL_messageActionStarGift";
    private static final String TL_MSG_SERVICE = "org.telegram.tgnet.TLRPC$TL_messageService";
    private static final String TL_PEER_USER = "org.telegram.tgnet.TLRPC$TL_peerUser";
    private static final String TL_STARS_AMOUNT = "org.telegram.tgnet.tl.TL_stars$TL_starsAmount";
    private static final String TL_TWE = "org.telegram.tgnet.TLRPC$TL_textWithEntities";
    private static final String UC = "org.telegram.messenger.UserConfig";
    volatile long shown = 0;
    volatile String lastResult = "(none)";
    private final Set<Long> pendingConfetti = Collections.synchronizedSet(new HashSet());

    GiftReveal() {
    }

    void show(final String str, final long j, final String str2, final boolean z, final boolean z2) {
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.GiftReveal.1
            @Override // java.lang.Runnable
            public void run() {
                try {
                    GiftReveal giftReveal = GiftReveal.this;
                    giftReveal.lastResult = giftReveal.doShow(str, j, str2, z, z2);
                    GiftReveal.this.shown++;
                } catch (Throwable th) {
                    GiftReveal.this.lastResult = "EXC " + Main.stringify(th);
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
            this.lastResult = "dispatch " + Main.stringify(th);
        }
    }

    void showPurchase(final String str, final long j) {
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.GiftReveal.2
            @Override // java.lang.Runnable
            public void run() {
                try {
                    GiftReveal giftReveal = GiftReveal.this;
                    giftReveal.lastResult = giftReveal.doShowPurchase(str, j);
                    GiftReveal.this.shown++;
                } catch (Throwable th) {
                    GiftReveal.this.lastResult = "buyEXC " + Main.stringify(th);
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
            this.lastResult = "buyDispatch " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:45:0x019e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public String doShowPurchase(String str, long j) {
        int i;
        boolean z;
        if (str == null || str.length() < 16) {
            return "buy no-b64";
        }
        Object deserialize = GiftCodec.deserialize(str);
        if (deserialize == null) {
            return "buy codec: " + GiftCodec.lastError;
        }
        Object obj = Refl.get(deserialize, "gift");
        if (obj == null) {
            return "buy no-gift";
        }
        int staticInt = Refl.staticInt(UC, "selectedAccount", 0);
        long clientUserId = clientUserId(staticInt);
        if (clientUserId <= 0) {
            return "buy no-self";
        }
        Object newInstance = Refl.newInstance(TL_ACTION);
        if (newInstance == null) {
            return "buy no-action-cls";
        }
        Refl.setObject(newInstance, "gift", obj);
        Refl.setObject(newInstance, "upgrade", Boolean.FALSE);
        Refl.setObject(newInstance, "transferred", Boolean.FALSE);
        Refl.setObject(newInstance, "saved", Boolean.FALSE);
        Refl.setObject(newInstance, "refunded", Boolean.FALSE);
        long j2 = Refl.getLong(newInstance, "flags");
        if (j > 0) {
            Object newInstance2 = Refl.newInstance(TL_STARS_AMOUNT);
            if (newInstance2 != null) {
                Refl.setNumeric(newInstance2, "amount", j);
                if (Refl.setObject(newInstance, "resale_amount", newInstance2)) {
                    j2 |= 256;
                }
            }
            Refl.setNumeric(newInstance, "resale_stars", j);
        }
        Refl.setNumeric(newInstance, "flags", j2);
        Object newInstance3 = Refl.newInstance(TL_MSG_SERVICE);
        if (newInstance3 == null) {
            return "buy no-msg-cls";
        }
        int newMessageId = newMessageId(staticInt);
        Object buildPeerUser = buildPeerUser(clientUserId);
        Refl.setNumeric(newInstance3, "id", newMessageId);
        Refl.setObject(newInstance3, "peer_id", buildPeerUser);
        Refl.setNumeric(newInstance3, "dialog_id", clientUserId);
        Refl.setNumeric(newInstance3, "date", currentTime(staticInt));
        Refl.setObject(newInstance3, "action", newInstance);
        Refl.setObject(newInstance3, "out", Boolean.TRUE);
        Refl.setObject(newInstance3, "unread", Boolean.FALSE);
        Refl.setNumeric(newInstance3, "flags", 258L);
        Refl.setObject(newInstance3, "from_id", buildPeerUser);
        Refl.setNumeric(newInstance3, "send_state", 0L);
        Refl.setObject(newInstance3, "media_unread", Boolean.FALSE);
        Object newMessageObject = newMessageObject(staticInt, newInstance3);
        if (newMessageObject == null) {
            return "buy no-MO";
        }
        try {
            Refl.call(newMessageObject, "setType", new Class[0], new Object[0]);
        } catch (Throwable unused) {
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(newInstance3);
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(newMessageObject);
        Object callStatic = Refl.callStatic(MS, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(staticInt)});
        if (callStatic != null) {
            i = 0;
            Object obj2 = Boolean.TRUE;
            invokeFlexible(callStatic, "putMessages", new Object[]{arrayList, obj2, obj2, Boolean.FALSE, 0, 0, 0});
        } else {
            i = 0;
        }
        Class[] clsArr = new Class[1];
        clsArr[i] = Integer.TYPE;
        Object[] objArr = new Object[1];
        objArr[i] = Integer.valueOf(staticInt);
        Object callStatic2 = Refl.callStatic(MC, "getInstance", clsArr, objArr);
        if (callStatic2 != null) {
            Object valueOf = Long.valueOf(clientUserId);
            Object valueOf2 = Integer.valueOf(i);
            Object[] objArr2 = new Object[3];
            objArr2[i] = valueOf;
            objArr2[1] = arrayList2;
            objArr2[FLAG_OUT] = valueOf2;
            if (invokeFlexible(callStatic2, "updateInterfaceWithMessages", objArr2) != NO_MATCH) {
                z = true;
                bumpDialogs(staticInt);
                if (isViewingChat(clientUserId)) {
                    triggerFireworks();
                }
                return "BUY-OK mid=" + newMessageId + " self=" + clientUserId + " price=" + j + " upd=" + z;
            }
        }
        z = false;
        bumpDialogs(staticInt);
        if (isViewingChat(clientUserId)) {
        }
        return "BUY-OK mid=" + newMessageId + " self=" + clientUserId + " price=" + j + " upd=" + z;
    }

    void showBoughtFor(final String str, final long j, final long j2, final boolean z) {
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.GiftReveal.3
            @Override // java.lang.Runnable
            public void run() {
                try {
                    GiftReveal giftReveal = GiftReveal.this;
                    giftReveal.lastResult = giftReveal.doShowBoughtFor(str, j, j2, z);
                    GiftReveal.this.shown++;
                } catch (Throwable th) {
                    GiftReveal.this.lastResult = "buyForEXC " + Main.stringify(th);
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
            this.lastResult = "buyForDispatch " + Main.stringify(th);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String doShowBoughtFor(String str, final long j, final long j2, boolean z) {
        if (str == null || str.length() < 16) {
            return "buyFor no-b64";
        }
        Object deserialize = GiftCodec.deserialize(str);
        if (deserialize == null) {
            return "buyFor codec: " + GiftCodec.lastError;
        }
        final Object obj = Refl.get(deserialize, "gift");
        if (obj == null) {
            return "buyFor no-gift";
        }
        final int staticInt = Refl.staticInt(UC, "selectedAccount", 0);
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.GiftReveal.4
            @Override // java.lang.Runnable
            public void run() {
                try {
                    GiftReveal giftReveal = GiftReveal.this;
                    giftReveal.lastResult = giftReveal.postPurchaseCard(obj, staticInt, j, j2);
                } catch (Throwable th) {
                    GiftReveal.this.lastResult = "buyForPost EXC " + Main.stringify(th);
                }
            }
        };
        if (z) {
            return "nav=" + navigateAndThen(j, runnable);
        }
        runnable.run();
        return this.lastResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String postPurchaseCard(Object obj, int i, long j, long j2) {
        int i2;
        boolean z;
        long clientUserId = clientUserId(i);
        if (clientUserId <= 0) {
            return "buyFor no-self";
        }
        Object newInstance = Refl.newInstance(TL_ACTION);
        if (newInstance == null) {
            return "buyFor no-action-cls";
        }
        Refl.setObject(newInstance, "gift", obj);
        Refl.setObject(newInstance, "upgrade", Boolean.FALSE);
        Refl.setObject(newInstance, "transferred", Boolean.FALSE);
        Refl.setObject(newInstance, "saved", Boolean.FALSE);
        Refl.setObject(newInstance, "refunded", Boolean.FALSE);
        long j3 = Refl.getLong(newInstance, "flags");
        if (j2 > 0) {
            Object newInstance2 = Refl.newInstance(TL_STARS_AMOUNT);
            if (newInstance2 != null) {
                Refl.setNumeric(newInstance2, "amount", j2);
                if (Refl.setObject(newInstance, "resale_amount", newInstance2)) {
                    j3 |= 256;
                }
            }
            Refl.setNumeric(newInstance, "resale_stars", j2);
        }
        Refl.setNumeric(newInstance, "flags", j3);
        Object newInstance3 = Refl.newInstance(TL_MSG_SERVICE);
        if (newInstance3 == null) {
            return "buyFor no-msg-cls";
        }
        int newMessageId = newMessageId(i);
        Object buildPeerUser = buildPeerUser(j);
        Refl.setNumeric(newInstance3, "id", newMessageId);
        Refl.setObject(newInstance3, "peer_id", buildPeerUser);
        Refl.setNumeric(newInstance3, "dialog_id", j);
        Refl.setNumeric(newInstance3, "date", currentTime(i));
        Refl.setObject(newInstance3, "action", newInstance);
        Refl.setObject(newInstance3, "out", Boolean.TRUE);
        Refl.setObject(newInstance3, "unread", Boolean.FALSE);
        Refl.setNumeric(newInstance3, "flags", 258L);
        Refl.setObject(newInstance3, "from_id", buildPeerUser(clientUserId));
        Refl.setNumeric(newInstance3, "send_state", 0L);
        Refl.setObject(newInstance3, "media_unread", Boolean.FALSE);
        Object newMessageObject = newMessageObject(i, newInstance3);
        if (newMessageObject == null) {
            return "buyFor no-MO";
        }
        try {
            Refl.call(newMessageObject, "setType", new Class[0], new Object[0]);
        } catch (Throwable unused) {
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(newInstance3);
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(newMessageObject);
        Object callStatic = Refl.callStatic(MS, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)});
        if (callStatic != null) {
            i2 = 0;
            Object obj2 = Boolean.TRUE;
            invokeFlexible(callStatic, "putMessages", new Object[]{arrayList, obj2, obj2, Boolean.FALSE, 0, 0, 0});
        } else {
            i2 = 0;
        }
        Class[] clsArr = new Class[1];
        clsArr[i2] = Integer.TYPE;
        Object[] objArr = new Object[1];
        objArr[i2] = Integer.valueOf(i);
        Object callStatic2 = Refl.callStatic(MC, "getInstance", clsArr, objArr);
        if (callStatic2 != null) {
            Object valueOf = Long.valueOf(j);
            Object valueOf2 = Integer.valueOf(i2);
            Object[] objArr2 = new Object[3];
            objArr2[i2] = valueOf;
            objArr2[1] = arrayList2;
            objArr2[FLAG_OUT] = valueOf2;
            if (invokeFlexible(callStatic2, "updateInterfaceWithMessages", objArr2) != NO_MATCH) {
                z = true;
                bumpDialogs(i);
                triggerFireworks();
                return "BUYFOR-OK mid=" + newMessageId + " peer=" + j + " price=" + j2 + " upd=" + z;
            }
        }
        z = false;
        bumpDialogs(i);
        triggerFireworks();
        return "BUYFOR-OK mid=" + newMessageId + " peer=" + j + " price=" + j2 + " upd=" + z;
    }

    void showSent(final String str, final long j, final String str2, final boolean z, final boolean z2) {
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.GiftReveal.5
            @Override // java.lang.Runnable
            public void run() {
                try {
                    GiftReveal giftReveal = GiftReveal.this;
                    giftReveal.lastResult = giftReveal.doShowSent(str, j, str2, z, z2);
                    GiftReveal.this.shown++;
                } catch (Throwable th) {
                    GiftReveal.this.lastResult = "sentEXC " + Main.stringify(th);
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
            this.lastResult = "sentDispatch " + Main.stringify(th);
        }
    }

    private static boolean isUniqueGift(Object obj) {
        if (obj != null) {
            try {
                if (obj.getClass().getSimpleName().toLowerCase().contains("unique")) {
                    return true;
                }
            } catch (Throwable unused) {
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String doShowSent(String str, final long j, final String str2, final boolean z, final boolean z2) {
        if (str == null || str.length() < 16) {
            return "sent no-b64";
        }
        Object deserialize = GiftCodec.deserialize(str);
        if (deserialize == null) {
            return "sent codec: " + GiftCodec.lastError;
        }
        final Object obj = Refl.get(deserialize, "gift");
        if (obj == null) {
            return "sent no-gift";
        }
        final int staticInt = Refl.staticInt(UC, "selectedAccount", 0);
        if (isUniqueGift(obj)) {
            Runnable runnable = new Runnable() { // from class: com.eblannft.core.GiftReveal.6
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        GiftReveal giftReveal = GiftReveal.this;
                        giftReveal.lastResult = giftReveal.postReveal(obj, staticInt, j, z, z2);
                    } catch (Throwable th) {
                        GiftReveal.this.lastResult = "sentPost(unique) EXC " + Main.stringify(th);
                    }
                }
            };
            if (z2) {
                return "nav=" + navigateAndThen(j, runnable);
            }
            runnable.run();
            return this.lastResult;
        }
        Runnable runnable2 = new Runnable() { // from class: com.eblannft.core.GiftReveal.7
            @Override // java.lang.Runnable
            public void run() {
                try {
                    GiftReveal giftReveal = GiftReveal.this;
                    giftReveal.lastResult = giftReveal.postSentReveal(obj, str2, staticInt, j, z, z2);
                } catch (Throwable th) {
                    GiftReveal.this.lastResult = "sentPost EXC " + Main.stringify(th);
                }
            }
        };
        if (z2) {
            return "nav=" + navigateAndThen(j, runnable2);
        }
        runnable2.run();
        return this.lastResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String postSentReveal(Object obj, String str, int i, long j, boolean z, boolean z2) {
        char c;
        String str2;
        Object buildTextWithEntities;
        long clientUserId = clientUserId(i);
        Object newInstance = Refl.newInstance(TL_ACTION_SENT);
        if (newInstance == null) {
            return "sent no-action-cls";
        }
        Refl.setObject(newInstance, "gift", obj);
        Refl.setObject(newInstance, "forceIn", Boolean.TRUE);
        try {
            Refl.setNumeric(newInstance, "convert_stars", Refl.getLong(obj, "convert_stars"));
        } catch (Throwable unused) {
        }
        long j2 = Refl.getLong(newInstance, "flags");
        if (str != null && !str.trim().isEmpty() && (buildTextWithEntities = buildTextWithEntities(str.trim())) != null && Refl.setObject(newInstance, "message", buildTextWithEntities)) {
            j2 |= 2;
        }
        Refl.setNumeric(newInstance, "flags", j2);
        Object newInstance2 = Refl.newInstance(TL_MSG_SERVICE);
        if (newInstance2 == null) {
            return "sent no-msg-cls";
        }
        int newMessageId = newMessageId(i);
        Object buildPeerUser = buildPeerUser(j);
        Object buildPeerUser2 = z ? buildPeerUser(clientUserId) : buildPeerUser;
        Refl.setNumeric(newInstance2, "id", newMessageId);
        Refl.setObject(newInstance2, "peer_id", buildPeerUser);
        Refl.setNumeric(newInstance2, "dialog_id", j);
        Refl.setNumeric(newInstance2, "date", currentTime(i));
        Refl.setObject(newInstance2, "action", newInstance);
        Refl.setObject(newInstance2, "unread", Boolean.valueOf(!z));
        boolean z3 = false;
        Refl.setNumeric(newInstance2, "flags", (z ? FLAG_OUT : 0) | 256);
        Refl.setObject(newInstance2, "out", Boolean.valueOf(z));
        Refl.setObject(newInstance2, "from_id", buildPeerUser2);
        Refl.setNumeric(newInstance2, "send_state", 0L);
        Refl.setObject(newInstance2, "media_unread", Boolean.FALSE);
        Object newMessageObject = newMessageObject(i, newInstance2);
        if (newMessageObject == null) {
            return "sent no-MO";
        }
        try {
            Refl.call(newMessageObject, "setType", new Class[0], new Object[0]);
        } catch (Throwable unused2) {
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(newInstance2);
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(newMessageObject);
        Object callStatic = Refl.callStatic(MS, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)});
        if (callStatic != null) {
            c = 2;
            Object obj2 = Boolean.TRUE;
            invokeFlexible(callStatic, "putMessages", new Object[]{arrayList, obj2, obj2, Boolean.FALSE, 0, 0, 0});
        } else {
            c = 2;
        }
        Object callStatic2 = Refl.callStatic(MC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)});
        if (callStatic2 != null) {
            Object[] objArr = new Object[3];
            objArr[0] = Long.valueOf(j);
            objArr[1] = arrayList2;
            objArr[c] = 0;
            if (invokeFlexible(callStatic2, "updateInterfaceWithMessages", objArr) != NO_MATCH) {
                z3 = true;
            }
        }
        bumpDialogs(i);
        if (z2) {
            triggerFireworks();
            str2 = "confetti=now";
        } else {
            hideSpamBar(callStatic2, j);
            String notifyGift = notifyGift(i, newMessageObject);
            if (isViewingChat(j)) {
                triggerFireworks();
                str2 = "confetti=now(in-chat) notif=" + notifyGift;
            } else {
                armConfetti(j);
                str2 = "confetti=armed notif=" + notifyGift;
            }
        }
        return "SENT-OK mid=" + newMessageId + " peer=" + j + " out=" + z + " upd=" + z3 + " " + str2;
    }

    private Object buildTextWithEntities(String str) {
        try {
            Object newInstance = Refl.newInstance(TL_TWE);
            if (newInstance == null) {
                return null;
            }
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

    /* JADX INFO: Access modifiers changed from: private */
    public String doShow(String str, final long j, String str2, final boolean z, final boolean z2) {
        if (str == null || str.length() < 16) {
            return "no-b64";
        }
        Object deserialize = GiftCodec.deserialize(str);
        if (deserialize == null) {
            return "codec: " + GiftCodec.lastError;
        }
        final Object obj = Refl.get(deserialize, "gift");
        if (obj == null) {
            return "no-gift";
        }
        final int staticInt = Refl.staticInt(UC, "selectedAccount", 0);
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.GiftReveal.8
            @Override // java.lang.Runnable
            public void run() {
                try {
                    GiftReveal giftReveal = GiftReveal.this;
                    giftReveal.lastResult = giftReveal.postReveal(obj, staticInt, j, z, z2);
                } catch (Throwable th) {
                    GiftReveal.this.lastResult = "post EXC " + Main.stringify(th);
                }
            }
        };
        if (z2) {
            return "nav=" + navigateAndThen(j, runnable);
        }
        runnable.run();
        return this.lastResult;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String postReveal(Object obj, int i, long j, boolean z, boolean z2) {
        char c;
        String str;
        long clientUserId = clientUserId(i);
        Object newInstance = Refl.newInstance(TL_ACTION);
        if (newInstance == null) {
            return "no-action-cls";
        }
        Refl.setObject(newInstance, "gift", obj);
        Refl.setObject(newInstance, "upgrade", Boolean.FALSE);
        Refl.setObject(newInstance, "saved", Boolean.FALSE);
        Refl.setObject(newInstance, "refunded", Boolean.FALSE);
        Refl.setObject(newInstance, "transferred", Boolean.TRUE);
        Object newInstance2 = Refl.newInstance(TL_MSG_SERVICE);
        if (newInstance2 == null) {
            return "no-msg-cls";
        }
        int newMessageId = newMessageId(i);
        Object buildPeerUser = buildPeerUser(j);
        Object buildPeerUser2 = z ? buildPeerUser(clientUserId) : buildPeerUser;
        Refl.setNumeric(newInstance2, "id", newMessageId);
        Refl.setObject(newInstance2, "peer_id", buildPeerUser);
        Refl.setNumeric(newInstance2, "dialog_id", j);
        Refl.setNumeric(newInstance2, "date", currentTime(i));
        Refl.setObject(newInstance2, "action", newInstance);
        Refl.setObject(newInstance2, "unread", Boolean.valueOf(!z));
        boolean z3 = false;
        Refl.setNumeric(newInstance2, "flags", (z ? FLAG_OUT : 0) | 256);
        Refl.setObject(newInstance2, "out", Boolean.valueOf(z));
        Refl.setObject(newInstance2, "from_id", buildPeerUser2);
        Refl.setNumeric(newInstance2, "send_state", 0L);
        Refl.setObject(newInstance2, "media_unread", Boolean.FALSE);
        Object newMessageObject = newMessageObject(i, newInstance2);
        if (newMessageObject == null) {
            return "no-MO";
        }
        try {
            Refl.call(newMessageObject, "setType", new Class[0], new Object[0]);
        } catch (Throwable unused) {
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(newInstance2);
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add(newMessageObject);
        Object callStatic = Refl.callStatic(MS, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)});
        if (callStatic != null) {
            c = 2;
            Object obj2 = Boolean.TRUE;
            invokeFlexible(callStatic, "putMessages", new Object[]{arrayList, obj2, obj2, Boolean.FALSE, 0, 0, 0});
        } else {
            c = 2;
        }
        Object callStatic2 = Refl.callStatic(MC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)});
        if (callStatic2 != null) {
            Object[] objArr = new Object[3];
            objArr[0] = Long.valueOf(j);
            objArr[1] = arrayList2;
            objArr[c] = 0;
            if (invokeFlexible(callStatic2, "updateInterfaceWithMessages", objArr) != NO_MATCH) {
                z3 = true;
            }
        }
        bumpDialogs(i);
        if (z2) {
            triggerFireworks();
            str = "confetti=now";
        } else {
            hideSpamBar(callStatic2, j);
            String notifyGift = notifyGift(i, newMessageObject);
            if (isViewingChat(j)) {
                triggerFireworks();
                str = "confetti=now(in-chat) notif=" + notifyGift;
            } else {
                armConfetti(j);
                str = "confetti=armed notif=" + notifyGift;
            }
        }
        return "OK mid=" + newMessageId + " peer=" + j + " out=" + z + " upd=" + z3 + " " + str;
    }

    private String navigateAndThen(long j, Runnable runnable) {
        try {
            Class<?> cls = Refl.cls(LA);
            Object obj = null;
            Object staticNoArg = cls == null ? null : staticNoArg(cls, "getLastFragment");
            if (staticNoArg == null && cls != null) {
                staticNoArg = staticNoArg(cls, "getSafeLastFragment");
            }
            if (isChatWithDialog(staticNoArg, j)) {
                runnable.run();
                return "already-there";
            }
            Class<?> cls2 = Refl.cls("org.telegram.ui.ChatActivity");
            if (cls2 != null) {
                try {
                    obj = cls2.getMethod("of", Long.TYPE).invoke(null, Long.valueOf(j));
                } catch (Throwable unused) {
                }
            }
            if (obj == null || staticNoArg == null) {
                scheduleDelayed(runnable, 500L);
                return "no-frag";
            }
            Object invokeFlexible = invokeFlexible(obj, "whenFullyVisible", new Object[]{runnable});
            Object invokeFlexible2 = invokeFlexible(staticNoArg, "presentFragment", new Object[]{obj});
            Object obj2 = NO_MATCH;
            boolean z = invokeFlexible2 != obj2;
            if (invokeFlexible == obj2) {
                scheduleDelayed(runnable, 600L);
            }
            return z ? "ok" : "present-fail";
        } catch (Throwable th) {
            scheduleDelayed(runnable, 500L);
            return "ERR " + Main.stringify(th);
        }
    }

    private boolean isChatWithDialog(Object obj, long j) {
        try {
            Class<?> cls = Refl.cls("org.telegram.ui.ChatActivity");
            if (cls != null && obj != null && cls.isInstance(obj)) {
                Object call = Refl.call(obj, "getDialogId", new Class[0], new Object[0]);
                if (call instanceof Number) {
                    if (((Number) call).longValue() == j) {
                        return true;
                    }
                }
            }
        } catch (Throwable unused) {
        }
        return false;
    }

    private Object staticNoArg(Class<?> cls, String str) {
        try {
            return cls.getMethod(str, new Class[0]).invoke(null, new Object[0]);
        } catch (Throwable unused) {
            return null;
        }
    }

    private void scheduleDelayed(Runnable runnable, long j) {
        try {
            try {
                Refl.callStatic(AU, "runOnUIThread", new Class[]{Runnable.class, Long.TYPE}, new Object[]{runnable, Long.valueOf(j)});
            } catch (Throwable unused) {
            }
        } catch (Throwable unused2) {
            runnable.run();
        }
    }

    private void armConfetti(long j) {
        if (j != 0) {
            this.pendingConfetti.add(Long.valueOf(j));
        }
    }

    void onChatBecameVisible(long j) {
        if (j == 0 || !this.pendingConfetti.remove(Long.valueOf(j))) {
            return;
        }
        scheduleDelayed(new Runnable() { // from class: com.eblannft.core.GiftReveal.9
            @Override // java.lang.Runnable
            public void run() {
                GiftReveal.this.triggerFireworks();
            }
        }, 220L);
    }

    private boolean isViewingChat(long j) {
        try {
            Class<?> cls = Refl.cls(LA);
            Object staticNoArg = cls == null ? null : staticNoArg(cls, "getLastFragment");
            if (staticNoArg == null && cls != null) {
                staticNoArg = staticNoArg(cls, "getSafeLastFragment");
            }
            return isChatWithDialog(staticNoArg, j);
        } catch (Throwable unused) {
            return false;
        }
    }

    private String notifyGift(int i, Object obj) {
        try {
            Object callStatic = Refl.callStatic("org.telegram.messenger.NotificationsController", "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)});
            if (callStatic == null) {
                return "no-nc";
            }
            ArrayList arrayList = new ArrayList();
            arrayList.add(obj);
            return invokeFlexible(callStatic, "processNewMessages", new Object[]{arrayList, Boolean.TRUE, Boolean.FALSE, null}) == NO_MATCH ? "no-method" : "ok";
        } catch (Throwable th) {
            return "ERR " + Main.stringify(th);
        }
    }

    private void hideSpamBar(Object obj, long j) {
        if (obj == null || j <= 0) {
            return;
        }
        try {
            invokeFlexible(obj, "hidePeerSettingsBar", new Object[]{Long.valueOf(j), Refl.call(obj, "getUser", new Class[]{Long.class}, new Object[]{Long.valueOf(j)}), null});
        } catch (Throwable unused) {
        }
    }

    private long clientUserId(int i) {
        try {
            Object call = Refl.call(Refl.callStatic(UC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)}), "getClientUserId", new Class[0], new Object[0]);
            if (call instanceof Number) {
                return ((Number) call).longValue();
            }
            return 0L;
        } catch (Throwable unused) {
            return 0L;
        }
    }

    private String openSheet(Object obj, int i, long j) {
        Constructor<?> constructor;
        try {
            Class<?> cls = Refl.cls(LA);
            Object obj2 = cls == null ? null : cls.getField("instance").get(null);
            if (obj2 == null) {
                return "no-activity";
            }
            Class<?> cls2 = Refl.cls("org.telegram.ui.Stars.StarGiftSheet");
            if (cls2 == null) {
                return "no-cls";
            }
            Constructor<?>[] declaredConstructors = cls2.getDeclaredConstructors();
            int length = declaredConstructors.length;
            int i2 = 0;
            while (true) {
                if (i2 >= length) {
                    constructor = null;
                    break;
                }
                constructor = declaredConstructors[i2];
                Class<?>[] parameterTypes = constructor.getParameterTypes();
                if (parameterTypes.length == 4 && parameterTypes[1] == Integer.TYPE && parameterTypes[FLAG_OUT] == Long.TYPE) {
                    break;
                }
                i2++;
            }
            if (constructor == null) {
                return "no-ctor";
            }
            constructor.setAccessible(true);
            Object newInstance = constructor.newInstance(obj2, Integer.valueOf(i), Long.valueOf(j), null);
            invokeFlexible(newInstance, "set", new Object[]{obj});
            invokeFlexible(newInstance, "show", new Object[0]);
            sheetFireworks(newInstance);
            return "ok";
        } catch (Throwable th) {
            return "ERR " + Main.stringify(th);
        }
    }

    private void sheetFireworks(final Object obj) {
        Runnable runnable = new Runnable() { // from class: com.eblannft.core.GiftReveal.10
            @Override // java.lang.Runnable
            public void run() {
                try {
                    Object obj2 = Refl.get(obj, "fireworksOverlay");
                    if (obj2 != null) {
                        GiftReveal.this.invokeFlexible(obj2, "start", new Object[]{Boolean.TRUE});
                    }
                } catch (Throwable unused) {
                }
            }
        };
        try {
            try {
                Refl.callStatic(AU, "runOnUIThread", new Class[]{Runnable.class, Long.TYPE}, new Object[]{runnable, 350L});
            } catch (Throwable unused) {
                runnable.run();
            }
        } catch (Throwable unused2) {
        }
    }

    private int newMessageId(int i) {
        try {
            Object call = Refl.call(Refl.callStatic(UC, "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)}), "getNewMessageId", new Class[0], new Object[0]);
            if (call instanceof Number) {
                return ((Number) call).intValue();
            }
        } catch (Throwable unused) {
        }
        return (int) (System.currentTimeMillis() & 1073741823);
    }

    private int currentTime(int i) {
        try {
            Object call = Refl.call(Refl.callStatic("org.telegram.tgnet.ConnectionsManager", "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)}), "getCurrentTime", new Class[0], new Object[0]);
            if (call instanceof Number) {
                return ((Number) call).intValue();
            }
        } catch (Throwable unused) {
        }
        return (int) (System.currentTimeMillis() / 1000);
    }

    private Object buildPeerUser(long j) {
        Object newInstance = Refl.newInstance(TL_PEER_USER);
        if (newInstance != null) {
            Refl.setNumeric(newInstance, "user_id", j);
        }
        return newInstance;
    }

    private Object newMessageObject(int i, Object obj) {
        Class<?> cls;
        try {
            cls = Refl.cls(MO);
        } catch (Throwable unused) {
        }
        if (cls == null) {
            return null;
        }
        for (Constructor<?> constructor : cls.getDeclaredConstructors()) {
            Class<?>[] parameterTypes = constructor.getParameterTypes();
            if (parameterTypes.length == 4 && parameterTypes[0] == Integer.TYPE && parameterTypes[FLAG_OUT] == Boolean.TYPE && parameterTypes[3] == Boolean.TYPE && parameterTypes[1].isInstance(obj)) {
                constructor.setAccessible(true);
                Boolean bool = Boolean.FALSE;
                return constructor.newInstance(Integer.valueOf(i), obj, bool, bool);
            }
        }
        return null;
    }

    private void bumpDialogs(int i) {
        try {
            Object callStatic = Refl.callStatic("org.telegram.messenger.NotificationCenter", "getInstance", new Class[]{Integer.TYPE}, new Object[]{Integer.valueOf(i)});
            int staticInt = Refl.staticInt("org.telegram.messenger.NotificationCenter", "dialogsNeedReload", -1);
            if (callStatic == null || staticInt < 0) {
                return;
            }
            invokeFlexible(callStatic, "postNotificationName", new Object[]{Integer.valueOf(staticInt), new Object[0]});
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void triggerFireworks() {
        Object obj;
        Object call;
        try {
            Class<?> cls = Refl.cls(LA);
            if (cls == null || (obj = cls.getField("instance").get(null)) == null || (call = Refl.call(obj, "getFireworksOverlay", new Class[0], new Object[0])) == null) {
                return;
            }
            invokeFlexible(call, "start", new Object[]{Boolean.TRUE});
        } catch (Throwable unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Object invokeFlexible(Object obj, String str, Object[] objArr) {
        Object[] coerce;
        if (obj == null) {
            return NO_MATCH;
        }
        for (Method method : obj.getClass().getMethods()) {
            if (method.getName().equals(str)) {
                Class<?>[] parameterTypes = method.getParameterTypes();
                if (parameterTypes.length == objArr.length && (coerce = coerce(parameterTypes, objArr)) != null) {
                    try {
                        method.setAccessible(true);
                        Object invoke = method.invoke(obj, coerce);
                        if (invoke == null) {
                            invoke = Boolean.TRUE;
                        }
                        return invoke;
                    } catch (Throwable unused) {
                        continue;
                    }
                }
            }
        }
        return NO_MATCH;
    }

    private static Object[] coerce(Class<?>[] clsArr, Object[] objArr) {
        Object[] objArr2 = new Object[objArr.length];
        for (int i = 0; i < clsArr.length; i++) {
            Class<?> cls = clsArr[i];
            Object obj = objArr[i];
            if (obj == null) {
                objArr2[i] = null;
            } else if (cls.isInstance(obj)) {
                objArr2[i] = obj;
            } else if (obj instanceof Number) {
                Number number = (Number) obj;
                if (cls == Long.TYPE || cls == Long.class) {
                    objArr2[i] = Long.valueOf(number.longValue());
                } else if (cls == Integer.TYPE || cls == Integer.class) {
                    objArr2[i] = Integer.valueOf(number.intValue());
                } else {
                    if (cls != Boolean.TYPE && cls != Boolean.class) {
                        return null;
                    }
                    objArr2[i] = Boolean.valueOf(number.longValue() != 0);
                }
            } else {
                if (!(obj instanceof Boolean)) {
                    return null;
                }
                if (cls == Boolean.TYPE || cls == Boolean.class) {
                    objArr2[i] = obj;
                } else {
                    if (cls != Integer.TYPE && cls != Integer.class) {
                        return null;
                    }
                    objArr2[i] = Integer.valueOf(((Boolean) obj).booleanValue() ? 1 : 0);
                }
            }
        }
        return objArr2;
    }

    String poll() {
        return "reveal[shown=" + this.shown + " pendConfetti=" + this.pendingConfetti.size() + " last=" + this.lastResult + "]";
    }
}
