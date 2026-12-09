---
type: Workflow
title: Investigating a feature
description: Locate and understand the functions that implement a named feature.
tags: [workflow, feature]
timestamp: 2026-12-09T00:00:00Z
---

# Steps

1. Turn the feature into identifiers: likely function and class names, route paths, UI strings, flag names, table names.
2. Find anchors. Use symbol search for names. Use [targeted grep](../strategies/targeted-grep-fallback.md) for strings, routes and flags.
3. Convert every anchor to its enclosing function. Outline the files that contain them.
4. Pick the entry function: where the feature begins (handler, command, event consumer, public API function).
5. Trace forward through callees and backward through callers until the path covers input to effect. See [tracing execution flow](./tracing-execution-flow.md).
6. Collect the data types that cross function boundaries. Read their definitions.
7. Find the tests that exercise the entry function and its callees.
8. Summarise: participating functions in order, data flow, external dependencies, current behaviour, gaps.

# Checks

- Did you find every entry point? Search for other callers of the main function, and for the same route or flag in other places.
- Does the behaviour depend on configuration or flags? Grep their keys.
- Is any step dynamic? Mark it per [limitations](../limitations/index.md).

# Output

The feature section of the [report template](../guides/report-template.md).