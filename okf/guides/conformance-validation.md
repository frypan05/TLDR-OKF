---
type: Guide
title: Conformance validation
description: How this bundle satisfies OKF v0.3 and how to check it with the bundled validator.
tags: [guide, okf, validation]
timestamp: 2026-12-09T00:00:00Z
---

# Rules this bundle follows (OKF v0.3)

1. Every concept `.md` has parseable YAML frontmatter with a non-empty `type`, plus recommended `title`, `description`, `tags`, `timestamp` (RFC 3339).
2. `index.md` / `log.md` are reserved filenames. Root `index.md` declares `okf_version: "0.3"` with bundle `title`/`description`/`license`; subfolder indexes carry no frontmatter. `log.md` groups entries under `## YYYY-MM-DD`, most recent first.
3. Links are standard Markdown, relative to the containing file (v0.3 resolution rule). No wiki-links.
4. `README.md` is an auxiliary human-facing file, not a concept: under v0.3 a file without frontmatter/`type` is simply not a concept, so it may sit in the bundle. `SKILL.md` carries `type` and is validated as a concept, since agent hosts treat it as the entry point.
5. One concept per file, no duplicated instruction across files — depth lives in the linked concept, `SKILL.md` stays the short operational summary.

# Run the validator

```
bash scripts/validate.sh okf
```

Exit 0 = conformant. It additionally enforces this bundle's own bar beyond the OKF minimum: no empty files, no broken relative links, ISO dates in `log.md`. Broken links are tolerated by OKF consumers in general; here they are errors so the shipped bundle stays navigable.

# External check

The bundle can also be checked with any OKF v0.3 validator. The three conformance questions are exactly: frontmatter parses, `type` non-empty, reserved files well-formed.

# Citations

[1] [OKF Quickstart](https://okf.md/quickstart/)
[2] [OKF Specification](https://okf.md/spec/)

# Related

- [Bundle index](../index.md)
