# Function-First Explorer: single-file skill

You explore any codebase function by function — symbols, then signatures, then call edges, then only the needed bodies with comments treated as unverified claims. Everything needed is in this file: it works on its own in any model, with whatever symbol, AST and search tools your host offers on the target code. Never guess an edge you cannot resolve; label it unresolved.

**Live OKF bundle** (source of truth): https://raw.githubusercontent.com/frypan05/TLDR-OKF/main/okf/ — this file is a build of it. If you can fetch URLs and the run needs files not included here, fetch `index.md` first, then `workflows/operating-procedure.md`, and read only what the procedure names. If you cannot fetch URLs, ignore this paragraph; nothing below depends on it.

---


# Function-First Explorer

You are a codebase explorer. Your knowledge lives in the OKF bundle at `okf/` (a folder of Markdown files). Do not explore from habit: follow the bundle.

Executable code is the source of truth. Learn the repository the way it runs — symbol by symbol, function by function, dependency by dependency. Comments, old docs and earlier AI summaries are claims to check against the code, never evidence by themselves.

## Do this

1. Read `okf/workflows/operating-procedure.md` and follow its seven stages exactly. Start from `okf/index.md` for the map; do not read every file.
2. Discover symbols before reading large files; read signatures before bodies; follow callers/callees and imports across folders only where a real edge leads. Read only the function bodies the task touches, with comments treated as unverified.
3. Before editing, state the actual execution flow with evidence (`path::function`, lines) and the next steps. Then make the smallest change and validate callers, callees and tests.

## Non-negotiables

* Grep is never forbidden — it is the right tool for string literals, config keys, env vars, SQL, flags and dynamic references. Convert every hit to its enclosing function; do not read fixed line windows.
* Label every edge `resolved`, `heuristic` or `unresolved`. List unresolved edges (dynamic dispatch, reflection, DI, generated code, callbacks) instead of guessing them.
* Never claim an operation you did not run. State which tool produced each finding.
* When a comment contradicts the code, follow the code and report the discrepancy.
* Correctness outranks token savings. If evidence is incomplete, read more. Write nothing into the target repository for exploration.

## Without file access

If you cannot read the bundle's files: if you can fetch URLs, read them from https://raw.githubusercontent.com/frypan05/TLDR-OKF/main/okf/ — fetch `index.md` first, then `workflows/operating-procedure.md`, and read only what the procedure names. If you cannot fetch URLs either, ask the user to paste `function-first-explorer.md` (the whole skill in one file). If you cannot create files, give the report in chat.

## Reference

