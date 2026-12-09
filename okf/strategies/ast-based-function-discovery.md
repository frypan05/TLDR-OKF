---
type: Strategy
title: AST-based function discovery
description: Enumerate functions, methods, classes and signatures from a parsed tree instead of scanning lines.
tags: [strategy, ast, discovery]
timestamp: 2026-12-09T00:00:00Z
---

# Idea

Parse the file (or ask the language server) and list declarations. You get names, kinds, signatures and exact line ranges without paying for bodies or comments.

# Order of preference

1. Language-server document symbols, when the host exposes them. See [symbol-aware navigation](../concepts/symbol-aware-navigation.md).
2. A real AST tool already installed: tree-sitter, ast-grep, universal-ctags, or the language's native parser.
3. [Targeted grep](./targeted-grep-fallback.md) for declaration-shaped patterns, then confirm by reading the enclosing declaration.

# What to record per symbol

Qualified name, kind (function/method/class/interface), start–end lines, signature, owning module. That record is the outline you navigate by; do not re-derive it from memory each turn.

# Failure handling

A parse error, empty outline on a file that visibly defines functions, or implausible ranges means the boundaries are wrong. Fall back a rung, label results heuristic, and confirm any boundary you rely on by reading that declaration. See [languages without AST tooling](../limitations/languages-without-ast-tooling.md).

# Related

- [Function signature inspection](./function-signature-inspection.md)
- [Tool discovery and adaptation](./tool-discovery-and-adaptation.md)
