package com.eblannft.core;

/* loaded from: C:\Users\user2\Desktop\eblanNFT\build\classes_clean.dex */
final class Rating {
    private static final String[] RATING_CLASSES = {"org.telegram.tgnet.tl.TL_stars$Tl_starsRating", "org.telegram.tgnet.tl.TL_stars$TL_starsRating", "org.telegram.tgnet.TLRPC$TL_starsRating"};

    Rating() {
    }

    static boolean apply(Object obj, int i, int i2, int i3) {
        Object createRatingObj;
        boolean z = false;
        if (obj == null) {
            return false;
        }
        if (Refl.field(obj.getClass(), "stars_rating") == null && Refl.field(obj.getClass(), "starsRating") == null && !obj.getClass().getName().toLowerCase().contains("userfull")) {
            return false;
        }
        Object obj2 = Refl.get(obj, "stars_rating");
        if (obj2 == null) {
            obj2 = Refl.get(obj, "starsRating");
        }
        if (obj2 != null && Refl.getLong(obj2, "stars") == i && Refl.getLong(obj2, "level") == i2 && (Refl.getLong(obj, "flags2") & 131072) != 0) {
            return false;
        }
        if (obj2 != null ? applyToRatingObj(obj2, i, i2, i3) : !((createRatingObj = createRatingObj(i, i2, i3)) == null || (!Refl.setObject(obj, "stars_rating", createRatingObj) && !Refl.setObject(obj, "starsRating", createRatingObj)))) {
            z = true;
        }
        long j = Refl.getLong(obj, "flags2");
        long j2 = j | 131072;
        if (j2 == j || !Refl.setNumeric(obj, "flags2", j2)) {
            return z;
        }
        return true;
    }

    private static Object createRatingObj(int i, int i2, int i3) {
        for (String str : RATING_CLASSES) {
            Class<?> cls = Refl.cls(str);
            if (cls != null) {
                try {
                    Object newInstance = cls.newInstance();
                    applyToRatingObj(newInstance, i, i2, i3);
                    return newInstance;
                } catch (Throwable unused) {
                    continue;
                }
            }
        }
        return null;
    }

    private static boolean applyToRatingObj(Object obj, int i, int i2, int i3) {
        if (obj == null) {
            return false;
        }
        if (!obj.getClass().getName().toLowerCase().contains("starsrating") && Refl.field(obj.getClass(), "level") == null && Refl.field(obj.getClass(), "stars") == null) {
            return false;
        }
        long computeFloor = computeFloor(i2, i3, i);
        boolean numeric = Refl.setNumeric(obj, "level", i2);
        if (Refl.setNumeric(obj, "currentLevelStars", computeFloor) | Refl.setNumeric(obj, "current_level_stars", computeFloor)) {
            numeric = true;
        }
        if (Refl.setNumeric(obj, "stars", i)) {
            numeric = true;
        }
        long j = i3;
        if (Refl.setNumeric(obj, "next_level_stars", j) | Refl.setNumeric(obj, "nextLevelStars", j)) {
            numeric = true;
        }
        long j2 = Refl.getLong(obj, "flags");
        long j3 = 1 | j2;
        if (j3 == j2 || !Refl.setNumeric(obj, "flags", j3)) {
            return numeric;
        }
        return true;
    }

    static long computeFloor(int i, int i2, int i3) {
        if (i <= 1 || i2 <= 1) {
            return 0L;
        }
        long max = Math.max(i2 - Math.max(i2 / Math.max(i, 1), 1), 0L);
        long j = i3;
        return max > j ? Math.min(j, max) : max;
    }
}
