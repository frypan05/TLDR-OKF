---
type: Strategy
title: Cross-folder dependency tracing
description: Follow an import or call into another folder, outline only the target file, and read only the needed function there.
tags: [strategy, dependencies, folders]
timestamp: 2026-12-09T00:00:00Z
---

# Procedure

1. From the current function, list its imports and callees that are defined elsewhere, and resolve each import to its file (relative imports against the importing file; package imports against the project/source roots from the manifests).
2. Resolve the module path to a file: relative imports against the importing file, package imports against the project root / source roots declared in manifests (workspace, `pyproject.toml`, `tsconfig.json` paths, `go.mod`).
3. Outline the target file. Read the signature of the symbol in play.
4. Read its body only if the execution path goes through it for this task.
5. Record the hop (from, via import/call, to) so the map stays auditable. Stop conditions are in [dependency-driven exploration](../concepts/dependency-driven-exploration.md).

# When resolution fails

Try, in order: sibling file with the module name; package `__init__` / `index` re-export (follow it — re-exports are common); build-system source roots; then [targeted grep](./targeted-grep-fallback.md) for the module name. Label the edge unresolved if none resolve, and say what you tried.

# Anti-pattern

Opening a whole neighbouring folder to "get context". A cross-folder hop buys exactly one outline and, if justified, one body.

# Related

- [Identifying implementation dependencies](../workflows/identifying-implementation-dependencies.md)
- [Caller and callee resolution](./caller-callee-resolution.md)
