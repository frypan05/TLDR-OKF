---
type: Principle
title: Function-first exploration
description: The function, method or class is the unit of reading; arbitrary line windows are not.
tags: [core, exploration]
timestamp: 2026-12-09T00:00:00Z
---

# Idea

Read code in the units in which behaviour is defined: a function or method with its signature, the class or interface it belongs to, and the module-level declarations it uses. Do not read in units defined by line numbers.

# Why a line window is the wrong unit

- A 400-line window cuts functions in half and drags in neighbours the task does not need.
- Comments, banners and commented-out code ride along and cost context without adding behaviour.
- Without a symbol map, the next window is chosen by guesswork.

# The reading unit

1. Outline: which symbols exist in the file, with line ranges.
2. Signature: parameters, types, return, modifiers. See [signature inspection](../strategies/function-signature-inspection.md).
3. Body: only for functions the question touches.
4. Supporting declarations: constants, types and configuration that the body references.

# When sequential reading is still right

Scripts with mostly top-level statements, configuration and template files, files whose parser failed, and short files. See the last rung of [progressive context retrieval](./progressive-context-retrieval.md).

# What this is not

It is a reading discipline for the agent. It creates no index, no service and no files in the target repository.

# Related

- [Symbol-aware navigation](./symbol-aware-navigation.md)
- [AST-based function discovery](../strategies/ast-based-function-discovery.md)