# Cedarflake Kaze engineering guidelines

Kaze is Cedarflake's independently maintained fork of LocalSend. It retains the
LocalSend protocol, Rust engine and workspace structure. Windows, macOS and Linux
share the desktop UI. Android and iOS share the mobile UI. See
[packaging checks](support/docs/verification.md#packaging-checks) for release targets.
Contributions to LocalSend follow its [upstream guidelines](https://github.com/localsend/localsend/blob/main/CONTRIBUTING.md).

## Feature freeze

The apps and CLI are frozen at the [v0.1.0-alpha.8](https://github.com/Cedarflake/Cedarflake-Kaze/releases/tag/v0.1.0-alpha.8)
feature set. Defer new features and workflow redesigns until the maintainer explicitly lifts the freeze.

Prioritize fixes for transfer reliability, data integrity, security and platform compatibility.
Keep refactors and dependency updates tied to a specific maintenance need. Preserve existing
protocol compatibility, signing identities, settings and history across upgrades. Run the
[checks for the affected behavior](support/docs/verification.md#choosing-checks).
Translation and documentation corrections remain in scope.

## Scope and references

| Task | Reference |
| --- | --- |
| Product scope, platform differences and startup | [Product overview](README.md) and [local setup](support/docs/README.md#run-kaze) |
| Module ownership, transfer behavior and migrations | [Architecture](support/docs/architecture.md) and the relevant implementation |
| Toolchains, code generation, tests and verification | [Development and verification](support/docs/verification.md) |
| Flutter, Rust, bridge or host threading changes | [Upgrade checks](support/docs/verification.md#upgrade-checks) |

- Current user instructions take precedence. Check the repository, branch, remotes and all staged and unstaged changes,
  then the implementation and tests. Distinguish confirmed requirements from proposals. Only adopted conventions apply.
- Discuss recommendations and tradeoffs. Implement related behavior, copy, tests and documentation together.
  Resolve routine details locally. Clarify unclear interactions, data scope or authorization first. Respect decisions and pauses.
- For permitted independent review or parallel investigation, delegate one scoped task by default. Avoid duplicate work,
  overlapping edits and contention for SDKs, devices or ports. The primary agent integrates and verifies results.

## Session recovery

After compaction or session recovery, read the latest relevant user messages and corresponding progress
and final replies in the original conversation or transcript before replying or resuming work.
Use summaries, memory and plans only to locate those records.

1. Identify current requests, corrections, accepted and rejected options, answered questions and open decisions.
2. Check the diff, running tasks, completed verification and remaining authorization. Reuse results with unchanged inputs.
3. Handle new requests first, then resume the last incomplete action. Avoid repeated reports, questions and restarts.
   Preserve completed work, open items, constraints and the next action at handoff. If records are unavailable,
   state the gap and ask only about decisions that affect the next action.

## Implementation and data protection

- [Module boundaries](support/docs/architecture.md#dependency-direction-and-responsibilities) follow a contract-first design.
  Define inputs and results before wiring callers to public interfaces. Separate UI components, pages, features and services
  by directory. Trace actual calls. State changes and I/O belong to their owners. Lower layers cannot depend on presentation.
  Avoid forwarding classes, generic service containers and duplicate session state.
- Assign each async operation an owner, lifetime, cancellation path and terminal state. Bound concurrency, queues and
  memory. Keep synchronous traversal, large reads and network streams off the UI isolate. Fix failures at their source
  and preserve error and retry states.
- Read only selected sources and write only to approved [destinations](support/docs/architecture/storage.md#destinations-and-ownership).
  Respect collision, retry, partial file and permission rules. Verify physical paths, ownership and links before cleanup.
  Resets, tests and migrations must leave LocalSend data intact.
- Check existing code and packages before adding dependencies. Review maintenance, licensing, notices, platform support,
  resource cost and recovery. Pin versions and update lockfiles. Before replacing a bridge or transport, document the gap,
  compatibility scope and migration path.
- Follow package conventions. Comment on constraints, tradeoffs and safety requirements for `unsafe` code.
  Exclude chat personas, prompts and work logs from source, commits, logs, documentation and UI text.

## User interface

- Start with existing screens and the [shared theme](app/lib/config/theme.dart). Use `material_ui` components
  and `material_navigation` for the desktop rail. Isolate legacy Material types at plugin boundaries.
  Use built-in states and motion for fields, search, menus, dialogs and navigation.
- For new components, substantial changes or uncertain platform behavior, check official Material 3, Flutter,
  Android or platform documentation and examples against the pinned source, defaults and options.
  State any gaps in the available references. Minor sizing changes can reuse verified findings.
- Prefer shared components, theme settings, configuration, composition and public extensions, in that order.
  Explain remaining limitations with evidence before adding custom behavior. Preserve keyboard
  input, visible focus, semantics, touch targets and state feedback.
- Verify a complete interaction on the actual screen before applying a new pattern elsewhere.
  Desktop windows enforce only a minimum size and retain the rail and two panes through resize, maximize
  and restore. Phones have a compact layout. Check empty states, long content, focus, both themes and transitions.
- Preserve scrolling and motion continuity during reversals and cancellations. Respect reduced motion.
  Keep focus and scroll position during progress updates. Avoid rebuilding the file list on every frame.
- UI text describes the operation, affected files and available actions. Distinguish waiting, transferring,
  canceling, failure and completion. Use Slang for visible strings. Preserve filenames, paths, aliases
  and message bodies. Place technical detail in diagnostics.

## Verification and delivery

- Select focused checks by [test ownership](support/docs/verification.md#test-ownership)
  and [change scope](support/docs/verification.md#choosing-checks). Verify visible changes through the real
  entry point on a build containing the edits. Report builds, simulations, physical devices and cross-device
  transfers separately. Identify untested behavior and its impact.
- Cover relevant success, rejection, failure, cancellation, retry, exit and cleanup paths. Prioritize crashes,
  data loss, incorrect acceptance, unresponsive UI and false success. Report observed outcomes and remaining
  issues without adding a separate acceptance document for every change.

## Documentation

- Maintain each rule in one place and link to it elsewhere. Product information belongs in the README.
  Engineering conventions belong here and in the [development guides](support/docs/README.md).
- Write engineering documentation in English and release notes in Chinese. Preserve localized READMEs.
  Product documentation covers features, prerequisites and usage. Engineering documentation covers
  responsibilities, interfaces, constraints and verification.
- Do not write documentation as an AI assistant's reply. Omit conversational introductions, restatements
  of the request, promises, self-assessments and progress reports.
- Consolidate overlapping sections and remove obsolete guidance. Retain current rules and essential design
  rationale. Limit cross-phase plans to scope, dependencies and exit criteria. Keep temporary plans, machine
  paths, private samples, credentials and raw logs out of version control.

## Git and releases

- Use the current suitable branch for small changes. Default to `codex/<topic>` for cross-layer changes,
  migrations and independent infrastructure work. Prepare authorized Kaze releases on `main`.
  Do not assume inherited LocalSend workflows, signing or distribution channels apply to Kaze.
- Stage only relevant files or hunks. Review the staged diff and run `git diff --cached --check`.
  Preserve unrelated edits and staging. Use English Conventional Commits with a summary of at most
  20 words. Pull requests describe the change and its rationale.
- Verify the branch and remotes before pushing. `origin` targets Cedarflake's Kaze repository.
  `upstream` is the LocalSend reference. Push authorized commits to Kaze and check applicable CI.
  Creating remotes, submitting upstream, merging, releasing and changing permissions require explicit approval.
  Do not rewrite history or discard edits without authorization.
- After an authorized merge, verify the target includes the work, the topic branch has no new unmerged commits
  and no worktree uses it. Unless retention was requested, safely delete the local and remote topic branches.
  Preserve the main branch and upstream references.
