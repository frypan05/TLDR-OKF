---
type: Guide
title: Usage examples
description: Short worked prompts and the retrieval sequence the skill produces for common tasks.
tags: [guide, examples]
timestamp: 2026-12-09T00:00:00Z
---

# Example 1: understand an unfamiliar module

Prompt: "How does pricing work in this repo?"

1. `map ROOT` — stack, entry points, tests.
2. `outline` the pricing files — signatures only.
3. Read the entry function's body, follow callees (`discount_for`, `total_for`) by signature, reading bodies on the path.
4. `tests ROOT total_for` — confirm promised behaviour.
5. Report per [report template](./report-template.md), flagging any comment that disagrees with code.

# Example 2: debug a wrong total

Prompt: "Totals look too high for orders over 1000. Find why."

1. Anchor on the symptom: `callers ROOT total_for` finds the charging path.
2. `body pricing.py discount_for` (comments hidden) shows a 0.25 tier at ≥1000 — the docstring claims a 10% cap. Code wins; discrepancy noted.
3. Check sibling callers for the same pattern, then fix the stale comment only if the task covers it. See [debugging a defect](../workflows/debugging-a-defect.md).

# Example 3: plan a signature change

Prompt: "Add a currency parameter to `total_for`."

1. `callers ROOT total_for` — every call site that must change.
2. `tests ROOT total_for` — tests to update.
3. Plan per [planning code modifications](../workflows/planning-code-modifications.md); validate per [validating changes](../workflows/validating-changes.md).

# Example 4: a config/string question (grep is correct)

Prompt: "Where is the `PRICING_REGION` flag read?"

Grep the string, convert hits to enclosing functions, read those functions. No symbol tool can answer this — see [targeted grep fallback](../strategies/targeted-grep-fallback.md).

# Example 5: big comment-heavy file

Prompt: "Explain `legacy.py` (2,000 lines)."

Outline the file's symbols, pick entry points, then read only the relevant function bodies with comments hidden — no 400-line windows.

# Related

- [Operating procedure](../workflows/operating-procedure.md)
