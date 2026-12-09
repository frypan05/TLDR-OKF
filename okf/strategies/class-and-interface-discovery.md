---
type: Strategy
title: Class and interface discovery
description: Find the class/interface a function belongs to, its implementers and overrides, before reasoning about which code runs.
tags: [strategy, classes, interfaces]
timestamp: 2026-12-09T00:00:00Z
---

# Steps

1. From the outline, note the owning class/interface and the method's signature.
2. List superclasses/interfaces from the class declaration.
3. Find implementers/subclasses: outline candidate files, or search references to the type name, then confirm each declares the method.
4. For the task's call site, determine which implementation actually runs: static type, constructor/factory used, DI binding, or override farthest down the hierarchy. If it cannot be determined statically, mark unresolved — see [dependency injection](../limitations/dependency-injection.md) and [dynamic dispatch](../limitations/dynamic-dispatch.md).
5. Read the overriding body's signature first; read its body only if it is on the path.

# Qualified names

Namespaces are qualified (`Cart.add`). A types-only outline — classes and signatures without bodies — is usually enough to map a hierarchy.

# Overrides that matter

A base method saying "validate then delegate" and an override skipping validation is exactly the class of bug this step exists to catch. Compare signatures across the hierarchy before trusting any one body.

# Related

- [Function signature inspection](./function-signature-inspection.md)
- [Caller and callee resolution](./caller-callee-resolution.md)
