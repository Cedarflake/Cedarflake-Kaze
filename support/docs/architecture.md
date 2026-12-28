# Kaze architecture

Kaze is a modular Flutter application shared by desktop and mobile. Each
feature groups its rules and use cases. Dependencies point inward. Refena
connects screens to state owners and binds transport and host adapters. The standalone CLI shares
the Rust engine and has its own session and storage policies.

| Area | Reference |
| --- | --- |
| App and host | [Startup, layout, selection and sharing](architecture/workspace.md) |
| Transfer boundaries | [Session identity, workers, protocol and discovery](architecture/transfers.md) |
| Files and profiles | [Clipboard, file ownership, history and settings](architecture/storage.md) |
| Maintenance | [Feature boundaries and regression criteria](architecture/migration.md) |

## Dependency direction and responsibilities

Cross-module calls follow a contract-first design. The owning module defines the
operation, its inputs, result and failure states. Callers use the public contract.
The implementation owns the rules and lifetime of the operation.

| Directory under [app/lib](../../app/lib) | Responsibility | Dependencies |
| --- | --- | --- |
| [widget/](../../app/lib/widget) | Reusable controls, layout, focus and input | View data, callbacks and presentation state |
| [pages/](../../app/lib/pages) | Screen composition, routing, dialogs and feedback | Widgets, view models and application commands |
| [feature/](../../app/lib/feature) | One directory per feature, with only the layers it needs | Domain rules and application use cases |
| `feature/<area>/domain/` | Deterministic decisions such as [recipient identity](../../app/lib/feature/selection/domain/recipient_selection.dart), [acceptance](../../app/lib/feature/transfer/domain/receive_decision.dart) and [history retention](../../app/lib/feature/history/domain/history_batches.dart) | Dart values and shared protocol models |
| `feature/<area>/application/` | Operations such as [sending](../../app/lib/feature/transfer/application/outgoing_transfer_workflow.dart), [sharing](../../app/lib/feature/share/application/share_intake.dart) and [discovery](../../app/lib/feature/discovery/application/discovery_session.dart) | Domain rules, shared models and injected contracts |
| [provider/](../../app/lib/provider) | Refena state, action dispatch and dependency wiring | Models, use cases and bound services |
| [model/](../../app/lib/model) | Values, policies, identifiers and operation contracts | Value types and pure transformations |
| [service/](../../app/lib/service) | Persistence, file access and transport adapters | Models, host adapters and public package APIs |
| [util/native/](../../app/lib/util/native) | File pickers, device capabilities and platform calls | Host APIs and plugins |
| [util/ui/](../../app/lib/util/ui) | Presentation adapters for platform results and user decisions | Flutter, presentation models and effect contracts |

Each state transition has one owner. Pages issue commands through that owner.
Direct writes to history, file operations on receive targets and transport requests
from presentation code bypass the application layer. Services and models cannot
depend on pages, navigation or `BuildContext`. The composition root binds concrete
adapters. Pure transformations stay with their value types.

For example, [ProgressPage](../../app/lib/pages/progress_page.dart) captures the
direction and session ID before opening a confirmation dialog.
[TransferSessionCommands](../../app/lib/feature/transfer/application/session_commands.dart)
rechecks that session after confirmation. The [provider binding](../../app/lib/provider/transfer_session_commands_provider.dart)
dispatches the operation to the matching send or receive owner. A replacement
session cannot inherit the previous dialog's cancellation.

### Layer compliance guard

The [architecture check](../scripts/check-architecture.mjs) covers handwritten Dart
in the app and shared packages, including imports, exports, conditional imports,
library parts and selected call sites. Generated bindings are excluded.
Feature code belongs in `domain/` or `application/`. Each handwritten part stays
in its feature and layer. The guard rejects Flutter, Refena, provider and adapter
imports in these layers and follows public re-exports. Domain checks also trace
the private imports of shared models and helpers in this workspace. A picker asset can travel with a staged
file, but the rules for acceptance and settlement must run without the picker.
The [violation baseline](architecture-debt.json) must remain empty. Boundary review includes
callbacks and asynchronous continuations. The [strict check](verification.md#repository-root)
fails on any reported violation.

## Workspaces

| Workspace | Scope |
| --- | --- |
| [app](../../app) | Flutter application, state, platform hosts and user decisions |
| [localsend_isolates](../../packages/localsend_isolates) | Typed tasks, worker lifecycle and Flutter Rust Bridge (FRB) bindings |
| [typed_isolates](../../packages/typed_isolates) | Channels between Dart isolates |
| [core](../../packages/core) | Rust discovery, HTTP, identity and WebRTC |
| [cli](../../cli) | Standalone Rust client using core |
| [server](../../server) | Separate WebRTC signaling service at `/v1/ws` |

The app accesses core through [transport contracts](../../app/lib/model/transport)
and [adapters](../../app/lib/service/transport). Worker entry points, FRB types and
native responders stay inside `localsend_isolates`. The CLI calls core directly.
[Workspace diagram](dependency-hierarchy.svg) · [Build and generation](verification.md#toolchains-and-generation)
