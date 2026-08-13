# Codex Environment

## Setup command

Configure the Codex environment to run:

```bash
bash scripts/codex-setup.sh
```

This command:

1. checks required local commands
2. uses the committed Gradle Wrapper to obtain the pinned distribution when needed
3. displays the Java and Gradle environment
4. runs correctness tests
5. compiles JMH benchmark sources without claiming a performance result

The environment needs outbound access to Gradle and Maven repositories during the first setup unless dependencies are already cached.

## Task contract

Codex tasks should normally originate from a GitHub issue. Use this prompt shape:

```text
Implement GitHub issue #<number>.

Read the root AGENTS.md, docs/study-method.md, docs/environment.md,
and the target lab's README.md, AGENTS.md, and hypothesis.md before
changing files.

Do not author or rewrite the learner's initial hypothesis.
Implement only the issue's acceptance criteria.
Add correctness tests and the smallest valid JMH experiment.
Run the relevant verification commands.
Do not invent benchmark or profiler results.
End with changed files, commands, outcomes, assumptions, and
remaining uncertainties.
```

## Recommended permissions

Codex should have permission to:

- read the full repository
- edit files on a task branch
- run the documented scripts
- download declared build dependencies
- open a draft pull request

Do not store secrets in the repository or pass unrelated production credentials into the lab environment.

## Expected task size

Prefer one issue that can produce one reviewable pull request. Examples:

- add one benchmark parameter
- isolate one confounding variable
- add a GC profiler run script
- document one observed result
- create one follow-up lab

Avoid prompts such as “optimize everything” or “finish the entire book.”
