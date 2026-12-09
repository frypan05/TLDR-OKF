---
type: Workflow
title: Debugging a defect
description: Go from a symptom to the faulty function using the code path, not guesses from comments.
tags: [workflow, debugging]
timestamp: 2026-12-09T00:00:00Z
---

# Steps

1. Capture the symptom precisely: error text, stack trace, wrong output, failing test, input that triggers it, expected result.
2. Anchor in code. A stack trace gives symbols: start from the innermost application frame. An error message gives a string: grep it, then take the enclosing function. A wrong value gives a data path: find where the value is produced.
3. Read the anchor function body, comments hidden.
4. Walk backward along callers until you reach where the bad input or state originates, and forward along callees where the symptom could be produced.
5. At each function, ask: what does this code do with the failing input? Evaluate branches by their conditions, not by the comments describing them.
6. Form a hypothesis tied to specific lines. Test it by reading adjacent logic, by an existing test, or by a minimal reproduction if you may run code.
7. Check for the same defect pattern in sibling functions found through [callers and callees](../strategies/caller-callee-resolution.md).
8. Propose the smallest fix, then follow [validating changes](./validating-changes.md).

# Common traps

- Trusting a comment that says an input is validated. Find the validation in code.
- Fixing the symptom site when the bad value is created upstream.
- Missing a second caller that passes different arguments.
- Dynamic call paths where a static trace stops: see [callback-driven execution](../limitations/callback-driven-execution.md).

# Related

- [Source-of-truth verification](../concepts/source-of-truth-verification.md)