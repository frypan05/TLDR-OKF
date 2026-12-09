---
type: Principle
title: Context efficiency
description: Spend context on evidence that answers the task; reduce waste without trading away correctness.
tags: [core, efficiency, tokens]
timestamp: 2026-12-09T00:00:00Z
---

# Priority order

Correctness first, then efficiency. This skill sets no token target. If the evidence is incomplete, read more.

# Techniques

- Signature-first inspection: decide from the signature whether the body is needed.
- Function-level retrieval: read the unit, not a window around a hit.
- Relevant dependency expansion: follow edges that serve a named question.
- Duplicate retrieval avoidance: keep a ledger ([deduplication](../strategies/context-deduplication.md)).
- Targeted source inspection: comments and banners hidden by default, restorable on demand ([comment filtering](../strategies/comment-and-documentation-filtering.md)).
- Bounded expansion: a hop budget, then report the gap.

# Where the savings come from

A large file read in windows pays for every neighbour function and every comment. An outline plus the needed bodies pays only for the structure and the relevant code. The size of the gap depends on the file and its comment density; do not assume a percentage — the saving is structural (only the needed functions), not a promised number.

# When to spend more

Read whole modules when the task involves concurrency, security boundaries, data migrations, money, or an invariant spread across several functions. Efficiency never justifies a guess about those.

# Related

- [Progressive context retrieval](./progressive-context-retrieval.md)