package com.eblannft.core;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class Verification {
    static final String HOLD_DESC = "Аккаунт верифицирован организацией «Hold».";
    static final long HOLD_ICON = 6291816386410847066L;
    static final String MAJOR_DESC = "Аккаунт верифицирован организацией «Major».";
    static final long MAJOR_ICON = 6016937066422604737L;
    private static final String TL_BOT_VERIF = "org.telegram.tgnet.tl.TL_bots$botVerification";

    static long iconFor(int i) {
        if (i == 1) {
            return HOLD_ICON;
        }
        if (i == 2) {
            return MAJOR_ICON;
        }
        return 0L;
    }

    Verification() {
    }

    static String descFor(int i) {
        if (i == 1) {
            return HOLD_DESC;
        }
        return i == 2 ? MAJOR_DESC : "";
    }

    static Object build(int i) {
        return build(iconFor(i), descFor(i));
    }

    static Object build(long j, String str) {
        Class<?> cls;
        if ((j <= 0 && (str == null || str.isEmpty())) || (cls = Refl.cls(TL_BOT_VERIF)) == null) {
            return null;
        }
        try {
            Object newInstance = cls.newInstance();
            Refl.setNumeric(newInstance, "bot_id", 0L);
            Refl.setNumeric(newInstance, "icon", j);
            if (str == null) {
                str = "";
            }
            Refl.setString(newInstance, "description", str);
            return newInstance;
        } catch (Throwable unused) {
            return null;
        }
    }
}
