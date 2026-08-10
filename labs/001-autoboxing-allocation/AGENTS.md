# Lab 001 Agent Instructions

This lab investigates primitive accumulation, boxed accumulation, JIT behavior, and possible allocation pressure.

## Scope

Allowed work should remain within this lab unless the issue explicitly requires a repository-wide change.

Do not turn this lab into a general collections, streams, or garbage-collector comparison.

## Human hypothesis

`hypothesis.md` is human-owned.

- Do not write its first prediction.
- Do not replace the learner's language.
- Do not revise the original prediction after measurements exist.
- You may add review questions outside the prediction or propose a separate dated reflection.

## Correctness requirement

Both implementations must return the same result for the supported input domain. Preserve or extend tests before changing benchmark behavior.

## Benchmark validity

Review for:

- dead-code elimination
- constant folding
- insufficient warm-up
- hidden mutation or shared state
- inputs that do not exercise the intended behavior
- unsupported allocation conclusions

Do not describe the boxed implementation as allocating on every iteration unless actual evidence and the active JVM behavior support that statement.

## Result policy

`results/summary.md` must remain `Awaiting measurement` until real output is provided. Do not invent representative numbers.
