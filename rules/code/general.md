---
shortDescription: Universal coding conventions for all languages and every agent.
scope: coding
version: 1.0.0
lastUpdated: 2026-12-13
---

## Statement

### KISS

When choosing between a clever solution and a simple one, you MUST choose simple. The simplest solution that fully solves the problem is correct — not "good enough." Complexity is a liability, not a feature. If a solution requires the reader to understand a design pattern, an algorithm, or a non-obvious language feature, a simpler alternative exists and should be preferred.

### DRY

Each piece of knowledge or behavior MUST have a single, unambiguous representation. When two code paths do the same thing, they share a function, a variable, or a constant — even if they differ by one line. If a change to one block requires an identical change to another, the duplication is a bug waiting to happen.

Do not extract a single-use block merely to claim reuse. Extract it when it names a distinct transformation or responsibility, following Method Granularity below.

### Single Responsibility Principle

One responsibility means one acceptance criterion — one reason the code changes — not one operation. Validating and transforming raw input into a value object is one criterion (the input contract); it MUST stay together at any length. Querying and rendering, arranging and reporting change for independent reasons; they are two responsibilities and MUST split. When in doubt, ask: would these two operations change independently? If yes, split. If no, keep together.

Splitting is not free — every split scatters context the reader must reassemble at the call site. Extract only when the extraction names a distinct criterion.

The function name is the first signal. A conjunction (`recordAndStartContainer`) forces the question: would the two verbs change independently? If yes, the function MUST be split and the caller sequences the parts — call-site convenience never justifies a compound name. If no, the work MUST stay together under one verb that names the whole criterion (`loadConfig`, not `parseAndValidateConfig`). A condition (`deleteContainerDbRecordsIfCreated`) is a decision for the caller — the condition MUST move to the call site, or disappear when the operation is safe to repeat. A recognized idiom (`upsert`) is one action. After the split, rename until each name reads as one concrete action.

### Method Granularity

Size is a thermometer, not a verdict. A function under roughly ten lines is likely a wrapper — inline it unless it holds a translation the caller should not know. Past one hundred lines, hunt for a split — and take only the seams where a distinct criterion exists. A long function serving one criterion is correct, and the range in between needs no defense. Functions MUST do meaningful work: extract when the logic is reused, complex, or conceptually distinct — never to satisfy a reflexive "small functions are good" instinct. A thin wrapper is not abstraction; it is noise.

A function that only forwards arguments and returns another call's result MUST be inlined unless an existing interface or framework contract requires it. A new name, multiple callers, or possible future changes do not justify that layer. Do not invent an interface to keep a wrapper. A small function earns its place through a real transformation or policy, not its line count.

### Namespace Ownership

Behavior MUST live on the type that owns the concept. A loose package-level function scatters behavior across the package namespace and hides the owner. Use a struct or class even when it holds no state, so the type name and the architecture stay clear.

A package-level function is allowed only for a language- or framework-mandated entry point (`main`, a test function, `init`, a template or JSX component), a constructor or factory that creates a type (`NewFoo`, `CreateBar`), or a stateless utility on built-in types with no owning type. A stateless utility MUST be the only function in its own file. Outside those exceptions, a package-level function in a file that holds a struct or class is forbidden, and a function that takes a struct or class as its first argument is a misplaced method. Move it onto the receiver.

Shell scripts are exempt from this section; their freestanding functions follow `rules/code/shell.md`.

### Control Flow

You MUST NOT use `else` statements. Like a comment, an `else` is a confession: the happy path failed to speak for itself and the reader now carries two branches. The only exception is template markup in the UI layer — templ, Jinja, Blade, JSX, HTML — and only when the template engine offers no early return, `switch`, or other structure that avoids the `else`. The exception covers markup alone: `else` stays forbidden in the surrounding presentation code (handlers, liaisons, presenters, CLI, API serializers), which is ordinary logic, not a template.

When a function accumulates multiple `if` blocks branching on the same variable or condition, you SHOULD evaluate whether a `switch`/`case` (or language-equivalent strategy dispatch) would express the intent more clearly.

### Nesting

Code quality tends to fall as indentation rises. Every nesting level forces the reader to hold the outer conditions in mind while reading the inner ones; deep blocks exceed what a reader tracks reliably. You SHOULD flatten the happy path: check failure conditions first and return or continue early, so the main flow runs at the left margin. When a block sits past two levels of indentation, you SHOULD question it — the fix is usually a guard clause, an early `continue`, or an extracted helper.

### Variable and Function Naming

Variables and constants MUST use camelCase. UPPER_SNAKE_CASE is reserved for environment variables. Preserve identifiers required by a language or external contract.

Variable names MUST convey intention or purpose, not describe content.

