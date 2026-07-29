# ADR-001: AI-Native Research Policy

- Status: Accepted
- Date: 2026-07-29

## Context

This repository uses ChatGPT and Codex extensively. Without explicit boundaries, an AI agent could generate both the hypothesis and the conclusion, fabricate plausible-looking measurements, or optimize code without preserving the learner's reasoning.

## Decision

The repository will use an issue-driven, evidence-gated workflow.

- GitHub files are the durable source of truth.
- The learner owns the first hypothesis and final interpretation.
- Codex implements issue-scoped experiments and verification.
- ChatGPT acts as tutor, experiment reviewer, and evidence critic.
- JMH, JFR, GC logs, and profiler claims must be backed by actual output.
- CI validates reproducibility but does not establish performance baselines.
- Every result separates observation, interpretation, alternatives, and limitations.

## Consequences

Positive:

- AI can operate with clear, durable context.
- Results remain reviewable and reproducible.
- The Git history records learning decisions, not only code.
- Unexpected results remain valuable.

Costs:

- Experiments require more documentation.
- The learner must pause to predict before execution.
- Some automation is intentionally blocked until evidence exists.
