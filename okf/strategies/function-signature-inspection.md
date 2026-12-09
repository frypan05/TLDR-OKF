---
type: Strategy
title: Function signature inspection
description: Decide whether a body is needed from its signature, types, decorators and contract alone.
tags: [strategy, signatures]
timestamp: 2026-12-09T00:00:00Z
---

# Read from a signature

- Parameter names, types, defaults and optionality: what inputs are legal, what happens when one is omitted.
- Return type and raised/returned error channel: what the caller must handle.
- Decorators/annotations (route handlers, transactions, auth, caching, serialization): these change behaviour without appearing in the body.
- Visibility and overrides: whether this is the implementation, a stub, or a base-class default. See [class and interface discovery](./class-and-interface-discovery.md).

# Decision rule

If the signature plus its call sites answer the current question, do not read the body yet. Read the body when behaviour, not contract, is the question — a defect, a value transformation, a branch condition.

# Depth trick

Read signatures broadly across a module, bodies narrowly on the execution path. Signature breadth is cheap; body depth is where context goes. This is the mechanics behind [context efficiency](../concepts/context-efficiency.md).

# Related

- [AST-based function discovery](./ast-based-function-discovery.md)
- [Caller and callee resolution](./caller-callee-resolution.md)
