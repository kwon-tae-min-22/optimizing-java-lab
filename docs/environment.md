# Benchmark Environment Policy

Performance results are meaningful only with enough context to reproduce them.

## Required metadata

Record at least:

- timestamp and timezone
- Git commit SHA and working-tree state
- JDK vendor and version
- JVM name and version
- JVM arguments
- garbage collector
- operating system and kernel
- CPU model
- physical and logical core count
- memory
- benchmark configuration
- relevant background workload or power mode

Use:

```bash
bash scripts/capture-environment.sh <lab>/results/environment.txt
```

## Authoritative measurement environment

Use a stable local machine or a deliberately managed runner for comparative performance measurements.

GitHub Actions should verify:

- compilation
- correctness tests
- JMH source generation and compilation
- repository structure

Ordinary shared CI runners must not be treated as the authoritative performance baseline because the underlying machine and neighboring workload are not controlled by this repository.

## Comparison policy

When comparing two results:

- use the same machine
- use the same JDK
- use the same JVM arguments
- use the same benchmark configuration
- use the same power and thermal conditions when practical
- state every intentional difference

Do not compare values collected under materially different environments without clearly labeling the comparison as exploratory.
