# Limitations and Fallbacks

Where static, function-first reading stops being enough — and what to do instead. Every unresolved edge found during exploration should be reported under one of these headings.

* [Dynamic dispatch](./dynamic-dispatch.md) - The runtime target is chosen by object type, registry or config.
* [Reflection](./reflection.md) - Code looked up by string name at runtime.
* [Dependency injection](./dependency-injection.md) - The implementation is wired in a composition root elsewhere.
* [Runtime-generated functions](./runtime-generated-functions.md) - Codegen, macros, proxies: the body may not exist as source.
* [Callback-driven execution](./callback-driven-execution.md) - Entry via registration (events, routes, hooks), not call sites.
* [Languages without AST tooling](./languages-without-ast-tooling.md) - Heuristic outlines as labelled leads, confirmed by reading.
* [Incomplete semantic references](./incomplete-semantic-references.md) - Resolution returned nothing, everything, or the wrong thing.
