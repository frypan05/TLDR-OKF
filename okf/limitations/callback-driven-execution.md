---
type: Limitation
title: Callback-driven execution
description: When control flows through registered callbacks, events and observers, trace registration sites and the emitter, not just call edges.
tags: [limitations, callbacks, events]
timestamp: 2026-12-09T00:00:00Z
---

# Problem

A function is invoked because something registered it — an event emitter, a route table, `addEventListener`, a scheduler, a lifecycle hook — not because another function calls it by name. Caller search comes back empty while the code clearly runs.

# What to do

1. Grep for registration patterns and the function/its name as a value: `register`, `on(`, `subscribe`, route decorators, lifecycle annotations.
2. Read the registration site to learn the trigger (which event, which route, which schedule).
3. Read the emitter/dispatcher body to learn payload, ordering and error handling.
4. In the trace, write the edge as `triggered by <registration at path::function>`, not as a call edge.

# Related

- [Tracing execution flow](../workflows/tracing-execution-flow.md)
- [Reflection](./reflection.md)
