---
type: Strategy
title: Tool discovery and adaptation
description: Discover which AST, LSP and symbol tools the current host and repo actually offer, then use the best available rung.
tags: [strategy, tools, portability]
timestamp: 2026-12-09T00:00:00Z
---

# Discover first, assume nothing

This skill names capabilities, not products. On activation, check what the host provides:

| Capability | Looks like |
|------------|-----------|
| Document symbols / workspace symbol | LSP-backed outline in the host UI or tools |
| Go to definition / find references | Symbol navigation tools |
| Call hierarchy | Incoming/outgoing call tools |
| Local binaries | `tree-sitter`, `ast-grep`/`sg`, `ctags`, language parsers |

Detection is cheap: list available tools, try one outline on a known file, and trust only what returned.

# Use the first rung that works

1. Host language-server / symbol tools.
2. Installed AST tooling (`tree-sitter`, `ast-grep`, `universal-ctags`, native parsers).
3. [Targeted grep](./targeted-grep-fallback.md), converting hits to enclosing functions.
4. Sequential reading, bounded, when structure demands it.

There is no bundled code helper in this skill: the method works with whatever tools the current host already offers, which is what makes it portable across model providers. Try the best rung first, and label heuristic results when a tool's boundaries are approximate.

# Honesty rule

Never claim an operation that was not executed. State which tool produced each finding, and its mode (`ast`, `heuristic`, `grep`, `unresolved`). If a rung is unavailable, say so and descend — see [limitations](../limitations/index.md).

# Related

- [AST-based function discovery](./ast-based-function-discovery.md)
