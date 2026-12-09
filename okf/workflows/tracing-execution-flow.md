---
type: Workflow
title: Tracing execution flow
description: Reconstruct the ordered path from entry point to effect by walking call edges, one function at a time.
tags: [workflow, execution-flow, tracing]
timestamp: 2026-12-09T00:00:00Z
---

# Purpose

Turn a set of understood functions into the actual sequence the software executes for a task: entry point → ... → effect, with the data each step passes on.

# Procedure

1. Fix the start: the entry function for the feature/defect (handler, command, test, `main`). If unsure, find callers until the chain reaches a framework boundary (route registration, CLI table, event subscription).
2. Read the start function's body (comments hidden). List its callees in order, including constructors and callbacks it registers.
3. For each callee in order: decide from its signature whether it is plumbing (logging, config, serialization) or domain logic. Read plumbing bodies only if the task question touches them.
4. Follow domain callees recursively: signature first, body when the path goes through. Cross folders via [cross-folder tracing](../strategies/cross-folder-dependency-tracing.md) only on a real import/call edge.
5. At each function record: inputs (where they came from), the branch conditions relevant to this task, outputs/effects, and unresolved edges.
6. Stop at the effect the task cares about (return value, written row, emitted event, rendered output) or when an edge is unresolvable statically — then list it as unresolved with what you tried.
7. Check the path against tests: a test that exercises this route confirms the sequence and the expected values.

# Output shape

An ordered list, one line per function: `path::symbol — receives X from step N, does Y, passes Z to step N+1.` Plus a short list of unresolved edges and dynamic points (callbacks, dispatch, DI). This is the body of the [report template](../guides/report-template.md).

# Worked shape (illustrative)

`checkout.py::checkout → pricing.py::Cart.add → pricing.py::total_for → pricing.py::discount_for`, where `discount_for` returns `0.25` at ≥1000 despite its docstring claiming a 10% cap — the code wins; note the discrepancy per [source-of-truth verification](../concepts/source-of-truth-verification.md).

# Related

- [Caller and callee resolution](../strategies/caller-callee-resolution.md)
- [Debugging a defect](./debugging-a-defect.md)
- [Limitations and fallbacks](../limitations/index.md)
