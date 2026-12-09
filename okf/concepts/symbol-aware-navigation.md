---
type: Principle
title: Symbol-aware navigation
description: Navigate by symbol identity (definitions, references, qualified names) instead of by matching text.
tags: [core, navigation, symbols]
timestamp: 2026-12-09T00:00:00Z
---

# Idea

A symbol is a named program entity with a definition and references. Text search finds characters; symbol navigation finds the entity. The two disagree whenever a name appears in a comment, a string, a different module or an overload.

# Operations to prefer

| Question | Symbol operation | Language Server request |
|----------|------------------|-------------------------|
| What is in this file? | Document symbols | `textDocument/documentSymbol` |
| Where is X defined? | Go to definition | `textDocument/definition` |
| Who uses X? | Find references | `textDocument/references` |
| Who calls X? | Incoming calls | `callHierarchy/incomingCalls` |
| What does X call? | Outgoing calls | `callHierarchy/outgoingCalls` |
| Where is X by name, repository-wide? | Workspace symbol | `workspace/symbol` |

If the host exposes none of these, use [AST-based discovery](../strategies/ast-based-function-discovery.md).

# Identity rules

- Use qualified names (`Charger.charge`, `Server.Handle`) when several symbols share a short name.
- Record the file with every symbol: `path::qualified.name`.
- A name match is a candidate until imports or the language server confirm it.
- Overloads, same-named methods on unrelated classes and re-exports each need a check.

# Failure signal

Many hits for a short name, or zero hits for a symbol you can see defined, means the resolution is incomplete. See [incomplete semantic references](../limitations/incomplete-semantic-references.md).

# Related

- [Caller and callee resolution](../strategies/caller-callee-resolution.md)
- [Class and interface discovery](../strategies/class-and-interface-discovery.md)