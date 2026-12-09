---
type: Principle
title: Implementation-first reasoning
description: Derive what the software does from executable code first, and consult prose only afterwards.
tags: [core, reasoning, evidence]
timestamp: 2026-12-09T00:00:00Z
---

# Evidence order

1. Executable code: function bodies, control flow, data transformations.
2. Signatures and type definitions.
3. API contracts: schemas, route definitions, serializers.
4. Invariants and security assumptions visible in code: validation, authorization checks, locks.
5. Configuration and tests.
6. Documentation, comments and earlier AI-generated explanations.

Lower numbers outrank higher numbers when they disagree.

# How to reason from code

- Follow values: where each parameter comes from, where each return goes, what is mutated.
- Name branches by their conditions and say which ones the task exercises.
- Cite `path::function` with line numbers for every claim about behaviour.
- Prefer what the code does to what its name suggests.

# What prose is good for

Comments and docs can explain intent, history and constraints that are invisible in code. Read them after the code, as hypotheses. A useful comment survives the check in [source-of-truth verification](./source-of-truth-verification.md).

# Pitfall

Fluent explanations, especially AI-generated ones, read as authoritative and may describe code that has since changed. Fluency is not evidence.

# Related

- [Comment and documentation filtering](../strategies/comment-and-documentation-filtering.md)