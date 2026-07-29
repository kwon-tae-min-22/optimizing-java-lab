package dev.taemin.optimizingjava.lab001;

import org.openjdk.jmh.annotations.Benchmark;
import org.openjdk.jmh.annotations.BenchmarkMode;
import org.openjdk.jmh.annotations.Fork;
import org.openjdk.jmh.annotations.Measurement;
import org.openjdk.jmh.annotations.Mode;
import org.openjdk.jmh.annotations.OutputTimeUnit;
import org.openjdk.jmh.annotations.Param;
import org.openjdk.jmh.annotations.Scope;
import org.openjdk.jmh.annotations.State;
import org.openjdk.jmh.annotations.Warmup;

import java.util.concurrent.TimeUnit;

@State(Scope.Thread)
@BenchmarkMode(Mode.AverageTime)
@OutputTimeUnit(TimeUnit.NANOSECONDS)
@Warmup(iterations = 3, time = 500, timeUnit = TimeUnit.MILLISECONDS)
@Measurement(iterations = 5, time = 500, timeUnit = TimeUnit.MILLISECONDS)
@Fork(2)
public class AutoboxingBenchmark {

    @Param({"0", "1000"})
    private int startInclusive;

    @Param({"1000"})
    private int count;

    @Benchmark
    public long primitiveAccumulator() {
        return AutoboxingWorkload.sumPrimitive(startInclusive, count);
    }

    @Benchmark
    public long boxedAccumulator() {
        return AutoboxingWorkload.sumBoxed(startInclusive, count);
    }
}
