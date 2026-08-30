package com.eblannft.core;

import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.Base64;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class GiftCodec {
    private static final String SAVED = "org.telegram.tgnet.tl.TL_stars$TL_savedStarGift";
    private static final String SERDATA = "org.telegram.tgnet.SerializedData";
    static String lastError = "";

    GiftCodec() {
    }

    static Object deserialize(String str) {
        try {
            byte[] decode = Base64.getDecoder().decode(str.trim());
            Class<?> cls = Refl.cls(SAVED);
            Class<?> cls2 = Refl.cls(SERDATA);
            if (cls != null && cls2 != null) {
                Constructor<?> constructor = cls2.getConstructor(byte[].class);
                Object newInstance = constructor.newInstance(decode);
                int readInt32 = readInt32(newInstance);
                Method findMethod = findMethod(cls, "TLdeserialize", 3);
                if (findMethod != null) {
                    try {
                        Object invoke = findMethod.invoke(null, newInstance, Integer.valueOf(readInt32), Boolean.FALSE);
                        if (hasInnerGift(invoke)) {
                            return invoke;
                        }
                    } catch (Throwable th) {
                        lastError = "TLdeser: " + Main.stringify(th);
                    }
                }
                Object newInstance2 = constructor.newInstance(decode);
                readInt32(newInstance2);
                Object newInstance3 = cls.newInstance();
                Method findMethod2 = findMethod(cls, "readParams", 2);
                if (findMethod2 != null) {
                    findMethod2.invoke(newInstance3, newInstance2, Boolean.FALSE);
                    if (hasInnerGift(newInstance3)) {
                        return newInstance3;
                    }
                }
                lastError = "no inner gift";
                return null;
            }
            lastError = "no SAVED/SERDATA cls";
            return null;
        } catch (Throwable th2) {
            lastError = "deserialize: " + Main.stringify(th2);
            return null;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:21:0x0068 A[Catch: all -> 0x00a6, TryCatch #0 {all -> 0x00a6, blocks: (B:6:0x0004, B:10:0x0016, B:12:0x0022, B:14:0x0027, B:16:0x0030, B:18:0x003a, B:19:0x0043, B:21:0x0068, B:23:0x006d, B:25:0x0080, B:27:0x0085, B:29:0x008f, B:32:0x0093, B:34:0x009c, B:37:0x00a1), top: B:5:0x0004 }] */
    /* JADX WARN: Removed duplicated region for block: B:23:0x006d A[Catch: all -> 0x00a6, TryCatch #0 {all -> 0x00a6, blocks: (B:6:0x0004, B:10:0x0016, B:12:0x0022, B:14:0x0027, B:16:0x0030, B:18:0x003a, B:19:0x0043, B:21:0x0068, B:23:0x006d, B:25:0x0080, B:27:0x0085, B:29:0x008f, B:32:0x0093, B:34:0x009c, B:37:0x00a1), top: B:5:0x0004 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    static String serializeUniqueGift(Object obj) {
        int i;
        Method findMethod;
        if (obj == null) {
            return null;
        }
        try {
            Class<?> cls = Refl.cls(SAVED);
            Class<?> cls2 = Refl.cls(SERDATA);
            if (cls != null && cls2 != null) {
                Object newInstance = cls.newInstance();
                if (!Refl.setObject(newInstance, "gift", obj)) {
                    lastError = "ser: cannot set gift";
                    return null;
                }
                Method findMethod2 = findMethod(cls, "getObjectSize", 0);
                if (findMethod2 != null) {
                    Object invoke = findMethod2.invoke(newInstance, new Object[0]);
                    if (invoke instanceof Number) {
                        i = ((Number) invoke).intValue();
                        Object newInstance2 = cls2.getConstructor(Integer.TYPE).newInstance(Integer.valueOf(Math.max(i, 256)));
                        findMethod = findMethod(cls, "serializeToStream", 1);
                        if (findMethod != null) {
                            lastError = "ser: no serializeToStream";
                            return null;
                        }
                        findMethod.invoke(newInstance, newInstance2);
                        Method findMethod3 = findMethod(newInstance2.getClass(), "toByteArray", 0);
                        if (findMethod3 == null) {
                            lastError = "ser: no toByteArray";
                            return null;
                        }
                        byte[] bArr = (byte[]) findMethod3.invoke(newInstance2, new Object[0]);
                        if (bArr != null && bArr.length != 0) {
                            return Base64.getEncoder().encodeToString(bArr);
                        }
                        lastError = "ser: empty bytes";
                        return null;
                    }
                }
                i = 8192;
                Object newInstance22 = cls2.getConstructor(Integer.TYPE).newInstance(Integer.valueOf(Math.max(i, 256)));
                findMethod = findMethod(cls, "serializeToStream", 1);
                if (findMethod != null) {
                }
            }
            lastError = "ser: no SAVED/SERDATA cls";
            return null;
        } catch (Throwable th) {
            lastError = "serialize: " + Main.stringify(th);
            return null;
        }
    }

    private static int readInt32(Object obj) {
        Method findMethod;
        try {
            findMethod = findMethod(obj.getClass(), "readInt32", 1);
        } catch (Throwable unused) {
        }
        if (findMethod == null) {
            return 0;
        }
        Object invoke = findMethod.invoke(obj, Boolean.FALSE);
        if (invoke instanceof Number) {
            return ((Number) invoke).intValue();
        }
        return 0;
    }

    private static boolean hasInnerGift(Object obj) {
        return (obj == null || Refl.get(obj, "gift") == null) ? false : true;
    }

    private static Method findMethod(Class<?> cls, String str, int i) {
        for (Method method : cls.getMethods()) {
            if (method.getName().equals(str) && GiftCodec$$ExternalSyntheticBackport0.m(method) == i) {
                method.setAccessible(true);
                return method;
            }
        }
        for (Method method2 : cls.getDeclaredMethods()) {
            if (method2.getName().equals(str) && GiftCodec$$ExternalSyntheticBackport0.m(method2) == i) {
                method2.setAccessible(true);
                return method2;
            }
        }
        return null;
    }
}
