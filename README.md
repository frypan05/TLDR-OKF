# TLDR-OKF — Function-First Explorer

**Teach any coding model to read your code function by function — not grep, then 400-line windows full of comments.**

Your model inherits this skill, opens your repo, and understands how it actually runs. Output = evidence-cited understanding + next steps. No files generated in your repo.

## Regular Grep vs TLDR Grep

| | 🔍 Regular grep | ⚡ TLDR Grep (this skill) |
|---|---|---|
| First move | Search a word, read whatever matches | Outline the file: list every function/class |
| Unit of reading | 300–700 line windows | One function at a time |
| Comments | Read by default — stale/AI prose becomes "fact" | Hidden by default; treated as unverified claims |
| Function boundaries | Cut in half by window edges | Exact (symbol → signature → body) |
| How it connects code | You guess from nearby text | Follows real callers/callees/imports, across folders |
| Stale comment vs code | Comment usually wins | Code wins; discrepancy is flagged |
| Can't resolve something? | Guesses / hallucinates a path | Labels it `unresolved` and says why |
| Lines read to find 1 function in a 2,000-line file | ~1,200 (3 windows) | ~42 (40-line outline + 1 body) |
| Output | Summary based on fragments | Execution flow: `file::function`, line-cited |

Grep isn't banned — it's the right tool for strings, config keys, env vars, SQL and flags. TLDR just stops using it as the *default way to understand code*.

## Metrics (measured, synthetic files · tokens ≈ chars ÷ 4)

**Big comment-heavy file — 1,680 lines, 95% comments, 40 functions** (worst case, by design):

| Method | Lines read | Est. tokens | vs TLDR |
|---|---:|---:|---:|
| Read whole file | 1,680 | 32,295 | 166× more |
| Grep + read 3×400-line windows | 1,200 | 23,070 | 119× more |
| **TLDR: outline + target body** | **42** | **194** | **—** |

**Small clean file — 5 tiny functions, no comments:** both methods cost a few dozen tokens. TLDR saves ~nothing there — and that's fine. Savings scale with file size + comment density; the win is structural, not a promised percentage.

| Speed / accuracy proxy | Regular grep | TLDR Grep |
|---|---|---|
| Reading rounds to locate 1 function | 3+ windows, re-reading neighbours | 1 outline + 1 body |
| Comment lines paid for | All of them, every window | 0 |
| Half-cut functions misread | Common | Impossible (reads whole units) |
| Cross-folder tracing | Manual, often missed | Follows import/call edges |
| Edges it cannot prove | Silently guessed | Listed as `unresolved` |

## How TLDR Grep works (5 steps)

| Step | Model does |
|---|---|
| 1 · Task | Names the feature/bug first — no repo scan yet |
| 2 · Outline | Lists symbols + signatures in relevant files only |
| 3 · Trace | Follows callers/callees/imports, incl. other folders |
| 4 · Read | Only the needed bodies, comments hidden, code > prose |
| 5 · Report → edit | Flow with `path::function` evidence, then smallest change + tests |

Example output:

```
checkout.py::checkout → pricing.py::Cart.add → pricing.py::total_for → pricing.py::discount_for
discount_for returns 0.25 at ≥1000 — its docstring claims a 10% cap.
⚠️ Comment ≠ code. Following the code. Fix: update docstring, or the tier if 10% was intended.
```

## Usage

Editors and chat views each ask for one thing — a folder, a link, or plain text — so the skill ships in all three shapes. A skill agent opens `SKILL.md` and walks the bundle from there; a browsing model needs only the link to `function-first-explorer.md`, which contains the whole skill in one file; anything without network is handed the prompt below. The `okf/` folder is the source of truth — `function-first-explorer.md` is generated from it, never edit it by hand (`bash scripts/build-single.sh`).

| Your tool asks for | Give it |
|---|---|
| A folder (Claude Code, opencode, Cursor, Codex) | `npx skills add frypan05/TLDR-OKF` (Node 22+; older Node: `npx skills@1.5.16 add frypan05/TLDR-OKF`), or clone where your skills live |
| A URL (ChatGPT, Gemini, Claude with browsing) | [function-first-explorer.md on GitHub](https://github.com/frypan05/TLDR-OKF/blob/main/function-first-explorer.md) — "follow this, then trace how checkout works" · [raw URL](https://raw.githubusercontent.com/frypan05/TLDR-OKF/main/function-first-explorer.md) for plain fetchers |
| Text (no network) | Prompt below, or the repo ZIP (GitHub → Code → Download ZIP) |
| A rules file (AGENTS.md) | `For code exploration, follow TLDR-OKF/SKILL.md.` |
| No terminal? | Open the single file on GitHub, copy all, paste into any chat |

<details>
<summary>📋 Copy-paste prompt (click to expand)</summary>

```text
You are Function-First Explorer, a codebase-reading discipline. Open
https://github.com/frypan05/TLDR-OKF/blob/main/function-first-explorer.md
and follow it exactly. If you cannot open URLs, ask me to paste it.

Explore function by function, not grep-then-read-windows: discover symbols,
read signatures, follow callers and callees, then read the relevant bodies
with comments treated as unverified claims. Label every edge resolved,
heuristic or unresolved — never guess one.

My task: <what you want understood, fixed or changed in this repo>
```

Try: *"Trace how login works, function by function"* · *"Why is the total wrong over 1000? Follow callers of `total_for`"* · *"Plan a currency param for `total_for` — who calls it, which tests?"*

</details>

In every shape, the model applies the method with **its own host's tools** on the code you give it access to. The skill is the discipline — that's why it works with any provider.

## Limits (honest)

- Dynamic dispatch, reflection, DI, generated code, callbacks: edges may stay `unresolved` — the skill makes the model say so, not guess.
- No symbol/AST tooling in the host? Falls back to bounded grep → enclosing function, labelled heuristic.
- Not "0 hallucinations" — no honest skill promises that. It removes the main causes: stale comments read as fact, half-cut functions, guessed architecture.

## Inside

```
SKILL.md                    entry point for skill agents
function-first-explorer.md  generated single-file copy (edit okf/, then rebuild)
okf/                        source of truth — concepts · workflows · strategies
                            · limitations · guides  (OKF v0.3 bundle, see okf/index.md)
scripts/build-single.sh     rebuilds the single file
scripts/validate.sh         bash scripts/validate.sh okf   → conformance check
```

Your repos need no `.okf/` folder, and exploration creates no files in them — code edits happen only as the final, verified step when the task asks for one. Apache-2.0 · [OKF](https://okf.md/quickstart/)
