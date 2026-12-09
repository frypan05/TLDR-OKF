---
type: Limitation
title: Reflection
description: Code that looks up functions, methods or fields by string name at runtime defeats symbol resolution.
tags: [limitations, reflection]
timestamp: 2026-12-09T00:00:00Z
---

# Problem

`getattr`, `Class.forName`, `eval`, string-based dispatch tables and similar mechanisms reference code by data, not by symbol. No outline or call hierarchy will connect them.

# What to do

1. Grep for the reflective mechanism and for the target name as a string — this is the expected use of [targeted grep](../strategies/targeted-grep-fallback.md).
2. Find where the string is produced (config, user input, convention like `handler_{name}`) and enumerate the possible values if the domain is closed.
3. Read each candidate function by name once enumerated.
4. Mark the edge `unresolved (reflection)` and list the strings searched.

# Related

- [Dynamic dispatch](./dynamic-dispatch.md)
- [Runtime-generated functions](./runtime-generated-functions.md)