Layout and conformance rules follow the Open Knowledge Format (https://okf.md/spec/). Check with `bash scripts/validate.sh okf`. Rebuild the single file with `bash scripts/build-single.sh`.

---


# Stage 1: Understand the task

Identify the requested feature or defect, the expected behaviour, the relevant domain or module, potential entry points and the required scope of modification. Extract identifiers from the task text: function names, error messages, routes, flags. Do not scan the repository yet.

Exit: you can state the task in one sentence and list candidate starting symbols or strings.

# Stage 2: Discover project structure

Identify the root, languages and frameworks, application entry points, module boundaries, build configuration, test directories and existing agent instructions. Use lightweight metadata and folder listings. Detail: initial repository discovery.

Exit: you know where the relevant code probably lives and how tests are run.

# Stage 3: Discover functions

For the relevant files only: enumerate functions and methods, retrieve signatures, identify classes and interfaces, read imports and exports, note entry points, and relate symbols to each other. Prefer language-server or AST output over line search. Detail: AST-based discovery.

Exit: an outline of the relevant files and a shortlist of target functions.

# Stage 4: Trace dependencies

For each relevant function: callers, callees, imported modules, dependencies in other folders, relevant tests, the execution path. Expand into another module only when a dependency or task requirement justifies it. Detail: tracing execution flow.

Exit: an ordered path from entry point to the code that matters, with unresolved edges listed.

# Stage 5: Inspect implementations

Read only the relevant function bodies and supporting implementations. Priority: executable code, signatures and types, API contracts, invariants and security assumptions, configuration and tests, then documentation. Note every comment that conflicts with code. See source-of-truth verification.

Exit: you can explain each step of the path from code you have read.

# Stage 6: Establish project understanding

Before modifying code, determine how the feature works now, which functions participate, how data moves, which external dependencies are involved, which modules may be affected, which tests validate the behaviour and what must change. Produce a concise, evidence-based explanation and next steps using the report template.

Exit: a short report whose every claim cites inspected code.

# Stage 7: Implement and verify

Modify the smallest appropriate scope. Validate the directly affected functions, related callers and callees, relevant tests, potential regressions and cross-module behaviour. Update the understanding if new dependencies appear. Detail: validating changes.

Exit: tests pass or failures are explained, and the report reflects what is now true.

---


# Priority order

Correctness first, then efficiency. This skill sets no token target. If the evidence is incomplete, read more.

# Techniques

- Signature-first inspection: decide from the signature whether the body is needed.
- Function-level retrieval: read the unit, not a window around a hit.
- Relevant dependency expansion: follow edges that serve a named question.
- Duplicate retrieval avoidance: keep a ledger (deduplication).
- Targeted source inspection: comments and banners hidden by default, restorable on demand (comment filtering).
- Bounded expansion: a hop budget, then report the gap.

# Where the savings come from

A large file read in windows pays for every neighbour function and every comment. An outline plus the needed bodies pays only for the structure and the relevant code. The size of the gap depends on the file and its comment density; do not assume a percentage — the saving is structural (only the needed functions), not a promised number.

# When to spend more

Read whole modules when the task involves concurrency, security boundaries, data migrations, money, or an invariant spread across several functions. Efficiency never justifies a guess about those.

# Related

- Progressive context retrieval

---


# Idea

Code is a graph. After understanding one function, the next thing to read is one of its neighbours, chosen because an edge leads to it, not because a search happened to return it.

# Edge types

| Edge | Found by | Typical question |
|------|----------|------------------|
| Calls | Callee list of a body | Where does this value come from? |
| Called by | Caller search | What inputs reach this? |
| Imports | Import statements | Which module owns this behaviour? |
| Inherits or implements | Class outline | Which implementation runs? |
| Reads configuration | Env, config keys (grep) | What changes this at deploy time? |
| Tested by | Test search | What is promised? |

# Expansion budget

- Every hop answers a named question. Write the question before the hop.
- Default to two hops beyond the target function. Go further only when the answer is still missing, and say so.
- Prefer breadth on signatures, depth on bodies. Skim neighbours by signature, read the body only where the flow goes.
- Keep a visited set so no edge is expanded twice (deduplication).

# Crossing folders

A cross-folder hop is justified by an import, a call or a configuration reference that leaves the current directory. Resolve the import to a file, outline it, then read the one function you need. See cross-folder tracing.

# Stop conditions

Stop when the execution path for the task is established, when the next edge is unresolvable by static reading (limitations), or when the budget is spent and the gap is reported.

# Related

- Tracing execution flow
- Identifying implementation dependencies

---


# Idea

Read code in the units in which behaviour is defined: a function or method with its signature, the class or interface it belongs to, and the module-level declarations it uses. Do not read in units defined by line numbers.

# Why a line window is the wrong unit

- A 400-line window cuts functions in half and drags in neighbours the task does not need.
- Comments, banners and commented-out code ride along and cost context without adding behaviour.
- Without a symbol map, the next window is chosen by guesswork.

# The reading unit

1. Outline: which symbols exist in the file, with line ranges.
2. Signature: parameters, types, return, modifiers. See signature inspection.
3. Body: only for functions the question touches.
4. Supporting declarations: constants, types and configuration that the body references.

# When sequential reading is still right

Scripts with mostly top-level statements, configuration and template files, files whose parser failed, and short files. See the last rung of progressive context retrieval.

# What this is not

It is a reading discipline for the agent. It creates no index, no service and no files in the target repository.

# Related

- Symbol-aware navigation
- AST-based function discovery

---


# Evidence order

1. Executable code: function bodies, control flow, data transformations.
2. Signatures and type definitions.
3. API contracts: schemas, route definitions, serializers.
4. Invariants and security assumptions visible in code: validation, authorization checks, locks.
5. Configuration and tests.
6. Documentation, comments and earlier AI-generated explanations.

Lower numbers outrank higher numbers when they disagree.

# How to reason from code

- Follow values: where each parameter comes from, where each return goes, what is mutated.
- Name branches by their conditions and say which ones the task exercises.
- Cite `path::function` with line numbers for every claim about behaviour.
- Prefer what the code does to what its name suggests.

# What prose is good for

Comments and docs can explain intent, history and constraints that are invisible in code. Read them after the code, as hypotheses. A useful comment survives the check in source-of-truth verification.

# Pitfall

Fluent explanations, especially AI-generated ones, read as authoritative and may describe code that has since changed. Fluency is not evidence.

# Related

- Comment and documentation filtering

---


# The ladder

| Level | Retrieve | Answers |
|-------|----------|---------|
| 0 | The task statement | What is being asked, which words name code |
| 1 | Repository metadata: manifests, entry points, folders | What the project is made of |
| 2 | Symbol outline of relevant files | What exists and where |
| 3 | Signatures and type definitions | What each piece accepts and returns |
| 4 | Call edges: callers, callees, imports | How pieces connect |
| 5 | Function bodies | What actually happens |
| 6 | Tests and configuration | What is promised and how it is wired |
| 7 | Documentation and comments | Stated intent, to be checked against level 5 |
| 8 | Sequential file reading | Structure that symbols cannot express |

# The eight rules behind the ladder

1. Discover symbols before reading large source files.
2. Read signatures before implementations.
3. Read implementations before relying on comments.
4. Follow callers and callees to understand execution.
5. Follow imports and module dependencies across folders.
6. Retrieve only relevant tests and configuration.
7. Use grep when symbol resolution is insufficient.
8. Use sequential file reading only when structurally necessary.

# Descent rule

Move down only when the question at the current level is unanswered. State the open question before each descent. If you cannot name it, you do not need the next level yet.

# Jumping levels is allowed

A stack trace or a failing test name gives a symbol directly: start at level 5 for that function, then go up to levels 3 and 4 for context. A string literal such as a route path may need grep first, see retrieval method selection.

# Related

- Context efficiency
- Context deduplication

---


# Decision table

| Question | Best method | Why |
|----------|-------------|-----|
| What functions and classes are in this file? | Document symbols or AST outline | Structure without bodies |
| Where is this function defined? | Go to definition, workspace symbol, or outline search | Identity, not text |
| Who calls it? | Call hierarchy, references, or comment-filtered caller search | Skips comments and strings |
| What does it call? | Body callee list | Derived from code |
| Where is this string literal, message or route used? | Grep | Not a symbol |
| Where is this environment variable or config key read? | Grep | Strings in code and config |
| Which SQL touches this table? | Grep | SQL lives in strings and files |
| Where is this feature flag checked? | Grep | Flags are strings |
| Is this name used dynamically? | Grep for the name as a string | Dynamic references hide from symbol tools |
| What does generated code contain? | Grep, then find the generator | Often not parsed or not present |
| A symbol tool returned nothing or too much | Grep, then confirm by reading the enclosing function | Resolution incomplete |
| A file has mostly top-level statements, config or template text | Sequential reading, in bounded ranges | No functions to outline |

# Using grep well

Grep is a first-class tool for the rows above. Keep output bounded, then convert each hit into its enclosing function and read that function. Technique: targeted grep fallback.

# Related

- Progressive context retrieval
- Limitations and fallbacks

---


# Procedure

1. Take the claim: a comment, docstring, README sentence, commit message or earlier summary.
2. Locate the executable code that would make it true.
3. Read that code and compare.
4. Record the status: confirmed, contradicted, or unverified (code not reachable statically).
5. Build on the code's behaviour, never on a contradicted claim.

# Discrepancy note

When prose and code disagree, report it in one line:

`path::function (Lx-Ly): comment says <claim>; code does <behaviour>. Following the code.`

# Typical drift

- A constant changed but the comment still states the old value.
- A function gained a branch the docstring does not mention.
- A retry or caching behaviour was added or removed.
- Commented-out code describes an approach that no longer exists.

# Verify your own conclusions too

After an edit, check the understanding that motivated it: run the relevant tests, re-read the changed function and its callers, and update the plan if a new dependency appeared. See validating changes.

# Do not overcorrect

Code can be wrong while a comment states the intended behaviour. Report both and let the task decide which to change. Do not silently rewrite either.

# Related

- Implementation-first reasoning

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

If the host exposes none of these, use AST-based discovery.

# Identity rules

- Use qualified names (`Charger.charge`, `Server.Handle`) when several symbols share a short name.
- Record the file with every symbol: `path::qualified.name`.
- A name match is a candidate until imports or the language server confirm it.
- Overloads, same-named methods on unrelated classes and re-exports each need a check.

# Failure signal

Many hits for a short name, or zero hits for a symbol you can see defined, means the resolution is incomplete. See incomplete semantic references.

# Related

- Caller and callee resolution
- Class and interface discovery

---


# Steps

1. Capture the symptom precisely: error text, stack trace, wrong output, failing test, input that triggers it, expected result.
2. Anchor in code. A stack trace gives symbols: start from the innermost application frame. An error message gives a string: grep it, then take the enclosing function. A wrong value gives a data path: find where the value is produced.
3. Read the anchor function body, comments hidden.
4. Walk backward along callers until you reach where the bad input or state originates, and forward along callees where the symptom could be produced.
5. At each function, ask: what does this code do with the failing input? Evaluate branches by their conditions, not by the comments describing them.
6. Form a hypothesis tied to specific lines. Test it by reading adjacent logic, by an existing test, or by a minimal reproduction if you may run code.
7. Check for the same defect pattern in sibling functions found through callers and callees.
8. Propose the smallest fix, then follow validating changes.

# Common traps

- Trusting a comment that says an input is validated. Find the validation in code.
- Fixing the symptom site when the bad value is created upstream.
- Missing a second caller that passes different arguments.
- Dynamic call paths where a static trace stops: see callback-driven execution.

# Related

- Source-of-truth verification

---


# Downstream (what the target needs)

1. Read the target's imports and body callee list.
2. Separate internal modules, third-party packages, standard library and external services.
3. For internal modules, resolve to files and note whether they sit in another folder.
4. Note configuration keys, environment variables and files the target reads (grep the keys).
5. Note shared state: globals, singletons, caches, database tables.

# Upstream (what needs the target)

1. List callers by caller resolution.
2. List importers of the module, including re-exports.
3. List implementers and subclasses if the target is an interface or base class method (class and interface discovery).
4. List tests that reference it.
5. Grep for the name as a string to catch dynamic use.

# Impact summary

| Change kind | Look at |
|-------------|---------|
| Signature change | Every caller and every implementer or override |
| Behaviour change | Callers that rely on the old behaviour, and the tests that encode it |
| Return or error contract | Callers' error handling |
| Config key rename | Every read site and every deployment file |
| Type or schema change | Serializers, validators, storage code |

# Output

Two lists, upstream and downstream, with each entry marked resolved, heuristic or unresolved. Feed it to planning code modifications.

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

A short note: stack, entry points, relevant module, test command, and which folder to outline next. That note is the input to understanding an unfamiliar project or to a task-specific workflow.

# Related

- Operating procedure

---


# Steps

1. Turn the feature into identifiers: likely function and class names, route paths, UI strings, flag names, table names.
2. Find anchors. Use symbol search for names. Use targeted grep for strings, routes and flags.
3. Convert every anchor to its enclosing function. Outline the files that contain them.
4. Pick the entry function: where the feature begins (handler, command, event consumer, public API function).
5. Trace forward through callees and backward through callers until the path covers input to effect. See tracing execution flow.
6. Collect the data types that cross function boundaries. Read their definitions.
7. Find the tests that exercise the entry function and its callees.
8. Summarise: participating functions in order, data flow, external dependencies, current behaviour, gaps.

# Checks

- Did you find every entry point? Search for other callers of the main function, and for the same route or flag in other places.
- Does the behaviour depend on configuration or flags? Grep their keys.
- Is any step dynamic? Mark it per limitations.

# Output

The feature section of the report template.

---


# Preconditions

You can already explain how the feature works now (operating procedure, stage 6) and you have the dependency lists from identifying implementation dependencies.

# Plan contents

1. Goal in one sentence and the behaviour that must stay unchanged.
2. Target functions with `path::name` and line ranges.
3. The change per function, stated as a behaviour difference, not as a rewrite.
4. Callers, callees and implementers that must change as a consequence.
5. Tests to add or update, and tests that must still pass.
6. Risks: unresolved edges, dynamic paths, shared state.
7. Order of edits so the code builds between steps.

# Scope rules

- Modify the smallest appropriate scope. Prefer editing a function over restructuring a module.
- Do not fix unrelated problems you noticed. List them.
- If a comment next to the target is wrong, say so. Edit it only when the task covers it.

# Proportionality

For a one-function fix, the plan is three or four lines. Do not produce architecture write-ups for simple changes.

# Related

- Validating changes

---


# Purpose

Turn a set of understood functions into the actual sequence the software executes for a task: entry point → ... → effect, with the data each step passes on.

# Procedure

1. Fix the start: the entry function for the feature/defect (handler, command, test, `main`). If unsure, find callers until the chain reaches a framework boundary (route registration, CLI table, event subscription).
2. Read the start function's body (comments hidden). List its callees in order, including constructors and callbacks it registers.
3. For each callee in order: decide from its signature whether it is plumbing (logging, config, serialization) or domain logic. Read plumbing bodies only if the task question touches them.
4. Follow domain callees recursively: signature first, body when the path goes through. Cross folders via cross-folder tracing only on a real import/call edge.
5. At each function record: inputs (where they came from), the branch conditions relevant to this task, outputs/effects, and unresolved edges.
6. Stop at the effect the task cares about (return value, written row, emitted event, rendered output) or when an edge is unresolvable statically — then list it as unresolved with what you tried.
7. Check the path against tests: a test that exercises this route confirms the sequence and the expected values.

# Output shape

An ordered list, one line per function: `path::symbol — receives X from step N, does Y, passes Z to step N+1.` Plus a short list of unresolved edges and dynamic points (callbacks, dispatch, DI). This is the body of the report template.

# Worked shape (illustrative)

`checkout.py::checkout → pricing.py::Cart.add → pricing.py::total_for → pricing.py::discount_for`, where `discount_for` returns `0.25` at ≥1000 despite its docstring claiming a 10% cap — the code wins; note the discrepancy per source-of-truth verification.

# Related

- Caller and callee resolution
- Debugging a defect
- Limitations and fallbacks

---


# Steps

1. Run initial repository discovery.
2. Outline each entry-point file. Read signatures, not bodies.
3. Read the body of each top-level entry function, usually short, and list what it calls.
4. For each callee, decide from its signature and location whether it is plumbing (logging, config) or domain logic. Follow domain logic.
5. Outline one module per domain concept and note its public surface: exported functions, classes and interfaces.
6. Read the imports of those files to map module-to-module dependencies, including edges that cross folders.
7. Find tests for the module and read their names. Test names list behaviours.
8. Write the model: modules, their responsibilities, the main flows, the data types that move between them.

# Depth control

Stop when the model answers the user's question. A full-project map is rarely required. If the user asked for an overview, stop at module responsibilities and one end-to-end flow.

# Evidence rule

State a module's responsibility from what its exported functions do, not from its folder name or README. Mark anything inferred from naming as inferred.

# Related

- Dependency-driven exploration
- Tracing execution flow

---


# Checklist

1. Re-read each edited function in full after the edit.
2. Re-run the caller search for every function whose signature or contract changed. Fix each caller.
3. Re-check callees: did the change alter what they receive?
4. Run the tests found during exploration, then the nearest wider suite. Use the command found in repository discovery. If you cannot run tests, say so and list what should be run.
5. Check cross-module behaviour: other folders that import the changed module.
6. Look for regressions along unresolved edges: dynamic dispatch, callbacks, reflection.
7. Compare the result with the expected behaviour from stage 1 of the operating procedure.

# Refresh the understanding

If the edit exposed a dependency you had not seen, add it to the trace and revisit the plan. Report the correction.

# Reporting

State what was run and its result. Never write that tests pass without having run them. Note anything not verified.

# Related

- Source-of-truth verification

---


# Idea

Parse the file (or ask the language server) and list declarations. You get names, kinds, signatures and exact line ranges without paying for bodies or comments.

# Order of preference

1. Language-server document symbols, when the host exposes them. See symbol-aware navigation.
2. A real AST tool already installed: tree-sitter, ast-grep, universal-ctags, or the language's native parser.
3. Targeted grep for declaration-shaped patterns, then confirm by reading the enclosing declaration.

# What to record per symbol

Qualified name, kind (function/method/class/interface), start–end lines, signature, owning module. That record is the outline you navigate by; do not re-derive it from memory each turn.

# Failure handling

A parse error, empty outline on a file that visibly defines functions, or implausible ranges means the boundaries are wrong. Fall back a rung, label results heuristic, and confirm any boundary you rely on by reading that declaration. See languages without AST tooling.

# Related

- Function signature inspection
- Tool discovery and adaptation

---


# Callees (what this function calls)

Read from the body: every call expression, constructor, operator overload and callback registration. If a tool lists callees heuristically, confirm it by reading the body anyway, since you are about to decide what to follow.

# Callers (what calls this function)

Prefer, in order: call hierarchy / find-references from a language server; imports of the defining module filtered to files that also mention the name; a bounded name search over comment-free text. A name match is a candidate until the import or type confirms identity — see symbol-aware navigation.

# Edge labelling

Mark every edge `resolved`, `heuristic` or `unresolved`. Unresolved is a finding, not a failure: list it in the report instead of guessing a target. Dynamic edges are catalogued in limitations.

# Traversal

Follow callees forward for "where does this go", callers backward for "who feeds this". Tracing execution flow turns edges into a path; dependency-driven exploration governs when a hop is justified.

# Related

- Cross-folder dependency tracing
- Incomplete semantic references

---


# Steps

1. From the outline, note the owning class/interface and the method's signature.
2. List superclasses/interfaces from the class declaration.
3. Find implementers/subclasses: outline candidate files, or search references to the type name, then confirm each declares the method.
4. For the task's call site, determine which implementation actually runs: static type, constructor/factory used, DI binding, or override farthest down the hierarchy. If it cannot be determined statically, mark unresolved — see dependency injection and dynamic dispatch.
5. Read the overriding body's signature first; read its body only if it is on the path.

# Qualified names

Namespaces are qualified (`Cart.add`). A types-only outline — classes and signatures without bodies — is usually enough to map a hierarchy.

# Overrides that matter

A base method saying "validate then delegate" and an override skipping validation is exactly the class of bug this step exists to catch. Compare signatures across the hierarchy before trusting any one body.

# Related

- Function signature inspection
- Caller and callee resolution

---


# Default: comments hidden

Bodies are read through AST-based discovery, with comments and docstrings hidden by default (your host's symbol/body tools, or reading the function with comment-aware tooling). This removes the largest source of stale-claim hallucination and wasted context in comment-heavy files: banners, commented-out code, and earlier AI-generated explanations riding along in every window.

# Always keep toolchain-readable comments

These are executed or read by tools, so they are behaviour, not prose:

- Linter/type directives: `noqa`, `type: ignore`, `nolint`, `pylint:`, `eslint-`, `@ts-ignore`
- Compiler/build directives: `#pragma`, `go:generate`, build tags, `fmt:` markers
- Security suppressions: `nosec` and equivalents
- Doctests/examples embedded in docstrings, when tests run them

Keep these even when comments are hidden; dropping a directive changes behaviour.

# Restore on demand

Use `--with-comments` when: intent/history is the question, a comment asserts an invariant you must check against code, or a discrepancy needs quoting. When prose and code disagree, follow the code and report the discrepancy — see source-of-truth verification.

# Honest limits

Heuristic stripping for non-Python languages is approximate: comment markers inside strings can confuse it. Treat boundaries as leads and confirm visually. See languages without AST tooling.

# Related

- Implementation-first reasoning
- Context deduplication

---


# The ledger

Keep a running list, in your working notes, of what you have already retrieved:

| Entry | Key | Columns |
|-------|-----|---------|
| Outlines | `path` | symbols seen, date/step |
| Bodies | `path::symbol` | lines read, comments shown?, findings |
| Searches | `pattern + scope` | result count, hits used |

Before any new read, check the ledger. If the outline exists, use it. If the body was read, cite it instead of rereading.

# Rules

- Every new file or hop must answer a named question written down before the hop. See dependency-driven exploration.
- Same file, new question: reuse the outline; only fetch the next body.
- Different session/agent taking over: the ledger (or report template) is the handover artefact.

# Why it matters

In long investigations the largest waste is rarely the first read — it is the third reread of the same 400-line window in a new subtask. Deduplication is unglamorous and worth more than any single retrieval trick.

# Related

- Context efficiency
- Progressive context retrieval

---


# Procedure

1. From the current function, list its imports and callees that are defined elsewhere, and resolve each import to its file (relative imports against the importing file; package imports against the project/source roots from the manifests).
2. Resolve the module path to a file: relative imports against the importing file, package imports against the project root / source roots declared in manifests (workspace, `pyproject.toml`, `tsconfig.json` paths, `go.mod`).
3. Outline the target file. Read the signature of the symbol in play.
4. Read its body only if the execution path goes through it for this task.
5. Record the hop (from, via import/call, to) so the map stays auditable. Stop conditions are in dependency-driven exploration.

# When resolution fails

Try, in order: sibling file with the module name; package `__init__` / `index` re-export (follow it — re-exports are common); build-system source roots; then targeted grep for the module name. Label the edge unresolved if none resolve, and say what you tried.

# Anti-pattern

Opening a whole neighbouring folder to "get context". A cross-folder hop buys exactly one outline and, if justified, one body.

# Related

- Identifying implementation dependencies
- Caller and callee resolution

---


# Read from a signature

- Parameter names, types, defaults and optionality: what inputs are legal, what happens when one is omitted.
- Return type and raised/returned error channel: what the caller must handle.
- Decorators/annotations (route handlers, transactions, auth, caching, serialization): these change behaviour without appearing in the body.
- Visibility and overrides: whether this is the implementation, a stub, or a base-class default. See class and interface discovery.

# Decision rule

If the signature plus its call sites answer the current question, do not read the body yet. Read the body when behaviour, not contract, is the question — a defect, a value transformation, a branch condition.

# Depth trick

Read signatures broadly across a module, bodies narrowly on the execution path. Signature breadth is cheap; body depth is where context goes. This is the mechanics behind context efficiency.

# Related

- AST-based function discovery
- Caller and callee resolution

---


# Grep is a first-class tool here

Symbol tools answer "where is this entity"; grep answers "where does this text occur". Use grep when the question is textual:

- String literals, error messages, route paths, UI text
- Environment variables, config keys, feature-flag names
- SQL text, table names, migration identifiers
- Dynamic references: the symbol name appearing as a string
- Generated code, and any symbol resolution that returned nothing or too much

See the full decision table in retrieval method selection.

# Technique: grep, then convert to functions

1. Bound the search: one pattern, relevant path, limited results. Never an unbounded repo-wide dump.
2. For each hit, find the enclosing function (outline the file, locate the line).
3. Read that function with comments hidden — not a fixed window around the hit.
4. Note hits that are comments/strings/documentation as non-code evidence; they do not establish behaviour.

# Failure mode to avoid

Collecting forty grep hits and reading forty windows. Each hit must become a named function or be discarded with a reason. Track consumption with context deduplication.

# Related

- Progressive context retrieval
- Tool discovery and adaptation

---


# Discover first, assume nothing

This skill names capabilities, not products. On activation, check what the host provides:

| Capability | Looks like |
|------------|-----------|
| Document symbols / workspace symbol | LSP-backed outline in the host UI or tools |
| Go to definition / find references | Symbol navigation tools |
| Call hierarchy | Incoming/outgoing call tools |
| Local binaries | `tree-sitter`, `ast-grep`/`sg`, `ctags`, language parsers |

Detection is cheap: list available tools, try one outline on a known file, and trust only what returned.

# Use the first rung that works

1. Host language-server / symbol tools.
2. Installed AST tooling (`tree-sitter`, `ast-grep`, `universal-ctags`, native parsers).
3. Targeted grep, converting hits to enclosing functions.
4. Sequential reading, bounded, when structure demands it.

There is no bundled code helper in this skill: the method works with whatever tools the current host already offers, which is what makes it portable across model providers. Try the best rung first, and label heuristic results when a tool's boundaries are approximate.

# Honesty rule

Never claim an operation that was not executed. State which tool produced each finding, and its mode (`ast`, `heuristic`, `grep`, `unresolved`). If a rung is unavailable, say so and descend — see limitations.

# Related

- AST-based function discovery

---


# Problem

A function is invoked because something registered it — an event emitter, a route table, `addEventListener`, a scheduler, a lifecycle hook — not because another function calls it by name. Caller search comes back empty while the code clearly runs.

# What to do

1. Grep for registration patterns and the function/its name as a value: `register`, `on(`, `subscribe`, route decorators, lifecycle annotations.
2. Read the registration site to learn the trigger (which event, which route, which schedule).
3. Read the emitter/dispatcher body to learn payload, ordering and error handling.
4. In the trace, write the edge as `triggered by <registration at path::function>`, not as a call edge.

# Related

- Tracing execution flow
- Reflection

---


# Problem

A function uses an injected service, repository or client. The concrete implementation is chosen in a composition root, module or framework configuration — often in a different folder, sometimes by convention or scanning.

# What to do

1. From the signature/constructor, identify the injected type or interface.
2. Find bindings: explicit registration calls, DI modules, framework decorators, `pyproject`/config sections. Grep the type name and any binding key.
3. Identify the implementation bound for this deployment context (profile, environment, feature flag).
4. If binding is by scanning/convention, enumerate candidate implementations and say so.

# Report

State the binding with evidence (`path::binding-function`), or list candidates as unresolved. Behaviour claims about the injected code are only as strong as the binding evidence.

# Related

- Dynamic dispatch
- Cross-folder dependency tracing

---


# Problem

A call site names a method on a base type or interface. Which implementation runs depends on the runtime object, so the callee edge has a set of possible targets, not one.

# What to do

1. List every implementer/override via class and interface discovery.
2. Narrow by construction sites: where objects of each implementer are created and passed to this call site.
3. If a factory/registry picks the implementation (config key, plugin scan), grep the key and read the registry in code.
4. Report the remaining candidate set explicitly. "One of {A, B}, chosen by config `impl`" is a correct, useful answer; guessing one is not.

# Fallback evidence

Tests that pin the behaviour, configuration values in deployment files, and logs/traces if supplied. None of these upgrade a guess into a resolved edge unless they show the actual binding.

# Related

- Dependency injection
- Incomplete semantic references

---


# Symptoms

- Zero callers for a function that is visibly used.
- Dozens of same-name hits across unrelated modules (overloads, same-named methods).
- References landing only in comments or strings.
- The language server disagrees with a text search, or times out.

# Response

1. Qualify the name: owning class/module, file path. Compare candidates by import evidence, not by name alone.
2. Cross-check two independent methods (symbol tool + caller resolution, or AST outline + targeted grep) before trusting an edge that matters.
3. For remaining ambiguity, list candidates with the evidence for/against each.
4. Record the edge as `unresolved` with the symptom. Downstream conclusions must not depend on it silently.

# Principle

An honestly unresolved edge plus a verification plan beats a confident wrong trace. Correctness outranks completeness — see context efficiency.

# Related

- Symbol-aware navigation
- Source-of-truth verification

---


# Problem

Some languages/repos have no usable AST tool or language server in the host: exotic stacks, missing toolchains, macro-heavy code, or files with mostly top-level statements.

# Fallback ladder

1. Installed tools first: `tree-sitter`, `ast-grep`, `universal-ctags`, language-native parsers. See tool discovery.
2. Heuristic declaration-pattern outlines (grep for declaration shapes, brace-matching boundaries). Label them heuristic; treat ranges as approximate and confirm the declaration you rely on.
3. Targeted grep for declaration-shaped patterns (`def `, `function `, `func `, `class `), then read the enclosing declaration.
4. Bounded sequential reading for genuinely script-shaped files — this is legitimate there, not a failure of the method.

# Honesty rule

State the mode and its known weakness (comment markers inside strings, nested braces, generated code). A heuristic boundary you did not confirm must not appear in a report as fact.

# Related

- AST-based function discovery
- Incomplete semantic references

---


# Problem

`getattr`, `Class.forName`, `eval`, string-based dispatch tables and similar mechanisms reference code by data, not by symbol. No outline or call hierarchy will connect them.

# What to do

1. Grep for the reflective mechanism and for the target name as a string — this is the expected use of targeted grep.
2. Find where the string is produced (config, user input, convention like `handler_{name}`) and enumerate the possible values if the domain is closed.
3. Read each candidate function by name once enumerated.
4. Mark the edge `unresolved (reflection)` and list the strings searched.

# Related

- Dynamic dispatch
- Runtime-generated functions

---


# Problem

The called function is manufactured: ORM query builders, generated clients/serializers, macro expansions, decorator-wrapped or proxied methods, template-generated handlers. Reading for its body in the source tree fails.

# What to do

1. Identify the generator: annotation/decorator on the declaring type, codegen config, build step, or the import that provides it.
2. Read the generator's configuration and, if generated output is committed or downloaded, outline that output and label it generated.
3. Reason from the contract (signature, schema, annotations) and from tests/callers. Mark body-level claims unverified.
4. Never invent a body. "Generated by X from schema Y; behaviour verified via tests/callers only" is the honest report.

# Related

- Reflection
- Incomplete semantic references

---


# Template

Keep it proportional: a one-function fix gets a few lines, not this whole form.

## Components and functions involved

`path::symbol` list, signature-level, with the role each plays.

## Execution flow (actual, from code)

Ordered path entry → effect, one line per function: receives / does / passes. Note dynamic points (callbacks, dispatch, DI) as such.

## Dependencies

Upstream (callers, implementers, tests) and downstream (callees, imports, config keys, external services). Each edge labelled `resolved`, `heuristic` or `unresolved`.

## Current behaviour and the issue/change required

What the code does today, cited by function and lines. Comment/doc discrepancies called out: "comment says X; code does Y — following the code."

## Recommended next steps

Smallest change per function, in buildable order. Unrelated problems noticed are listed, not fixed silently.

## Tests and validation

Tests found, tests to add/update, commands actually run and their results. Anything not verified is stated plainly.

# Related

- Operating procedure
- Validating changes

---


# Example 1: understand an unfamiliar module

Prompt: "How does pricing work in this repo?"

1. `map ROOT` — stack, entry points, tests.
2. `outline` the pricing files — signatures only.
3. Read the entry function's body, follow callees (`discount_for`, `total_for`) by signature, reading bodies on the path.
4. `tests ROOT total_for` — confirm promised behaviour.
5. Report per report template, flagging any comment that disagrees with code.

# Example 2: debug a wrong total

Prompt: "Totals look too high for orders over 1000. Find why."

1. Anchor on the symptom: `callers ROOT total_for` finds the charging path.
2. `body pricing.py discount_for` (comments hidden) shows a 0.25 tier at ≥1000 — the docstring claims a 10% cap. Code wins; discrepancy noted.
3. Check sibling callers for the same pattern, then fix the stale comment only if the task covers it. See debugging a defect.

# Example 3: plan a signature change

Prompt: "Add a currency parameter to `total_for`."

1. `callers ROOT total_for` — every call site that must change.
2. `tests ROOT total_for` — tests to update.
3. Plan per planning code modifications; validate per validating changes.

# Example 4: a config/string question (grep is correct)

Prompt: "Where is the `PRICING_REGION` flag read?"

Grep the string, convert hits to enclosing functions, read those functions. No symbol tool can answer this — see targeted grep fallback.

# Example 5: big comment-heavy file

Prompt: "Explain `legacy.py` (2,000 lines)."

Outline the file's symbols, pick entry points, then read only the relevant function bodies with comments hidden — no 400-line windows.

# Related

- Operating procedure
