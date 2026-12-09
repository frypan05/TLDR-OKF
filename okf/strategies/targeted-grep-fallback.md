---
type: Strategy
title: Targeted grep fallback
description: Use grep for strings, config and unresolved names - bounded, then converted back into enclosing functions.
tags: [strategy, grep]
timestamp: 2026-12-09T00:00:00Z
---

# Grep is a first-class tool here

Symbol tools answer "where is this entity"; grep answers "where does this text occur". Use grep when the question is textual:

- String literals, error messages, route paths, UI text
- Environment variables, config keys, feature-flag names
- SQL text, table names, migration identifiers
- Dynamic references: the symbol name appearing as a string
- Generated code, and any symbol resolution that returned nothing or too much

See the full decision table in [retrieval method selection](../concepts/retrieval-method-selection.md).

# Technique: grep, then convert to functions

1. Bound the search: one pattern, relevant path, limited results. Never an unbounded repo-wide dump.
2. For each hit, find the enclosing function (outline the file, locate the line).
3. Read that function with comments hidden — not a fixed window around the hit.
4. Note hits that are comments/strings/documentation as non-code evidence; they do not establish behaviour.

# Failure mode to avoid

Collecting forty grep hits and reading forty windows. Each hit must become a named function or be discarded with a reason. Track consumption with [context deduplication](./context-deduplication.md).

# Related

- [Progressive context retrieval](../concepts/progressive-context-retrieval.md)
- [Tool discovery and adaptation](./tool-discovery-and-adaptation.md)
