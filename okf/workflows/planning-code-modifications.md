---
type: Workflow
title: Planning code modifications
description: Convert verified understanding into the smallest safe change plan before editing.
tags: [workflow, planning]
timestamp: 2026-12-09T00:00:00Z
---

# Preconditions

You can already explain how the feature works now ([operating procedure](./operating-procedure.md), stage 6) and you have the dependency lists from [identifying implementation dependencies](./identifying-implementation-dependencies.md).

# Plan contents

1. Goal in one sentence and the behaviour that must stay unchanged.
2. Target functions with `path::name` and line ranges.
3. The change per function, stated as a behaviour difference, not as a rewrite.
4. Callers, callees and implementers that must change as a consequence.
5. Tests to add or update, and tests that must still pass.
6. Risks: unresolved edges, dynamic paths, shared state.
7. Order of edits so the code builds between steps.

# Scope rules

- Modify the smallest appropriate scope. Prefer editing a function over restructuring a module.
- Do not fix unrelated problems you noticed. List them.
- If a comment next to the target is wrong, say so. Edit it only when the task covers it.

# Proportionality

For a one-function fix, the plan is three or four lines. Do not produce architecture write-ups for simple changes.

# Related

- [Validating changes](./validating-changes.md)