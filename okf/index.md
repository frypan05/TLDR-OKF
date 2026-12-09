---
okf_version: "0.3"
title: Function-First Explorer
description: A portable agent skill, written as an OKF bundle, that teaches coding agents to understand a repository through its functions, signatures and call edges instead of line-range reading and comments.
license: Apache-2.0
---

# Start here

* [SKILL.md](../SKILL.md) - Operational entry point for agent hosts: retrieval ladder, procedure, tool choice, rules
* [README.md](../README.md) - Human overview of the approach, installation pointer and what to expect

# Knowledge domains

* [Core concepts](./concepts/index.md) - Principles: function-first exploration, progressive retrieval, symbol navigation, dependency-driven expansion, efficiency, implementation-first reasoning, source-of-truth verification
* [Exploration workflows](./workflows/index.md) - Step-by-step procedures from first contact with a repository to validating a change
* [Technical strategies](./strategies/index.md) - AST discovery, signatures, caller and callee resolution, cross-folder tracing, comment filtering, grep fallback, deduplication
* [Limitations and fallbacks](./limitations/index.md) - Where static reading stops being enough and what to do instead
* [Guides](./guides/index.md) - Installation, usage examples, report template and OKF validation

# Maintainer scripts (outside the bundle)

* [scripts/build-single.sh](../scripts/build-single.sh) - Rebuilds the generated single-file copy `../function-first-explorer.md` from this bundle
* [scripts/validate.sh](../scripts/validate.sh) - Conformance check for this bundle (see [conformance validation](./guides/conformance-validation.md))

# History

* [log.md](./log.md) - Dated changes to this bundle