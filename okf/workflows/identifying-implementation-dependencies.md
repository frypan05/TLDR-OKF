---
type: Workflow
title: Identifying implementation dependencies
description: Determine what a function or module depends on and what depends on it, to bound the impact of a change.
tags: [workflow, dependencies, impact]
timestamp: 2026-12-09T00:00:00Z
---

# Downstream (what the target needs)

1. Read the target's imports and body callee list.
2. Separate internal modules, third-party packages, standard library and external services.
3. For internal modules, resolve to files and note whether they sit in another folder.
4. Note configuration keys, environment variables and files the target reads (grep the keys).
5. Note shared state: globals, singletons, caches, database tables.

# Upstream (what needs the target)

1. List callers by [caller resolution](../strategies/caller-callee-resolution.md).
2. List importers of the module, including re-exports.
3. List implementers and subclasses if the target is an interface or base class method ([class and interface discovery](../strategies/class-and-interface-discovery.md)).
4. List tests that reference it.
5. Grep for the name as a string to catch dynamic use.

# Impact summary

| Change kind | Look at |
|-------------|---------|
| Signature change | Every caller and every implementer or override |
| Behaviour change | Callers that rely on the old behaviour, and the tests that encode it |
| Return or error contract | Callers' error handling |
| Config key rename | Every read site and every deployment file |
| Type or schema change | Serializers, validators, storage code |

# Output

Two lists, upstream and downstream, with each entry marked resolved, heuristic or unresolved. Feed it to [planning code modifications](./planning-code-modifications.md).