---
type: Principle
title: Dependency-driven exploration
description: Decide what to read next by following dependency edges from the code already understood, within a stated budget.
tags: [core, dependencies, graph]
timestamp: 2026-12-09T00:00:00Z
---

# Idea

Code is a graph. After understanding one function, the next thing to read is one of its neighbours, chosen because an edge leads to it, not because a search happened to return it.

# Edge types

| Edge | Found by | Typical question |
|------|----------|------------------|
| Calls | Callee list of a body | Where does this value come from? |
| Called by | Caller search | What inputs reach this? |
| Imports | Import statements | Which module owns this behaviour? |
| Inherits or implements | Class outline | Which implementation runs? |
| Reads configuration | Env, config keys (grep) | What changes this at deploy time? |
| Tested by | Test search | What is promised? |

# Expansion budget

- Every hop answers a named question. Write the question before the hop.
- Default to two hops beyond the target function. Go further only when the answer is still missing, and say so.
- Prefer breadth on signatures, depth on bodies. Skim neighbours by signature, read the body only where the flow goes.
- Keep a visited set so no edge is expanded twice ([deduplication](../strategies/context-deduplication.md)).

# Crossing folders

A cross-folder hop is justified by an import, a call or a configuration reference that leaves the current directory. Resolve the import to a file, outline it, then read the one function you need. See [cross-folder tracing](../strategies/cross-folder-dependency-tracing.md).

# Stop conditions

Stop when the execution path for the task is established, when the next edge is unresolvable by static reading ([limitations](../limitations/index.md)), or when the budget is spent and the gap is reported.

# Related

- [Tracing execution flow](../workflows/tracing-execution-flow.md)
- [Identifying implementation dependencies](../workflows/identifying-implementation-dependencies.md)