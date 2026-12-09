# Update Log

## 2026-12-09

* **Update**: Renamed the skill from Function-First Explorer to **TLDR-Grep** (`name: tldr-grep` in `SKILL.md`; display title TLDR-Grep everywhere). Renamed the generated single file `function-first-explorer.md` → `tldr-grep.md` and updated all references in README, guides, site and build script. Earlier entries below keep the old name as history.
* **Update**: Simplified to the standalone philosopher-OKF shape: tiny pointer `SKILL.md`, `okf/` bundle as source of truth, generated single file `function-first-explorer.md` rebuilt by pure-bash `scripts/build-single.sh`, bundle check by `scripts/validate.sh`. Removed the earlier Python helper, tests, evaluation guide and CI workflow — the skill is the inherited method, applied with the host model's own tools to the target code.
* **Update**: Moved the bundle under `okf/` as the single source of truth, mirroring the philosopher-OKF layout. Added the generated single-file copy `function-first-explorer.md` and rewrote the README Usage section into folder / URL / text shapes.
* **Update**: Completed the bundle. Restructured flat drafts into the `concepts/`, `workflows/`, `strategies/`, `limitations/` and `guides/` domains (each with a reserved `index.md`); wrote the missing strategy, limitation and guide concepts, including [tracing execution flow](./workflows/tracing-execution-flow.md).
* **Update**: Rewrote [README.md](../README.md) as the human-facing overview; declared `license` in the bundle root [index](./index.md).
* **Creation**: Initial bundle. Added the operational [SKILL.md](../SKILL.md), the human [README](../README.md) and this log.
* **Creation**: Added [core concepts](./concepts/index.md) covering function-first exploration, progressive retrieval, symbol navigation, dependency-driven exploration, context efficiency, implementation-first reasoning, source-of-truth verification and retrieval method selection.
* **Creation**: Added [exploration workflows](./workflows/index.md) from repository discovery to change validation.
* **Creation**: Added [technical strategies](./strategies/index.md).
* **Creation**: Added [limitations and fallbacks](./limitations/index.md) for dynamic dispatch, reflection, dependency injection, generated code, callbacks, languages without AST tooling and incomplete references.
* **Creation**: Added [guides](./guides/index.md) for installation, usage, reporting and conformance validation. Structure follows OKF v0.3 as described at https://okf.md/spec/.