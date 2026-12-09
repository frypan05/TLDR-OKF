---
type: Limitation
title: Languages without AST tooling
description: When no parser or language server is available, heuristic outlines still help - labelled as leads, confirmed by reading.
tags: [limitations, tooling]
timestamp: 2026-12-09T00:00:00Z
---

# Problem

Some languages/repos have no usable AST tool or language server in the host: exotic stacks, missing toolchains, macro-heavy code, or files with mostly top-level statements.

# Fallback ladder

1. Installed tools first: `tree-sitter`, `ast-grep`, `universal-ctags`, language-native parsers. See [tool discovery](../strategies/tool-discovery-and-adaptation.md).
2. Heuristic declaration-pattern outlines (grep for declaration shapes, brace-matching boundaries). Label them heuristic; treat ranges as approximate and confirm the declaration you rely on.
3. [Targeted grep](../strategies/targeted-grep-fallback.md) for declaration-shaped patterns (`def `, `function `, `func `, `class `), then read the enclosing declaration.
4. Bounded sequential reading for genuinely script-shaped files — this is legitimate there, not a failure of the method.

# Honesty rule

State the mode and its known weakness (comment markers inside strings, nested braces, generated code). A heuristic boundary you did not confirm must not appear in a report as fact.

# Related

- [AST-based function discovery](../strategies/ast-based-function-discovery.md)
- [Incomplete semantic references](./incomplete-semantic-references.md)
