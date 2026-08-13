# Lab 001: Autoboxing and Allocation

## Research question

How does a boxed running sum differ from primitive accumulation under the same input and JMH configuration?

The learner should refine this question and write the first prediction in `hypothesis.md` before running the benchmark.

## What this lab compares

- `long` accumulator
- `Long` accumulator with repeated unboxing and boxing

Both implementations must return the same numeric result.

## Important confounders

- JIT compilation and warm-up
- escape analysis and scalar replacement
- dead-code elimination
- input values becoming compile-time constants
- allocation measurement method
- CPU frequency and thermal state
- JDK and JVM configuration

A timing difference alone does not prove that allocation caused the difference. Add the JMH GC profiler or JFR evidence before making an allocation claim.

## Commands

The examples use the macOS/Linux Wrapper command. On Windows, replace `./gradlew` with `gradlew.bat`.

Verify correctness and benchmark compilation:

```bash
./gradlew \
  :labs:001-autoboxing-allocation:test \
  :labs:001-autoboxing-allocation:jmhClasses
```

Capture the environment:

```bash
bash scripts/capture-environment.sh \
  labs/001-autoboxing-allocation/results/environment.txt
```

Run the benchmark:

```bash
./gradlew :labs:001-autoboxing-allocation:jmh
```

Run with JMH's GC profiler for a focused local investigation:

```bash
./gradlew :labs:001-autoboxing-allocation:jmh \
  --jmhArgs="-prof gc"
```

## Completion criteria

- human-authored hypothesis exists
- correctness tests pass
- benchmark configuration is recorded
- environment is captured
- actual observations are summarized
- causal claims are supported by evidence
- alternative explanations and limitations are documented
