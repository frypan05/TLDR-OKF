---
type: Workflow
title: Operating procedure
description: The seven-stage procedure the skill runs, with a checklist and an exit condition for each stage.
tags: [workflow, procedure]
timestamp: 2026-12-09T00:00:00Z
---

# Stage 1: Understand the task

Identify the requested feature or defect, the expected behaviour, the relevant domain or module, potential entry points and the required scope of modification. Extract identifiers from the task text: function names, error messages, routes, flags. Do not scan the repository yet.

Exit: you can state the task in one sentence and list candidate starting symbols or strings.

# Stage 2: Discover project structure

Identify the root, languages and frameworks, application entry points, module boundaries, build configuration, test directories and existing agent instructions. Use lightweight metadata and folder listings. Detail: [initial repository discovery](./initial-repository-discovery.md).

Exit: you know where the relevant code probably lives and how tests are run.

# Stage 3: Discover functions

For the relevant files only: enumerate functions and methods, retrieve signatures, identify classes and interfaces, read imports and exports, note entry points, and relate symbols to each other. Prefer language-server or AST output over line search. Detail: [AST-based discovery](../strategies/ast-based-function-discovery.md).

Exit: an outline of the relevant files and a shortlist of target functions.

# Stage 4: Trace dependencies

For each relevant function: callers, callees, imported modules, dependencies in other folders, relevant tests, the execution path. Expand into another module only when a dependency or task requirement justifies it. Detail: [tracing execution flow](./tracing-execution-flow.md).

Exit: an ordered path from entry point to the code that matters, with unresolved edges listed.

# Stage 5: Inspect implementations

Read only the relevant function bodies and supporting implementations. Priority: executable code, signatures and types, API contracts, invariants and security assumptions, configuration and tests, then documentation. Note every comment that conflicts with code. See [source-of-truth verification](../concepts/source-of-truth-verification.md).

Exit: you can explain each step of the path from code you have read.

# Stage 6: Establish project understanding

Before modifying code, determine how the feature works now, which functions participate, how data moves, which external dependencies are involved, which modules may be affected, which tests validate the behaviour and what must change. Produce a concise, evidence-based explanation and next steps using the [report template](../guides/report-template.md).

Exit: a short report whose every claim cites inspected code.

# Stage 7: Implement and verify

Modify the smallest appropriate scope. Validate the directly affected functions, related callers and callees, relevant tests, potential regressions and cross-module behaviour. Update the understanding if new dependencies appear. Detail: [validating changes](./validating-changes.md).

Exit: tests pass or failures are explained, and the report reflects what is now true.