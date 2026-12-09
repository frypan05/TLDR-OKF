---
type: Workflow
title: Validating changes
description: Verify an edit against affected functions, callers, callees, tests and cross-module behaviour, then refresh the understanding.
tags: [workflow, validation, testing]
timestamp: 2026-12-09T00:00:00Z
---

# Checklist

1. Re-read each edited function in full after the edit.
2. Re-run the caller search for every function whose signature or contract changed. Fix each caller.
3. Re-check callees: did the change alter what they receive?
4. Run the tests found during exploration, then the nearest wider suite. Use the command found in repository discovery. If you cannot run tests, say so and list what should be run.
5. Check cross-module behaviour: other folders that import the changed module.
6. Look for regressions along unresolved edges: dynamic dispatch, callbacks, reflection.
7. Compare the result with the expected behaviour from stage 1 of the [operating procedure](./operating-procedure.md).

# Refresh the understanding

If the edit exposed a dependency you had not seen, add it to the trace and revisit the plan. Report the correction.

# Reporting

State what was run and its result. Never write that tests pass without having run them. Note anything not verified.

# Related

- [Source-of-truth verification](../concepts/source-of-truth-verification.md)