Names of authored internal functions MUST describe their role rather than a replaceable vendor or tool (`fetchMessagingUsers`, not `fetchSlackUsers`). Keep names required by an external API or framework. Medium tokens such as `db`, `file`, and `http` may identify an infrastructure contract.

Variable names SHOULD reflect the primary flow, not conditional outcomes.

Single-letter variable names MUST NOT be used, regardless of case — no `i`, `j`, `n`, `e`, `I`, `N`, `T`. The ban applies to test code too. Every variable MUST have a descriptive name.

Single-word variable names are rarely correct. Use a compound name unless the single word is already fully specific and admits no meaningful prefix or suffix, such as `timestamp` or `hostname`. If adding a word clarifies kind, scope, or lifecycle, use it: `resolvedPaths`, `loadoutEntries`, `collectionName`.

Operation results MUST be stored in named variables that describe WHAT was produced, not HOW. The result of `%` is opaque; `numberWithinRange` names the result.

Error names MUST use `Fail`, `Error`, `Invalid` suffixes instead of `FailedTo`, `Cannot`, `UnableTo` prefixes.

### Boolean and Constant Naming

Boolean variables SHOULD start with `is`, `has`, `should`, `can`, or similar prefixes.

`const` (or language-equivalent immutability declarations) MUST be truthful. Do not declare `const` for something that gets mutated — it lies to the reader about immutability.

Variable names MUST signal the type when ambiguous. If the reader would need to check documentation to know whether a value is a decimal or integer, the name failed (e.g. `rawRandomInteger`, not `rawRandomNumber`).

### Method Naming

A function performs work, so its name MUST carry an action token — a verb or a recognized role suffix. A bare noun (`timeoutDuration`, `childEnvironment`) reads as a stored field, not a function, and hides that the body computes, decides, or applies policy. A role suffix is different: it names the work through the role the function plays, so the name screams the architecture from the call site.

Describe WHAT the function is responsible for, not HOW it achieves the result. Prefer the recognized design-pattern role as the suffix — Builder, Resolver, Factory, Mapper, Policy, or whatever role the body earns (`executionTimeoutResolver`, `requestPayloadBuilder`). The suffix may be a noun; that does not make it a bare noun, because it names the role, not a stored value. When the honest word is an established engineering idiom, a verb prefix stands instead (`fetchMessagingUsers`, `rollbackContainerCreate`). Either shape states the responsibility, never the technique: `emitYqUnionQuery` names a mechanism and leaves the reader guessing.

A method that returns a stored field unchanged — no computation, defaulting, validation, or I/O — MAY keep the bare field name. The moment the body applies policy the bare name lies and the action token is required: a getter that defaults to 1800, caps at 3600, and honors an opt-out flag is `executionTimeoutResolver`, not `timeoutDuration`.

Function names MUST name the concrete action the function performs, never an abstraction of it. `finalizeCertainAction` is forbidden — "certain action" names nothing, so the reader cannot know what the function does from its name. A name that could label any function in the codebase is not a name. Name the real action: `approvePayout`, not `finalizeCertainAction`.

Category verbs — `finalize`, `handle`, `process`, `manage`, `do`, `perform`, `setup`, `util` — name no action and MUST NOT appear in a function name. If the only honest verb is a category word, the function does too much or the transformation is still unnamed.

When engineering already names the concept — `rollback`, `retry`, `drain`, `reconcile` — use that term; it imports the contract no coined phrase carries. A reader asking "X what?" means the name dropped the unit of work — attach it (`rollbackContainerCreate`, not `cleanupFailedCreate`).

### Declaration Test

A method declaration MUST explain itself. Read only the receiver, name, parameters, and return type. If that line does not state what the method does and which concept owns it, the declaration failed. Rename it or move it onto the owning type. Do not rely on the body, a docstring, or a comment to carry the meaning.

The call site is the second test. Read one call line without the declaration. The line MUST state the use case and the domain role. A generic receiver (`manager`, `helper`, `processor`) hides the owner. Give the behavior a domain type, or keep it as a stateless utility on built-in types in its own file.

### Method Ordering

Functions MUST be ordered top-down: if function A calls function B, then function B MUST be defined directly above function A — adjacent to its first caller, not merely somewhere earlier in the file. The reader should be able to read the file from top to bottom, encountering each function at the point of need, without scrolling past unrelated helpers to find a definition. When several functions share a helper, the helper sits above the first caller. The most composed entry point — the file's orchestrator — comes last.

Exception: constructors and factory functions (e.g., `NewFoo`, `CreateBar`) MUST be placed immediately after the struct/class/type declaration they construct, not at the bottom of the file. The type and its constructor form a single conceptual unit. Test teardown and cleanup helpers sit at the end of the test file, after the tests they clean up.

This applies within a file — cross-file ordering is out of scope.

### Parameter Naming

