---
type: Principle
title: Progressive context retrieval
description: Retrieve context in layers, from cheap metadata to full source, and descend only when a question is still open.
tags: [core, retrieval, context]
timestamp: 2026-12-09T00:00:00Z
---

# The ladder

| Level | Retrieve | Answers |
|-------|----------|---------|
| 0 | The task statement | What is being asked, which words name code |
| 1 | Repository metadata: manifests, entry points, folders | What the project is made of |
| 2 | Symbol outline of relevant files | What exists and where |
| 3 | Signatures and type definitions | What each piece accepts and returns |
| 4 | Call edges: callers, callees, imports | How pieces connect |
| 5 | Function bodies | What actually happens |
| 6 | Tests and configuration | What is promised and how it is wired |
| 7 | Documentation and comments | Stated intent, to be checked against level 5 |
| 8 | Sequential file reading | Structure that symbols cannot express |

# The eight rules behind the ladder

1. Discover symbols before reading large source files.
2. Read signatures before implementations.
3. Read implementations before relying on comments.
4. Follow callers and callees to understand execution.
5. Follow imports and module dependencies across folders.
6. Retrieve only relevant tests and configuration.
7. Use grep when symbol resolution is insufficient.
8. Use sequential file reading only when structurally necessary.

# Descent rule

Move down only when the question at the current level is unanswered. State the open question before each descent. If you cannot name it, you do not need the next level yet.

# Jumping levels is allowed

A stack trace or a failing test name gives a symbol directly: start at level 5 for that function, then go up to levels 3 and 4 for context. A string literal such as a route path may need grep first, see [retrieval method selection](./retrieval-method-selection.md).

# Related

- [Context efficiency](./context-efficiency.md)
- [Context deduplication](../strategies/context-deduplication.md)