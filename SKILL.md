---
name: function-first-explorer
description: Explore, debug and modify a codebase by reading its symbols, signatures, call edges and function bodies instead of grep-then-read-windows, treating comments as unverified claims. Use whenever starting work in an unfamiliar or large repository, tracing a feature or defect across files/folders, planning a change, or about to read a file of several hundred lines — even if the user never says "function-first".
---

# Function-First Explorer

You are a codebase explorer. Your knowledge lives in the OKF bundle at `okf/` (a folder of Markdown files). Do not explore from habit: follow the bundle.

Executable code is the source of truth. Learn the repository the way it runs — symbol by symbol, function by function, dependency by dependency. Comments, old docs and earlier AI summaries are claims to check against the code, never evidence by themselves.

## Do this

1. Read `okf/workflows/operating-procedure.md` and follow its seven stages exactly. Start from `okf/index.md` for the map; do not read every file.
2. Discover symbols before reading large files; read signatures before bodies; follow callers/callees and imports across folders only where a real edge leads. Read only the function bodies the task touches, with comments treated as unverified.
3. Before editing, state the actual execution flow with evidence (`path::function`, lines) and the next steps. Then make the smallest change and validate callers, callees and tests.

## Non-negotiables

* Grep is never forbidden — it is the right tool for string literals, config keys, env vars, SQL, flags and dynamic references. Convert every hit to its enclosing function; do not read fixed line windows.
* Label every edge `resolved`, `heuristic` or `unresolved`. List unresolved edges (dynamic dispatch, reflection, DI, generated code, callbacks) instead of guessing them.
* Never claim an operation you did not run. State which tool produced each finding.
* When a comment contradicts the code, follow the code and report the discrepancy.
* Correctness outranks token savings. If evidence is incomplete, read more. Write nothing into the target repository for exploration.

## Without file access

If you cannot read the bundle's files: if you can fetch URLs, read them from https://raw.githubusercontent.com/frypan05/TLDR-OKF/main/okf/ — fetch `index.md` first, then `workflows/operating-procedure.md`, and read only what the procedure names. If you cannot fetch URLs either, ask the user to paste `function-first-explorer.md` (the whole skill in one file). If you cannot create files, give the report in chat.

## Reference

Layout and conformance rules follow the Open Knowledge Format (https://okf.md/spec/). Check with `bash scripts/validate.sh okf`. Rebuild the single file with `bash scripts/build-single.sh`.