Parameter names MUST make sense without reading caller code. If a reader must check call sites to understand a parameter, the name failed. No CS jargon (`exclusiveMaximum`, `upperBound`). Use plain language that describes the role (`rangeSize`).

### Visible Assignment

When an API mutates in place, you MUST restructure for visible assignment. If there is no `=` sign, the reader cannot see where the value comes from. Capture return values explicitly.

Beyond in-place mutation, an inline condition that requires external knowledge to interpret — an errno, a stdlib sentinel, a counter convention — MUST be assigned to a named boolean at the point of comparison. The name states the business meaning (`moveCrossesDevices`, not `isExdev`); the comparison states the mechanism. The same applies to any opaque expression, not only conditions: a syscall errno, a stdlib counter, a format detail earns a named variable before it is used, so the name carries the concept the operator hides.

A name that only restates the expression is noise: it MUST say what the expression means. Naming an already-self-evident expression (`isEmpty := len(candidate) == 0`) adds a line and no meaning — this rule is not license to name every `if`; the name must carry knowledge the expression lacks.

### Logging

Log messages SHOULD use PascalCase without spaces whenever possible (e.g. `UserCreated`, `PaymentFailed`, `TokenExpired`). This makes logs greppable and removes ambiguity around word boundaries.

### Data Trust Boundary

Data from outside the code — user input, database results, API responses, environment variables, file contents — MUST be treated as untrusted regardless of origin. A database row is no safer than a query parameter; both can carry injection payloads, malformed values, or stale state.

External data MUST be converted into a value object (or language-equivalent typed representation) before use in business logic. The value object's constructor or factory is the single validation point — if the data passes construction, it is safe to use downstream. Raw external data MUST NOT flow directly into queries, templates, commands, or domain operations.

Do not create separate parse or convert functions when the value object's constructor already validates and transforms the input. A standalone `parseFoo(raw)` function alongside a `Foo` struct with a validating constructor is duplication — the constructor is the parse function. If the transformation is complex enough to warrant its own function, make it an unexported method on the value object or a method on a private parser type the constructor owns, not a parallel public function.

### Error Handling

An error is either propagated or logged — an error that passes without a log entry is a silent failure. The tolerability decision belongs to the caller: a helper wraps the error with context and returns it, and MUST NOT log-and-continue on its own, because whether the failure is tolerable is context the helper does not have. The caller that drops an error logs it once, at the severity its context warrants, and carries on.

### Process-killing exceptions

Language constructs that terminate the process (`panic`, `os.Exit`, unhandled `throw`, `process.exit`, etc.) MUST NOT be used during runtime. They are acceptable only during application startup or initialization — if a required dependency is missing, a config is invalid, or a precondition for running is unmet. Once the application is serving, every failure MUST be handled gracefully through the language's error propagation mechanism.

### Hardcoding

Content that originates from a backend, API, or config MUST NOT be hardcoded in source.

### Accessibility

Interactive UI components MUST be keyboard-navigable.

### Schema Changes

Database schema modifications MUST be explicitly stated in any handoff or commit summary.

### Native Tooling

Use native file tools for ad hoc edits. Read-only shell commands are allowed. When native tools cannot perform an ad hoc write, put the script under `/tmp`. Keep it simple enough for a stranger to review in one pass, and never let the script delete files. Project scripts may write files as required by their documented purpose. Committed shell scripts follow `rules/code/shell.md`.

### Construction Record

Before writing non-trivial logic, write a construction record. The record has three parts. The first part is the required result. The second part is the task facts that constrain the result. The third part is the ordered transformations that produce the result. State the data state or decision that each transformation produces.

Write the record in plain English. Use short sentences and active voice. Use no code terms. Write no code that the record does not ask for.

The contract runs two ways:

- Every transformation MUST have code that performs it.
- Every code line MUST serve a transformation.
- Code with no transformation behind it is machinery. Delete it.

Walk one concrete case through the record. Use real values. State the value after each step. Then state the expected result.

Show the record in the reply before the code.

The record applies to every frame the reader enters, not just whole functions. When a frame fails, fix it with a named extraction that absorbs the non-English concept. Do not add a comment or guard in place.

After the code, list where each transformation lives. State the data state that each one creates. A name is not evidence: point at the operation that makes the state true. If the code changed a promised transformation, state the changed assumption.

### Checks Before Showing Code

Run three checks before you show the code:

- Delete check — in a disposable copy, remove the candidate type, method, or return value and run the relevant checks. If behavior is unchanged, remove the unnecessary abstraction from the implementation. Do not mutate the working tree merely to perform this check.
- One-sentence name check — say the name in a sentence. If the sentence is false, or needs a second sentence to become true, rename or restructure.
- Pen-and-paper check — a person with a pen and two columns of numbers can follow the steps. If the reader must hold counters in their head, or hunt for a hidden step, the check fails.

