package dev.taemin.optimizingjava.lab001;

public final class AutoboxingWorkload {

    private AutoboxingWorkload() {
    }

    public static long sumPrimitive(int startInclusive, int count) {
        requireNonNegativeCount(count);

        long total = 0L;

        for (int i = 0; i < count; i++) {
            total += (long) startInclusive + i;
        }

        return total;
    }

    public static long sumBoxed(int startInclusive, int count) {
        requireNonNegativeCount(count);

        Long total = 0L;

        for (int i = 0; i < count; i++) {
            total += (long) startInclusive + i;
        }

        return total;
    }

    private static void requireNonNegativeCount(int count) {
        if (count < 0) {
            throw new IllegalArgumentException("count must be non-negative");
        }
    }
}
