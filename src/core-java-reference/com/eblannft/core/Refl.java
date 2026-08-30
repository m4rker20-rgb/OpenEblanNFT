package com.eblannft.core;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.concurrent.ConcurrentHashMap;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class Refl {
    private static final ConcurrentHashMap<Class<?>, ConcurrentHashMap<String, Field>> FIELDS = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, Class<?>> CLASSES = new ConcurrentHashMap<>();
    private static final Field MISSING = pickSentinel();

    private static Field pickSentinel() {
        try {
            return Refl.class.getDeclaredField("CLASSES");
        } catch (Throwable unused) {
            return null;
        }
    }

    private Refl() {
    }

    static Class<?> cls(String str) {
        ConcurrentHashMap<String, Class<?>> concurrentHashMap = CLASSES;
        Class<?> cls = concurrentHashMap.get(str);
        if (cls != null) {
            return cls;
        }
        try {
            Class<?> cls2 = Class.forName(str, false, Refl.class.getClassLoader());
            concurrentHashMap.put(str, cls2);
            return cls2;
        } catch (Throwable unused) {
            return null;
        }
    }

    static Field field(Class<?> cls, String str) {
        ConcurrentHashMap<String, Field> putIfAbsent;
        if (cls == null) {
            return null;
        }
        ConcurrentHashMap<Class<?>, ConcurrentHashMap<String, Field>> concurrentHashMap = FIELDS;
        ConcurrentHashMap<String, Field> concurrentHashMap2 = concurrentHashMap.get(cls);
        if (concurrentHashMap2 == null && (putIfAbsent = concurrentHashMap.putIfAbsent(cls, (concurrentHashMap2 = new ConcurrentHashMap<>()))) != null) {
            concurrentHashMap2 = putIfAbsent;
        }
        Field field = concurrentHashMap2.get(str);
        if (field != null) {
            if (field == MISSING) {
                return null;
            }
            return field;
        }
        while (cls != null) {
            try {
                Field declaredField = cls.getDeclaredField(str);
                declaredField.setAccessible(true);
                concurrentHashMap2.put(str, declaredField);
                return declaredField;
            } catch (NoSuchFieldException unused) {
                cls = cls.getSuperclass();
            } catch (Throwable unused2) {
                return null;
            }
        }
        Field field2 = MISSING;
        if (field2 != null) {
            concurrentHashMap2.put(str, field2);
        }
        return null;
    }

    static Object newInstance(String str) {
        try {
            Class<?> cls = cls(str);
            if (cls == null) {
                return null;
            }
            return cls.newInstance();
        } catch (Throwable unused) {
            return null;
        }
    }

    static Object get(Object obj, String str) {
        if (obj == null) {
            return null;
        }
        try {
            Field field = field(obj.getClass(), str);
            if (field == null) {
                return null;
            }
            return field.get(obj);
        } catch (Throwable unused) {
            return null;
        }
    }

    static long getLong(Object obj, String str) {
        Object obj2 = get(obj, str);
        if (obj2 instanceof Number) {
            return ((Number) obj2).longValue();
        }
        return 0L;
    }

    static boolean setObject(Object obj, String str, Object obj2) {
        if (obj == null) {
            return false;
        }
        try {
            Field field = field(obj.getClass(), str);
            if (field == null) {
                return false;
            }
            field.set(obj, obj2);
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    static boolean setNumeric(Object obj, String str, long j) {
        if (obj == null) {
            return false;
        }
        try {
            Field field = field(obj.getClass(), str);
            if (field == null) {
                return false;
            }
            Class<?> type = field.getType();
            if (type != Long.TYPE && type != Long.class) {
                if (type != Integer.TYPE && type != Integer.class) {
                    if (type != Short.TYPE && type != Short.class) {
                        field.set(obj, Long.valueOf(j));
                        return true;
                    }
                    field.set(obj, Short.valueOf((short) j));
                    return true;
                }
                field.set(obj, Integer.valueOf((int) j));
                return true;
            }
            field.set(obj, Long.valueOf(j));
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    static boolean setString(Object obj, String str, String str2) {
        return setObject(obj, str, str2);
    }

    static Method method(Class<?> cls, String str, Class<?>... clsArr) {
        if (cls == null) {
            return null;
        }
        try {
            Method method = cls.getMethod(str, clsArr);
            method.setAccessible(true);
            return method;
        } catch (Throwable unused) {
            return null;
        }
    }

    static Object callStatic(String str, String str2, Class<?>[] clsArr, Object[] objArr) {
        try {
            Class<?> cls = cls(str);
            if (cls == null) {
                return null;
            }
            Method method = cls.getMethod(str2, clsArr);
            method.setAccessible(true);
            return method.invoke(null, objArr);
        } catch (Throwable unused) {
            return null;
        }
    }

    static Object call(Object obj, String str, Class<?>[] clsArr, Object[] objArr) {
        if (obj == null) {
            return null;
        }
        try {
            Method method = obj.getClass().getMethod(str, clsArr);
            method.setAccessible(true);
            return method.invoke(obj, objArr);
        } catch (Throwable unused) {
            return null;
        }
    }

    static int staticInt(String str, String str2, int i) {
        Field field;
        try {
            Class<?> cls = cls(str);
            if (cls != null && (field = field(cls, str2)) != null) {
                return field.getInt(null);
            }
        } catch (Throwable unused) {
        }
        return i;
    }
}
