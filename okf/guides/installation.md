---
type: Guide
title: Installation
description: Install this skill as a folder, a URL or plain text - the okf/ bundle is the source of truth and the single file is generated from it.
tags: [guide, install]
timestamp: 2026-12-09T00:00:00Z
---

# Three shapes, one source

Editors and chat views each ask for one thing — a folder, a link, or plain text — so the skill ships in all three shapes. A skill agent opens `SKILL.md` and walks the bundle from there; a browsing model needs only the link to `function-first-explorer.md`, which contains the whole skill in one file and does the rest on its own; anything without network is handed the prompt in the README Usage section. The `okf/` folder is the source of truth: `function-first-explorer.md` is a generated single-file copy — never edit it by hand (`bash scripts/build-single.sh` rebuilds it).

The skill is a method, not a program: in every shape the model applies it with whatever symbol, AST and search tools its own host offers on the target code. There is no bundled helper to install.

# Folder shape (coding agents)

`npx skills add frypan05/TLDR-OKF` per your host's installer (its docs govern exact flags and install location), or clone/copy this repository into your host's skills directory. Root `SKILL.md` is the entry point hosts expect; `okf/` holds the knowledge bundle it links to.

# URL shape (browsing models)

Point the model at `https://github.com/frypan05/TLDR-OKF/blob/main/function-first-explorer.md` (or the `raw.githubusercontent.com` URL for plain fetchers) and tell it to follow the file, then give the task. The model still needs read access to your code through its host (pasted files, a connected workspace, or an agent host) — the URL carries the skill, not your repository.

# Text shape (no network)

Paste the prompt from the README, or paste the whole `function-first-explorer.md`. Same method, same honesty rules.

# What installation does not do

- It does not modify any target repository, and the skill must not write into repos it explores.
- It does not require `.okf/` in your projects. OKF structures this skill (`okf/`); your code stays untouched.
- It does not require any MCP server, database, or network access (folder shape).

# Rebuilding the single file

Maintainers: edit `okf/` (or `SKILL.md`), run `bash scripts/validate.sh okf`, then `bash scripts/build-single.sh`, and commit the regenerated file with your change.

# Related

- [Usage examples](./usage-examples.md)
- [Conformance validation](./conformance-validation.md)
- [Tool discovery and adaptation](../strategies/tool-discovery-and-adaptation.md)
