---
type: Strategy
title: Context deduplication
description: Keep a read-ledger so no file, outline or body is fetched twice, and every fetch answers a named question.
tags: [strategy, efficiency, ledger]
timestamp: 2026-12-09T00:00:00Z
---

# The ledger

Keep a running list, in your working notes, of what you have already retrieved:

| Entry | Key | Columns |
|-------|-----|---------|
| Outlines | `path` | symbols seen, date/step |
| Bodies | `path::symbol` | lines read, comments shown?, findings |
| Searches | `pattern + scope` | result count, hits used |

Before any new read, check the ledger. If the outline exists, use it. If the body was read, cite it instead of rereading.

# Rules

- Every new file or hop must answer a named question written down before the hop. See [dependency-driven exploration](../concepts/dependency-driven-exploration.md).
- Same file, new question: reuse the outline; only fetch the next body.
- Different session/agent taking over: the ledger (or [report template](../guides/report-template.md)) is the handover artefact.

# Why it matters

In long investigations the largest waste is rarely the first read — it is the third reread of the same 400-line window in a new subtask. Deduplication is unglamorous and worth more than any single retrieval trick.

# Related

- [Context efficiency](../concepts/context-efficiency.md)
- [Progressive context retrieval](../concepts/progressive-context-retrieval.md)
