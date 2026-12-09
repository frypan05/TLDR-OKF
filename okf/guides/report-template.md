---
type: Guide
title: Report template
description: The proportional output shape after investigating a task - evidence-cited, with unresolved edges listed.
tags: [guide, report]
timestamp: 2026-12-09T00:00:00Z
---

# Template

Keep it proportional: a one-function fix gets a few lines, not this whole form.

## Components and functions involved

`path::symbol` list, signature-level, with the role each plays.

## Execution flow (actual, from code)

Ordered path entry → effect, one line per function: receives / does / passes. Note dynamic points (callbacks, dispatch, DI) as such.

## Dependencies

Upstream (callers, implementers, tests) and downstream (callees, imports, config keys, external services). Each edge labelled `resolved`, `heuristic` or `unresolved`.

## Current behaviour and the issue/change required

What the code does today, cited by function and lines. Comment/doc discrepancies called out: "comment says X; code does Y — following the code."

## Recommended next steps

Smallest change per function, in buildable order. Unrelated problems noticed are listed, not fixed silently.

## Tests and validation

Tests found, tests to add/update, commands actually run and their results. Anything not verified is stated plainly.

# Related

- [Operating procedure](../workflows/operating-procedure.md)
- [Validating changes](../workflows/validating-changes.md)