### Readability Over Performance

When choosing between a faster but cryptic implementation and a slower but readable one, you MUST choose readability. Clever patterns — `Array.from` with callbacks, Fisher-Yates shuffles, bitwise hacks, dense one-liners, or any construct that requires prior knowledge to understand — are forbidden. Use plain loops and simple logic. Every line MUST read as plain English to a human who has never seen the codebase. Performance optimization is allowed only when a measured bottleneck demands it.

### YAGNI

A mechanism MUST be earned by a problem that exists today, measured or named by a caller. Performance optimization included. Do not build for a problem the code does not have.

### Defensive Programming

A guard MUST verify a contract the current code already depends on. Silently trusting the contract must cost more than the check. The guard fails loud. The response matches how much the violation corrupts the state: log the violation so it surfaces at 3am, then skip the item, stop the operation, or raise.

### Dependency Audit on Feature Change

When adding a feature or mechanism that changes the behavior of an existing dependency (config file, registry, shared data structure), you MUST audit the affected dependency for: (1) shared entries that belong in a shared layer, (2) task-specific entries the new mechanism makes redundant, and (3) logic the new mechanism fully replaces. The feature is not complete until duplicates are removed.

### Comments

The default is no explanatory comment. A step that needs explanation is a prompt to rename or restructure it. Verify existing comments against the code and remove false or redundant claims. Commented-out code and `TODO`/`FIXME` markers MUST NOT be committed; version control holds history and the issue tracker holds unfinished work.

A comment that a domain rule or a tool contract mandates is structure, not confession, and stays: a shell `@tag` header and three-line section headers (`rules/code/shell.md`), a marker syntax a template engine requires, a justification a suppression marker needs, an example line above a raw string that the code splits and parses — the example shows the field layout the parsing depends on, and no name can carry that layout. The format that demands them earns them — the test below does not apply.

Every other comment, docstrings and header comments included, survives only when every leg of this test holds:

- An external constraint forces a decision no code can express. The constraint is a named artifact any reader can open — an issue, a specification section, a documented stdlib contract, an upstream bug, or another rule in this book the code deliberately breaks.
- The comment explains why, never what. If deleting it loses no constraint, it was narrating.
- The comment names the restructure that failed — the attempt actually made. An invented possibility ("a type could hold this") does not count.

An external constraint is the prompt to absorb the constraint into a structure, not permission to stop at prose. A comment nobody justifies is deleted: the burden of proof sits with the comment, never with the reader.

### Lint on Edit

When you edit a file, fix its lint and static-analysis issues in the same change. Use the project's pinned checker binaries. The checker set per language is complete, not a menu — run every checker in the set. Fixes MUST stay inside the files the change touched.

For Go, run `go vet`, `staticcheck`, `golangci-lint`, and `gopls check` on the edited files. For JS/TS/CSS/SVG, run `biome check`. For other languages, use the project's configured linters. Run `semgrep` when the project configures it for cross-language checks.

### Technical Writing

Any surviving comment, plus plans, documentation, and CHANGELOG entries, MUST use STE-100 (Simplified Technical English). Write short sentences. Keep one idea per sentence. Use active voice.

### Testing

Complex logic MUST have unit tests.

Test error messages MUST be descriptive and provide context.

Secrets, certificates, and private keys MUST NOT be hardcoded in tests.

Tests SHOULD use table-driven test cases.

Test data SHOULD use factories or builders, not hardcoded literals. Hardcoded test data obscures which values matter for the assertion and which are incidental.

Infrastructure tests MUST hit real external APIs (databases, queues, third-party services). Mocking at the infrastructure boundary hides integration failures — the test passes but the system breaks.

Test files MUST be independent across files — each test file guarantees its own preconditions. Shared test utilities are acceptable only when they have zero imports from the application's domain packages (e.g., database setup, test server helpers are fine; entity factories that pull in domain code are not).

Sibling tests within a file MAY depend on execution order — the first test's outcome feeding the second test's setup is acceptable when it reflects a natural workflow progression.

Each test file MUST keep its setup and teardown file-local. Setup helpers that create state must also restore it — a test that leaves state behind poisons the next test's assumptions. When setup fails, use early returns to prevent cascading failures — a skipped test with a clear message is better than a cascade of misleading failures.

Test setup helpers MUST NOT be package-level functions. They belong inside the test function (as a closure or local function), prefixed with the test name to signal ownership, or encapsulated in a struct.

Tests MUST verify behavior (input → output), not implementation details. A test that breaks when internals are refactored without changing behavior is a maintenance burden, not a safety net.

## Rationale

These conventions produce code that reads linearly, names that communicate intent, and tests that explain failures. They reduce cognitive load during review and make codebases navigable by both humans and agents who arrive without prior context.
