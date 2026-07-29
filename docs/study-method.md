# Study Method

## Core cycle

Use the same cycle for every concept:

```text
Read → Question → Predict → Implement → Verify → Measure → Explain → Challenge
```

## Step 1: Read narrowly

Read one concept that can be observed, such as allocation, warm-up, inlining, garbage collection, locking, or cache locality.

## Step 2: Define one question

A useful experiment answers one focused question. Avoid combining multiple optimizations in the same comparison.

Weak:

> Which Java code is fastest?

Stronger:

> Under the same input and JMH configuration, how does a boxed running sum differ from primitive accumulation in execution time and allocation rate?

## Step 3: Write the prediction yourself

Before implementing or measuring, write:

- expected result
- causal reasoning
- evidence that would support it
- evidence that would falsify it

Do not edit the original prediction after seeing the result. Add a dated reflection instead.

## Step 4: Design a controlled experiment

Identify:

- independent variable
- controlled variables
- possible JVM optimizations
- correctness oracle
- measurement method
- environment requirements

Change one important variable at a time.

## Step 5: Verify correctness

A faster wrong program is not an optimization. Add tests that demonstrate the compared implementations are functionally equivalent for the intended input domain.

## Step 6: Measure with appropriate tools

Use:

- JMH for microbenchmarks
- JFR/JMC for JVM-level profiling
- GC logs for collection behavior
- thread dumps for thread and lock investigation
- realistic load tests for service-level behavior

Warm-up, forks, allocation, and environment metadata are part of the experiment—not optional decorations.

## Step 7: Separate evidence from explanation

Write results using four distinct sections:

1. **Observation** — directly visible in output
2. **Interpretation** — a reasoned explanation
3. **Alternative explanation** — another plausible cause
4. **Limitation** — what the experiment does not establish

## Step 8: Try to falsify the conclusion

A useful follow-up experiment should make the conclusion fail if the explanation is wrong.

Examples:

- change input ranges
- disable or alter a JVM optimization
- compare JDK versions
- add an allocation profiler
- vary thread count
- reproduce in a small Spring Boot path

## AI role boundaries

ChatGPT may:

- explain concepts
- critique the design
- expose confounders
- analyze real output
- challenge conclusions

Codex may:

- implement an issue
- add tests and benchmarks
- run verification
- produce a scoped patch
- review benchmark validity

The learner must own the first prediction and final learning judgment.
