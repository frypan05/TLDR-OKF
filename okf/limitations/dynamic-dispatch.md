---
type: Limitation
title: Dynamic dispatch
description: Virtual calls, interface dispatch and plugin registries hide the runtime target from static reading.
tags: [limitations, dispatch]
timestamp: 2026-12-09T00:00:00Z
---

# Problem

A call site names a method on a base type or interface. Which implementation runs depends on the runtime object, so the callee edge has a set of possible targets, not one.

# What to do

1. List every implementer/override via [class and interface discovery](../strategies/class-and-interface-discovery.md).
2. Narrow by construction sites: where objects of each implementer are created and passed to this call site.
3. If a factory/registry picks the implementation (config key, plugin scan), grep the key and read the registry in code.
4. Report the remaining candidate set explicitly. "One of {A, B}, chosen by config `impl`" is a correct, useful answer; guessing one is not.

# Fallback evidence

Tests that pin the behaviour, configuration values in deployment files, and logs/traces if supplied. None of these upgrade a guess into a resolved edge unless they show the actual binding.

# Related

- [Dependency injection](./dependency-injection.md)
- [Incomplete semantic references](./incomplete-semantic-references.md)
