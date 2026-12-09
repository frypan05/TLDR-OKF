# Technical Strategies

* [AST-based function discovery](./ast-based-function-discovery.md) - Enumerate declarations from a parsed tree instead of scanning lines.
* [Function signature inspection](./function-signature-inspection.md) - Decide from the signature whether the body is needed.
* [Caller and callee resolution](./caller-callee-resolution.md) - Build call edges and label confidence honestly.
* [Cross-folder dependency tracing](./cross-folder-dependency-tracing.md) - Follow an import into another folder; outline it, read one function.
* [Class and interface discovery](./class-and-interface-discovery.md) - Find implementers and overrides before reasoning about which code runs.
* [Comment and documentation filtering](./comment-and-documentation-filtering.md) - Read code without prose; keep toolchain directives; restore on demand.
* [Targeted grep fallback](./targeted-grep-fallback.md) - Bounded grep for strings/config, converted back to enclosing functions.
* [Context deduplication](./context-deduplication.md) - Read-ledger so nothing is fetched twice.
* [Tool discovery and adaptation](./tool-discovery-and-adaptation.md) - Discover available AST/LSP/symbol tools; use the best available rung.
