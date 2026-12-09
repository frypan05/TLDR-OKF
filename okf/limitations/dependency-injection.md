---
type: Limitation
title: Dependency injection
description: Injected collaborators are wired outside the call site; find the binding/composition root to know which implementation runs.
tags: [limitations, di]
timestamp: 2026-12-09T00:00:00Z
---

# Problem

A function uses an injected service, repository or client. The concrete implementation is chosen in a composition root, module or framework configuration — often in a different folder, sometimes by convention or scanning.

# What to do

1. From the signature/constructor, identify the injected type or interface.
2. Find bindings: explicit registration calls, DI modules, framework decorators, `pyproject`/config sections. Grep the type name and any binding key.
3. Identify the implementation bound for this deployment context (profile, environment, feature flag).
4. If binding is by scanning/convention, enumerate candidate implementations and say so.

# Report

State the binding with evidence (`path::binding-function`), or list candidates as unresolved. Behaviour claims about the injected code are only as strong as the binding evidence.

# Related

- [Dynamic dispatch](./dynamic-dispatch.md)
- [Cross-folder dependency tracing](../strategies/cross-folder-dependency-tracing.md)
