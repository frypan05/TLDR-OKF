---
type: Strategy
title: Comment and documentation filtering
description: Read executable code without paying for prose; restore comments on demand and keep comments the toolchain executes.
tags: [strategy, comments, tokens]
timestamp: 2026-12-09T00:00:00Z
---

# Default: comments hidden

Bodies are read through [AST-based discovery](./ast-based-function-discovery.md), with comments and docstrings hidden by default (your host's symbol/body tools, or reading the function with comment-aware tooling). This removes the largest source of stale-claim hallucination and wasted context in comment-heavy files: banners, commented-out code, and earlier AI-generated explanations riding along in every window.

# Always keep toolchain-readable comments

These are executed or read by tools, so they are behaviour, not prose:

- Linter/type directives: `noqa`, `type: ignore`, `nolint`, `pylint:`, `eslint-`, `@ts-ignore`
- Compiler/build directives: `#pragma`, `go:generate`, build tags, `fmt:` markers
- Security suppressions: `nosec` and equivalents
- Doctests/examples embedded in docstrings, when tests run them

Keep these even when comments are hidden; dropping a directive changes behaviour.

# Restore on demand

Use `--with-comments` when: intent/history is the question, a comment asserts an invariant you must check against code, or a discrepancy needs quoting. When prose and code disagree, follow the code and report the discrepancy — see [source-of-truth verification](../concepts/source-of-truth-verification.md).

# Honest limits

Heuristic stripping for non-Python languages is approximate: comment markers inside strings can confuse it. Treat boundaries as leads and confirm visually. See [languages without AST tooling](../limitations/languages-without-ast-tooling.md).

# Related

- [Implementation-first reasoning](../concepts/implementation-first-reasoning.md)
- [Context deduplication](./context-deduplication.md)
