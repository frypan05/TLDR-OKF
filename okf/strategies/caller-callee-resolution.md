---
type: Strategy
title: Caller and callee resolution
description: Build the call edges around a function from bodies, references and imports - and label confidence honestly.
tags: [strategy, calls, graph]
timestamp: 2026-12-09T00:00:00Z
---

# Callees (what this function calls)

Read from the body: every call expression, constructor, operator overload and callback registration. If a tool lists callees heuristically, confirm it by reading the body anyway, since you are about to decide what to follow.

# Callers (what calls this function)

Prefer, in order: call hierarchy / find-references from a language server; imports of the defining module filtered to files that also mention the name; a bounded name search over comment-free text. A name match is a candidate until the import or type confirms identity — see [symbol-aware navigation](../concepts/symbol-aware-navigation.md).

# Edge labelling

Mark every edge `resolved`, `heuristic` or `unresolved`. Unresolved is a finding, not a failure: list it in the report instead of guessing a target. Dynamic edges are catalogued in [limitations](../limitations/index.md).

# Traversal

Follow callees forward for "where does this go", callers backward for "who feeds this". [Tracing execution flow](../workflows/tracing-execution-flow.md) turns edges into a path; [dependency-driven exploration](../concepts/dependency-driven-exploration.md) governs when a hop is justified.

# Related

- [Cross-folder dependency tracing](./cross-folder-dependency-tracing.md)
- [Incomplete semantic references](../limitations/incomplete-semantic-references.md)
