---
type: Reference
title: Retrieval method selection
description: Decision table for choosing between symbol tools, AST outlines, grep and sequential reading.
tags: [core, grep, decision]
timestamp: 2026-12-09T00:00:00Z
---

# Decision table

| Question | Best method | Why |
|----------|-------------|-----|
| What functions and classes are in this file? | Document symbols or AST outline | Structure without bodies |
| Where is this function defined? | Go to definition, workspace symbol, or outline search | Identity, not text |
| Who calls it? | Call hierarchy, references, or comment-filtered caller search | Skips comments and strings |
| What does it call? | Body callee list | Derived from code |
| Where is this string literal, message or route used? | Grep | Not a symbol |
| Where is this environment variable or config key read? | Grep | Strings in code and config |
| Which SQL touches this table? | Grep | SQL lives in strings and files |
| Where is this feature flag checked? | Grep | Flags are strings |
| Is this name used dynamically? | Grep for the name as a string | Dynamic references hide from symbol tools |
| What does generated code contain? | Grep, then find the generator | Often not parsed or not present |
| A symbol tool returned nothing or too much | Grep, then confirm by reading the enclosing function | Resolution incomplete |
| A file has mostly top-level statements, config or template text | Sequential reading, in bounded ranges | No functions to outline |

# Using grep well

Grep is a first-class tool for the rows above. Keep output bounded, then convert each hit into its enclosing function and read that function. Technique: [targeted grep fallback](../strategies/targeted-grep-fallback.md).

# Related

- [Progressive context retrieval](./progressive-context-retrieval.md)
- [Limitations and fallbacks](../limitations/index.md)