---
type: Workflow
title: Understanding an unfamiliar project
description: Build a working model of a new codebase by walking outward from its entry points through signatures and call edges.
tags: [workflow, onboarding]
timestamp: 2026-12-09T00:00:00Z
---

# Steps

1. Run [initial repository discovery](./initial-repository-discovery.md).
2. Outline each entry-point file. Read signatures, not bodies.
3. Read the body of each top-level entry function, usually short, and list what it calls.
4. For each callee, decide from its signature and location whether it is plumbing (logging, config) or domain logic. Follow domain logic.
5. Outline one module per domain concept and note its public surface: exported functions, classes and interfaces.
6. Read the imports of those files to map module-to-module dependencies, including edges that cross folders.
7. Find tests for the module and read their names. Test names list behaviours.
8. Write the model: modules, their responsibilities, the main flows, the data types that move between them.

# Depth control

Stop when the model answers the user's question. A full-project map is rarely required. If the user asked for an overview, stop at module responsibilities and one end-to-end flow.

# Evidence rule

State a module's responsibility from what its exported functions do, not from its folder name or README. Mark anything inferred from naming as inferred.

# Related

- [Dependency-driven exploration](../concepts/dependency-driven-exploration.md)
- [Tracing execution flow](./tracing-execution-flow.md)