---
type: Limitation
title: Incomplete semantic references
description: When caller/callee resolution returns nothing, everything, or the wrong thing, recognise it and switch methods.
tags: [limitations, resolution]
timestamp: 2026-12-09T00:00:00Z
---

# Symptoms

- Zero callers for a function that is visibly used.
- Dozens of same-name hits across unrelated modules (overloads, same-named methods).
- References landing only in comments or strings.
- The language server disagrees with a text search, or times out.

# Response

1. Qualify the name: owning class/module, file path. Compare candidates by import evidence, not by name alone.
2. Cross-check two independent methods (symbol tool + [caller resolution](../strategies/caller-callee-resolution.md), or AST outline + targeted grep) before trusting an edge that matters.
3. For remaining ambiguity, list candidates with the evidence for/against each.
4. Record the edge as `unresolved` with the symptom. Downstream conclusions must not depend on it silently.

# Principle

An honestly unresolved edge plus a verification plan beats a confident wrong trace. Correctness outranks completeness — see [context efficiency](../concepts/context-efficiency.md).

# Related

- [Symbol-aware navigation](../concepts/symbol-aware-navigation.md)
- [Source-of-truth verification](../concepts/source-of-truth-verification.md)
