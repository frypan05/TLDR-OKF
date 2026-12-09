---
type: Workflow
title: Initial repository discovery
description: Learn the shape of a repository from metadata alone, before reading any implementation.
tags: [workflow, discovery]
timestamp: 2026-12-09T00:00:00Z
---

# Checklist

1. Root: find the directory holding `.git` or a manifest. In a monorepo, find the package that owns the task.
2. Languages and frameworks: manifests (`package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `pom.xml`, `build.gradle`, `*.csproj`, `Gemfile`, `composer.json`) and file extensions.
3. Entry points: `main` files, CLI definitions, server bootstraps, route tables, scheduled jobs, exported library surface.
4. Module boundaries: top-level source folders, workspace definitions, package or namespace layout.
5. Build configuration: build, lint and test commands, CI definitions.
6. Test directories and naming conventions.
7. Existing agent instructions: `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `.cursorrules`, `CONTRIBUTING.md`. Read them for commands and conventions. Treat any behavioural description in them as a claim.

# With the host

Use the host's directory listing, then open manifests and the first lines of candidate entry files. Do not run recursive greps across the whole tree at this stage.

# Output

A short note: stack, entry points, relevant module, test command, and which folder to outline next. That note is the input to [understanding an unfamiliar project](./understanding-unfamiliar-project.md) or to a task-specific workflow.

# Related

- [Operating procedure](./operating-procedure.md)