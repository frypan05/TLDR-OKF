# Core Concepts

* [Function-first exploration](./function-first-exploration.md) - The function, method or class is the unit of reading; arbitrary line windows are not.
* [Progressive context retrieval](./progressive-context-retrieval.md) - Retrieve in layers from cheap metadata to full source; descend only when a question is open.
* [Symbol-aware navigation](./symbol-aware-navigation.md) - Navigate by symbol identity instead of matching text.
* [Dependency-driven exploration](./dependency-driven-exploration.md) - Decide what to read next by following dependency edges within a stated budget.
* [Context efficiency](./context-efficiency.md) - Spend context on evidence that answers the task; correctness first, no token targets.
* [Implementation-first reasoning](./implementation-first-reasoning.md) - Derive behaviour from executable code first; consult prose afterwards.
* [Source-of-truth verification](./source-of-truth-verification.md) - Check every claim against the code; report discrepancies, follow the code.
* [Retrieval method selection](./retrieval-method-selection.md) - Decision table: symbol tools vs AST outlines vs grep vs sequential reading.
