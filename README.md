# Optimizing Java Lab

An AI-native, evidence-driven JVM performance laboratory based on *Optimizing Java*.

The goal is not to generate optimized-looking code. The goal is to build reproducible experiments that improve the learner's mental model of Java, the JVM, hardware, and operating-system behavior.

## Operating loop

```text
Human question and initial hypothesis
        ↓
GitHub issue
        ↓
ChatGPT experiment-design review
        ↓
Codex implementation and verification
        ↓
Human-controlled local measurement
        ↓
ChatGPT evidence review
        ↓
Human interpretation and PR approval
```

## Non-negotiable principles

1. The learner writes the initial hypothesis before the first measurement.
2. AI may critique a hypothesis, but it must not replace or silently rewrite it.
3. Benchmark, JFR, GC-log, and profiler results must come from actual executions.
4. Prediction, observation, interpretation, and limitation must remain separate.
5. CI verifies reproducibility; it is not the authoritative performance baseline.
6. Unexpected and negative results are valuable and must be preserved.

## Quick start

Prerequisites:

- JDK 25
- Git
- `bash` for the helper scripts

The committed Gradle Wrapper is the build interface and downloads Gradle 9.6.1 when needed. Use `./gradlew` on macOS/Linux or `gradlew.bat` on Windows; no system Gradle installation is required.

Prepare the repository:

```bash
bash scripts/codex-setup.sh
```

Run the verification suite:

```bash
bash scripts/verify-repository.sh
```

Compile the first benchmark without running a full measurement:

```bash
./gradlew :labs:001-autoboxing-allocation:jmhClasses
```

Before running the benchmark, write your own prediction in:

```text
labs/001-autoboxing-allocation/hypothesis.md
```

Then capture the machine configuration and run the experiment:

```bash
bash scripts/capture-environment.sh \
  labs/001-autoboxing-allocation/results/environment.txt

./gradlew :labs:001-autoboxing-allocation:jmh
```

Generated JMH output is written under the lab's `build/reports/jmh` directory and is intentionally ignored by Git. Record only evidence-backed summaries in `results/summary.md`.

## Repository map

```text
.
├── AGENTS.md                     # Repository-wide Codex contract
├── docs/                         # Durable study and operating knowledge
├── labs/                         # Complete vertical-slice experiments
├── prompts/                      # Reusable ChatGPT and Codex prompts
├── scripts/                      # Reproducible setup and verification commands
└── .github/                      # Issue, PR, and CI workflow templates
```

Each lab should contain:

```text
Research question
+ Human hypothesis
+ Correctness tests
+ JMH benchmark
+ Reproduction commands
+ Environment record
+ Evidence summary
+ Limitations
```

## Using Codex

Give Codex an issue-sized task. A good first instruction is:

```text
Read the root AGENTS.md, docs/study-method.md, and the target lab's
README.md, AGENTS.md, and hypothesis.md. Implement only the GitHub
issue's acceptance criteria. Do not author or rewrite the learner's
initial hypothesis, and do not invent measurements.
```

The Codex environment setup command should be:

```bash
bash scripts/codex-setup.sh
```

See [docs/codex-environment.md](docs/codex-environment.md) for the complete operating instructions.

## Current lab

- [`001-autoboxing-allocation`](labs/001-autoboxing-allocation): scaffolded and awaiting the learner's hypothesis and first controlled measurement.
