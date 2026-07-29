# Optimizing Java Lab — Agent Instructions

## Mission

This repository is a hands-on JVM performance research laboratory. Optimize for reproducible learning, not for the largest code change or the fastest-looking implementation.

## Read before changing files

For every task, read these sources in order:

1. The relevant GitHub issue or explicit user request
2. This `AGENTS.md`
3. `docs/study-method.md`
4. `docs/environment.md`
5. The target lab's `README.md`
6. The target lab's `AGENTS.md`, when present
7. The target lab's `hypothesis.md`

Repository files are the durable source of truth. Do not rely only on chat context.

## Human-owned decisions

The learner owns:

- the research question's learning intent
- the first version of the hypothesis
- the final interpretation
- the decision to accept or reject a conclusion

Never author, replace, or silently strengthen the learner's initial hypothesis. AI may identify ambiguity and propose questions, but the learner must make the prediction before measurement.

## Required workflow

1. Restate the issue's objective and acceptance criteria.
2. Inspect the smallest relevant part of the repository.
3. Identify the independent variable, controlled variables, and possible confounders.
4. Propose a concise plan.
5. Implement the smallest reproducible change.
6. Add correctness tests before making performance claims.
7. Run the narrowest relevant verification commands.
8. Report actual commands and outcomes.
9. Update documentation only with claims supported by observed evidence.

## Evidence rules

- Never fabricate benchmark, JFR, GC-log, heap-dump, or profiler output.
- Keep prediction, observation, interpretation, and limitation in separate sections.
- Do not treat a single timing with `System.nanoTime()` as benchmark evidence.
- Use JMH for Java microbenchmarks.
- Protect benchmarks from dead-code elimination, constant folding, and accidental shared state.
- Record JDK, JVM arguments, OS, CPU, memory, commit SHA, and benchmark configuration.
- Treat GitHub-hosted CI benchmark output as a smoke test, not a performance baseline.
- Preserve unexpected and negative results.
- Mark missing measurements as `Awaiting measurement`.

## Scope and change discipline

- Work only within the issue's scope.
- Avoid unrelated refactoring and dependency upgrades.
- Prefer one complete lab vertical slice over changes scattered across unrelated directories.
- Do not alter previous raw evidence.
- Do not move a hypothesis after seeing results to make it appear correct.
- Do not introduce a new framework when standard Java, JUnit, JMH, and scripts are sufficient.

## Standard commands

```bash
bash scripts/codex-setup.sh
bash scripts/verify-repository.sh
bash scripts/gradle.sh :labs:001-autoboxing-allocation:test
bash scripts/gradle.sh :labs:001-autoboxing-allocation:jmhClasses
```

Run a full benchmark only when the task requires measurement and the environment is suitable:

```bash
bash scripts/capture-environment.sh <lab>/results/environment.txt
bash scripts/gradle.sh <lab-gradle-path>:jmh
```

## Completion report

Every implementation response must include:

- files changed
- commands executed
- tests passed or failed
- evidence actually observed
- assumptions
- remaining uncertainties
- one useful follow-up experiment, when applicable

If a command cannot run, explain the blocker and provide the exact reproduction command. Never substitute invented output.
