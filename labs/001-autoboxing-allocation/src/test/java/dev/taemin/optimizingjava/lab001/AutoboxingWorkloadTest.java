package dev.taemin.optimizingjava.lab001;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class AutoboxingWorkloadTest {

    @Test
    void primitiveAndBoxedImplementationsProduceTheSameResult() {
        assertEquals(
                AutoboxingWorkload.sumPrimitive(1_000, 10_000),
                AutoboxingWorkload.sumBoxed(1_000, 10_000)
        );
    }

    @Test
    void emptyInputProducesZero() {
        assertEquals(0L, AutoboxingWorkload.sumPrimitive(10, 0));
        assertEquals(0L, AutoboxingWorkload.sumBoxed(10, 0));
    }

    @Test
    void negativeCountIsRejected() {
        assertThrows(
                IllegalArgumentException.class,
                () -> AutoboxingWorkload.sumPrimitive(0, -1)
        );

        assertThrows(
                IllegalArgumentException.class,
                () -> AutoboxingWorkload.sumBoxed(0, -1)
        );
    }
}
