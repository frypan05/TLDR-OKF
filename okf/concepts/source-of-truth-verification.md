---
type: Principle
title: Source-of-truth verification
description: Check every claim about behaviour against the executable code, and report discrepancies instead of repeating the claim.
tags: [core, verification, comments]
timestamp: 2026-12-09T00:00:00Z
---

# Procedure

1. Take the claim: a comment, docstring, README sentence, commit message or earlier summary.
2. Locate the executable code that would make it true.
3. Read that code and compare.
4. Record the status: confirmed, contradicted, or unverified (code not reachable statically).
5. Build on the code's behaviour, never on a contradicted claim.

# Discrepancy note

When prose and code disagree, report it in one line:

`path::function (Lx-Ly): comment says <claim>; code does <behaviour>. Following the code.`

# Typical drift

- A constant changed but the comment still states the old value.
- A function gained a branch the docstring does not mention.
- A retry or caching behaviour was added or removed.
- Commented-out code describes an approach that no longer exists.

# Verify your own conclusions too

After an edit, check the understanding that motivated it: run the relevant tests, re-read the changed function and its callers, and update the plan if a new dependency appeared. See [validating changes](../workflows/validating-changes.md).

# Do not overcorrect

Code can be wrong while a comment states the intended behaviour. Report both and let the task decide which to change. Do not silently rewrite either.

# Related

- [Implementation-first reasoning](./implementation-first-reasoning.md)