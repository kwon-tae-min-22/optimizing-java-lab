# Codex Prompt: Implement an Experiment Issue

```text
Implement GitHub issue #<number>.

Read, in order:
1. the issue
2. the root AGENTS.md
3. docs/study-method.md
4. docs/environment.md
5. the target lab's README.md
6. the target lab's AGENTS.md
7. the target lab's hypothesis.md

Constraints:
- Do not author, replace, or rewrite the learner's initial hypothesis.
- Do not expand beyond the issue's acceptance criteria.
- Add correctness tests before performance claims.
- Use JMH for microbenchmarks.
- Protect against dead-code elimination, constant folding, and accidental shared state.
- Record benchmark configuration.
- Do not invent benchmark, JFR, GC-log, or profiler output.
- If a full measurement is not run, mark the result as Awaiting measurement.

Process:
1. Restate the objective, variables, and confounders.
2. Produce a concise implementation plan.
3. Implement the smallest reproducible experiment.
4. Run the relevant repository verification commands.
5. Update documentation only with supported statements.
6. Report changed files, commands, outcomes, assumptions, and uncertainties.
```
