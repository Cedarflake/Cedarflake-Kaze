# Kaze architecture

## Dependency direction and responsibilities

Cross-module calls follow a contract-first design. The owning module defines the
operation, its inputs, result and failure states. Callers use the public contract.
The implementation owns the rules and lifetime of the operation.

| Directory under [app/lib](../../app/lib) | Responsibility | Dependencies |
| --- | --- | --- |
| [widget/](../../app/lib/widget) | Reusable controls, layout, focus and input | View data, callbacks and presentation state |
| [pages/](../../app/lib/pages) | Screen composition, routing, dialogs and feedback | Widgets, view models and application commands |
| [feature/](../../app/lib/feature) | Use cases, decisions, ordering, cancellation and recovery | Models, state owners and service contracts |
| [provider/](../../app/lib/provider) | Refena state, action dispatch and dependency wiring | Models, use cases and bound services |
| [model/](../../app/lib/model) | Values, policies, identifiers and operation contracts | Value types and pure transformations |
| [service/](../../app/lib/service) | Persistence, peer registration and transport adapters | Models, host adapters and public package APIs |
| [util/native/](../../app/lib/util/native) | File pickers, device capabilities and platform calls | Host APIs and plugins |
| [util/ui/](../../app/lib/util/ui) | Presentation adapters for platform results and user decisions | Flutter, presentation models and effect contracts |

Each state transition has one owner. Pages issue commands through that owner.
Direct writes to history, file operations on receive targets and transport requests
from presentation code bypass the application layer. Services and models cannot
depend on pages, navigation or `BuildContext`. The composition root binds concrete
adapters. Pure transformations stay with their value types.

For example, [ProgressPage](../../app/lib/pages/progress_page.dart) captures the
direction and session ID before opening a confirmation dialog.
[TransferSessionCommands](../../app/lib/feature/transfer/session_commands.dart)
rechecks that session after confirmation. The [provider binding](../../app/lib/provider/transfer_session_commands_provider.dart)
dispatches the operation to the matching send or receive owner. A replacement
session cannot inherit the previous dialog's cancellation.

### Layer compliance guard

The [architecture check](../scripts/check-architecture.mjs) covers handwritten Dart
in the app and shared packages, including imports, exports, conditional imports,
library parts and selected call sites. Generated bindings are excluded.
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

## App and host

[Startup](../../app/lib/config/init.dart) initializes logging, Rust, persistence,
localization, host services and isolates. [main](../../app/lib/main.dart) mounts
the Refena container. The [workspace lifecycle](../../app/lib/feature/workspace/workspace_lifecycle.dart)
orders permissions, listener startup, discovery and share intake. A normal mobile
launch defers the first frame until listener startup settles or the loading delay
expires. A system share skips the wait.

### Workspace layout

[WorkspaceSurface](../../app/lib/widget/workspace_surface.dart) uses logical pixels
in the current app window. Desktop windows support resizing, maximize and restore.

| Window | Navigation and content |
| --- | --- |
| Desktop, minimum 1000 × 680 | Rail, devices and transfer panes |
| Mobile, width below 600 or height below 480 | Phone toolbar and one pane. Short windows can place files and recipients side by side when each fits 232 px after insets and the 24 px gap |
| Mobile, width 600–839 and height at least 480 | Rail and one column, content sources above devices |
| Mobile, width at least 840 and height at least 480 | Rail and two panes with mobile pickers and touch actions |

The [mobile navigator](../../app/lib/pages/mobile_home.dart) retains the page, draft,
recipients and active modal across size changes. Theme platform controls styling,
`defaultTargetPlatform` controls Flutter behavior and `dart:io.Platform` selects OS
calls. Route transitions use the shared motion settings in both directions.
The [theme](../../app/lib/config/theme.dart) sets Material 3 Expressive typography and button variants.
[Transfer controls](../../app/lib/widget/transfer_controls.dart) share headings, source groups and device shapes.
[Grouped rows](../../app/lib/widget/kaze_list_item.dart) compute corner radii from the item position so long lists can build lazily.
[Tray window state](../../app/lib/feature/window/tray_window_controller.dart)
follows completion of native hide and show operations.

### Selection and recipients

[Selection](../../app/lib/feature/selection/selection_picker_workflow.dart) coordinates
picker results, partial failures and camera recovery. [Host adapters](../../app/lib/util/native/file_picker.dart)
resolve metadata, clipboard input, dropped paths and directory contents.
[Workspace selection](../../app/lib/feature/selection/workspace_selection_coordinator.dart)
commits a nonempty result. Desktop picks replace the draft. Mobile picks accumulate
across categories. Back clears an idle mobile draft with Undo until replacement.

- On phones, the toolbar keeps local device details available during drafting
  and transfers. The idle banner opens the content picker. Short windows can
  place the banner beside the device list. Tablets retain their source groups.
- On a single pane, a device row opens details. The draft and system share show
  recipient avatars. System shares keep their own selection and require an explicit send.
- In the [two-pane device list](../../app/lib/pages/tabs/transfer_device_pane.dart),
  the row and checkbox toggle selection. Star and Info act independently. The
  favorites picker adds a device.
- An in-app draft without a recipient opens the [recipient picker](../../app/lib/widget/dialogs/recipient_picker.dart)
  in a desktop dialog or mobile sheet. Only confirmation commits the choice and sends.
  A replacement draft, system share or active transfer invalidates the picker.
- [Transfer panels](../../app/lib/widget/dialogs/transfer_sheet.dart) present the same editor
  in a desktop dialog or a mobile bottom sheet, including on wide tablets.
  [Transfer steps](../../app/lib/widget/dialogs/transfer_steps.dart) keep text input, IP entry,
  favorite editing and link previews inside the existing modal route. Back restores
  the previous step and its unconfirmed choices. Only the current download page
  can restore the receiver. A replaced page cannot close its successor's link.
  Concurrent [PIN requests](../../app/lib/pages/transfer/router_transfer_presentation.dart)
  use the outgoing session ID, display the recipient and wait for the previous
  panel to close. Retired sessions leave the queue without requesting a PIN.
  Keyboard and orientation changes resize the form without replacing its active
  editor. [Receive editors](../../app/lib/util/ui/transfer_prompt_routes.dart)
  register their route with the original request before the first frame. A new
  request reusing a session ID cannot inherit or dismiss another editor.
- [Settings fields](../../app/lib/widget/dialogs/text_field_with_actions.dart)
  keep edits local until persistence succeeds. Late name suggestions leave
  newer input intact. Switches and choices await one write at a time and
  show failures beside the affected setting.
- [Picker feedback](../../app/lib/widget/picker_feedback.dart) stays in the active sheet.
  Cancelling or leaving the system picker busy preserves the draft. A partially
  readable Android selection keeps the usable files and identifies the omission.
  A previous selection never confirms a new pick.
  [Transfer notices](../../app/lib/widget/transfer_notice.dart) show localized recovery guidance
  beside the affected task. Diagnostic details stay in logs.
- [Release notes](../../app/lib/pages/changelog_page.dart) read the bundled
  [changelog](../../app/assets/CHANGELOG.md). Localized entries in Slang use the
  exact version and source order. Untranslated releases use the bundled text.
  The [startup check](../../app/lib/feature/workspace/workspace_lifecycle.dart)
  matches an exact version first. For a host that drops the preview suffix, only
  the leading Kaze release with the same numeric version supplies it. First
  installs and migration from the same numeric version set the baseline silently.
  Local device details dismiss only the release the user viewed.
- [Transfer menus](../../app/lib/widget/transfer_menu_button.dart) bind the trigger and menu
  to one focus node so keyboard dismissal returns to the trigger. Keep the menu and
  adjacent tooltips in separate semantics containers. While a menu is open, keep
  its trigger named and hide its tooltip so one Escape closes the menu.
  [File actions](../../app/lib/util/ui/open_file.dart) report unavailable folders or photo
  apps without changing a completed transfer. The timed prompt leaves the screen
  before the system opens a document or the app reports that it is unavailable.
- The default device name comes from the host. Explicit names override it. Local
  nicknames use the peer fingerprint and leave trust decisions unchanged.
  [Device details](../../app/lib/pages/device_details_page.dart) follow the LAN peer by
  fingerprint. Clipboard permission can be revoked after a disconnect or downgrade.
  Each address retains its own incoming and outgoing observations. Connection
  history loads on expansion and keeps the last result if a refresh fails.
  The header offers one refresh or retry action and copies only the displayed
  entries. Copy errors appear above the entries without closing the section.
  Remembered recipients require a live HTTPS match. The sender resolves addresses
  at dispatch. Other selections expire with the discovered device instance.
- A [batch](../../app/lib/feature/transfer/send_batch_workflow.dart) shares a source
  snapshot across recipients, with at most four concurrent sends. Full success
  clears the matching draft. Active transfers and results take precedence over
  draft rows in the [transfer section](../../app/lib/widget/transfer_activity.dart).

### Mobile sharing

[Share intake](../../app/lib/feature/workspace/share_intake.dart) owns one engine-scoped
subscription and processes initial attachments before subsequent events.
The [share coordinator](../../app/lib/feature/workspace/share_transfer_coordinator.dart)
tracks each external draft, its sessions and host reservation independently of
the in-app draft. Only the mounted sheet generation can claim and acknowledge
its return action. Remounting a sheet cannot repeat a send or dismiss a newer sheet.

- **Android.** [KazeEngineHost](../../app/android/app/src/main/kotlin/org/localsend/localsend_app/KazeEngineHost.kt)
  owns the engine, application channels and document workers.
  [MainActivity](../../app/android/app/src/main/kotlin/org/localsend/localsend_app/MainActivity.kt)
  handles task transitions, permissions and URI grants. A share-only task stays
  transparent and out of Recents until promoted. Dismissing an unsubmitted
  share returns to the source. Opening Kaze from the launcher discards that
  share and preserves the in-app draft. Send transfers URI grants to the main
  activity before upload. The workspace displays progress and the result.
  Back during an active transfer moves the task to the background.
- **iOS.** Shared attachments use the same workflow. The sheet remains in Kaze
  during transfer. Return depends on acceptance and foreground state.
- **Android pickers.** [AndroidDocumentPicker](../../app/android/app/src/main/kotlin/org/localsend/localsend_app/AndroidDocumentPicker.kt)
  owns the pending result and last location per action. Images, videos and albums
  use the [system picker](https://developer.android.com/training/data-storage/shared/photo-picker/standard)
  with a document fallback. Only selected URIs are resolved. A saved receive
  folder requires a persistent write grant.
- **Android reads.** [AndroidDescriptorReader](../../app/android/app/src/main/kotlin/org/localsend/localsend_app/AndroidDescriptorReader.kt)
  opens documents on a bounded worker pool shared across engine restarts.
  Each upload attempt owns its pending opens. Cancellation and engine retirement
  signal the provider and discard late results. Kotlin closes unclaimed
  descriptors. Rust owns each descriptor after handoff. Thumbnail work uses
  a separate queue.

## Transfer boundaries

[SendNotifier](../../app/lib/provider/network/send_provider.dart) owns outgoing
sessions. [ServerService](../../app/lib/provider/network/server/server_provider.dart)
owns the listener generation, subscription, startup and stop sequence. Its
[session owner](../../app/lib/feature/transfer/server_session_owner.dart) exposes
separate receive and web-download operations.
[TransferPresentation](../../app/lib/feature/transfer/transfer_presentation.dart)
describes effects. The [router adapter](../../app/lib/pages/transfer/router_transfer_presentation.dart)
renders prompts and routes.

The phone's receiver switch changes the current listener without changing startup
preferences. Its pending operation survives sheet dismissal. Before stopping, the
serialized operation rechecks the listener, incoming preparation, active transfers
and browser sharing. An unconfirmed stop can be retried without binding a new port.

### Session identity and completion

- Routes bind direction, session ID and role. A prompt, its options and its
  confirmation expire with the request. Automatic dismissal requires a successful
  terminal session and a nonempty set of finished or skipped files.
- An upload attempt belongs to a specific session and file. Receive progress,
  errors and publication receipts also carry the local batch ID. Late results
  may update their own history only.
- Changing send mode archives only the captured terminal results still current
  after persistence. Retries and active transfers retain their sources,
  notifications and background policy.
- [Progress reporting](../../app/lib/feature/transfer/transfer_progress_reporter.dart)
  measures accepted file bytes. The [notification service](../../packages/localsend_isolates/lib/util/transfer_notification.dart)
  aggregates updates and manages the foreground service. Quick receive retires
  only the matching route. A passive completion notice preserves access to the
  received item when another route is active.

## Isolates and lifetimes

[Parent actions](../../packages/localsend_isolates/lib/src/isolate/parent/actions.dart)
dispatch discovery, upload and server work to separate children. The parent
publishes [configuration](../../packages/localsend_isolates/lib/src/isolate/parent/actions_sync.dart)
before startup. Both ends share [typed messages](../../packages/localsend_isolates/lib/src/isolate/dto).
[Task services](../../packages/localsend_isolates/lib/src/task/README.md) implement
operations without importing dispatchers.

The [server isolate](../../packages/localsend_isolates/lib/src/isolate/child/server_isolate.dart)
projects native events into [application events](../../packages/localsend_isolates/lib/server_events.dart).
The [receive coordinator](../../packages/localsend_isolates/lib/src/isolate/child/server/receive_session_coordinator.dart)
owns accepted configuration, per-file queues, attempt IDs and work permits.
[Upload transport](../../app/lib/service/transport/isolate_upload_transport.dart)
cancels individual tasks and recovers idle workers. A retired worker retains its
outstanding reservations until the corresponding work settles.

| Resource | Limit |
| --- | --- |
| Native listeners per process | 64 connections total, 8 per non-loopback IP, 4 concurrent batch parsers |
| Native file attempts | 16 across listener generations, held until writer release |
| Receive queues | 16 unfinished files, 4 platform operations across worker generations |
| CLI | 4 retired batches with unsettled writer results. A full backlog rejects new file batches |
| TLS handshake, request headers, control body | 30 seconds each |
| Streaming payload | 90 seconds without byte progress, including receive backpressure and writer stalls |
| Sender wait for publication and acknowledgement | 12 minutes after payload transfer |
| Cancellation request and acknowledgement | 5 seconds total |

The UI and foreground notification hide live estimates after three seconds
without byte progress. A notification refresh samples the latest progress of
each session, including the last change inside its 500 ms update interval.
Duplicate progress and empty chunks leave the idle deadline unchanged. Writers
retain their targets across disconnects. A stalled attempt cannot publish a file.

## HTTP and peer identity

The [Rust server](../../packages/core/src/http/server/mod.rs) implements LocalSend v2,
browser transfers and token-protected local activation. The
[bridge](../../packages/localsend_isolates/rust/src/api/server.rs) retains one-shot
responders in Rust. [Application routing](../../app/lib/feature/transfer/app_server_event_router.dart)
dispatches registration, receive decisions, web requests, cancellation and
listener failures.

[Peer registration](../../app/lib/service/network/peer_registration.dart) selects
first-use or pinned identity checks. The [client adapter](../../app/lib/service/transport/native_peer_transport.dart)
validates HTTPS peers against their certificate. Only a verified client
certificate supplies `senderFingerprint`. Plain HTTP and anonymous TLS requests
cannot inherit a favorite's automatic acceptance, nickname or one-shot destination.
Remote cancellation requires a matching peer and session.

### File transfer

1. [Prepare](../../packages/core/src/http/server/v2.rs) validates a nonempty set of
   unique file IDs matching their map keys. The listener admits one active
   upload session. Invalid or abandoned decisions release the pending slot.
2. HTTP 200 requires a session ID and a nonempty subset of offered IDs with
   nonempty tokens. Unaccepted files are skipped. HTTP 204 confirms delivery only
   for a single complete inline text item matching its declared UTF-8 byte length.
   Other 204 responses leave the draft and recipient memory unchanged. The
   matching native receipt completes delivery before the reader opens, copies
   or dismisses the message. Opening a link always requires a separate action.
3. The [receive runtime](../../packages/core/src/http/server/v2/receive_session.rs)
   validates each attempt. The writer releases its target before publication.
   [Publication](../../packages/localsend_isolates/lib/src/task/server/storage/file_publisher.dart)
   must acknowledge the actual saved result before HTTP success. A checksum
   mismatch retains the target only while the token has attempts left. History
   writes have independent outcomes.
4. The [upload worker](../../packages/localsend_isolates/lib/src/isolate/child/upload_isolate.dart)
   reports whether the same file token can be retried. Failures opening or
   verifying the local source before upload and a v2 capacity rejection before
   the file was claimed leave the file pending. Once the outcome is uncertain
   or terminal, the sender discards the token. Both progress views use the same
   [retry action](../../app/lib/widget/transfer_actions.dart) for failed files
   with a retained token after the original workers have stopped.

### Browser and signaling

Browser uploads use v2. Each new browser request has a separate random identifier,
including requests from the same IP address. A reload or download must present
the accepted identifier from that address. A disconnect or decision timeout
retires only its pending prompt. Each offer bounds pending and accepted sessions
by the server's total and per-address connection limits.
The server holds memory-only sources for the lifetime of the offer. File paths
and Android descriptors resolve on demand.
The [archive endpoint](../../packages/core/src/http/server/web/archive.rs)
`POST /api/localsend/v2/download-archive` resolves repeated `fileId` fields against
the offer and streams one source at a time until completion or disconnect.
Changing either PIN restarts the listener. [Web assets](../../packages/core/assets/web)
ship with core.

WebRTC is disabled. Its [adapter](../../app/lib/service/transport/native_signaling_transport.dart)
owns SDP, native connection handles and ephemeral keys.

## Discovery

The [discovery adapter](../../app/lib/service/transport/isolate_discovery_transport.dart)
manages listening, scans, announcements and bounded observations.
Subscription precedes the first scan. Favorite probes wait for the listener.
The empty state follows scan completion.

[Multicast](../../packages/core/src/multicast/mod.rs) announces over UDP v2.2.
HTTP replies retain the relevant IPv4 interface or IPv6 link-local scope.
The [device store](../../packages/core/src/discovery/store.rs) groups observations
by fingerprint, excludes the local device and drops plaintext channels after
pinned HTTPS verification. The [presence monitor](../../app/lib/service/network/peer_presence.dart)
checks up to three known LAN peers every five seconds while the app is visible.
It retries a missed reply before removing an address and considers only
same-protocol alternatives. New registrations, network changes and suspension
invalidate outstanding checks. Favorites and active sessions remain independent.

## Files and profiles

### Clipboard delivery

[Clipboard sync](../../app/lib/feature/transfer/clipboard_sync.dart) is opt-in per
certificate fingerprint. The picker marks explicit clipboard items. A pinned
HTTPS sender sets `metadata.kazeClipboard` only for an entirely marked batch
and an enabled peer. The receiver requires a matching authenticated client,
local permission and a complete inline message or eligible file list. Ordinary
messages, mixed selections and browser shares cannot write to the clipboard.
Senders snapshot the sync decision before fan-out. Each recipient can stop
waiting for shared file checks independently. Ordinary and mixed sends also
revalidate clipboard sources before the offer and before queuing uploads.
Each attempt checks the open file or Android descriptor before sending. Local
files also retain the volume and file ID where the filesystem provides them.
IDs and cache times stay local. Offers retain the original modification time.
Pending writes recheck permission and coalesce to the most recent delivery.

File sync accepts at most 64 safe leaf names and 128 MiB per batch. The receiver
allocates a private directory and registers each verified file before acknowledging
publication. Before writing the clipboard, the receiver reopens every file
against its local receipt and rechecks device permission. Missing, replaced
or expired files leave the current clipboard intact. The receiver holds file
handles through the platform write and releases them on every exit. One-shot
receive folders and gallery destinations remain available for ordinary transfers.

[Retention receipts](../../packages/localsend_isolates/rust/src/api/receive_journal/clipboard_cache.rs)
bind the local batch, directory, file identity, size and change time. Expiry is
24 hours from publication. The [queue](../../app/lib/feature/transfer/clipboard_retention.dart)
loads receipts on startup and schedules the next deadline. Busy entries retry
once after 30 minutes, then wait for a supported clipboard change event or next
startup. History removal never deletes files. Expiry clears only the reference
to a confirmed retired copy. Startup can reclaim an empty reservation only
with a matching signed directory identity and an exclusive publisher lease.

### Destinations and ownership

[Source references](../../app/lib/feature/selection/source_references.dart) track
selected files across drafts and sessions. A path or URI alone confers no deletion
rights. The [one-shot Explorer folder](../../app/lib/provider/next_receive_folder_provider.dart)
applies to the matching accepted file batch. Declines, messages, anonymous requests
and stale decisions preserve the selection. The default destination stays unchanged.

[Receive storage](../../packages/localsend_isolates/lib/src/task/server/storage)
validates peer-supplied relative names, containment and link boundaries. New
targets are exclusive. A retry may reopen only its own verified target. Cleanup
requires proof of ownership, an incomplete result and release of the last writer.
Verified or uncertain copies survive publication errors. Gallery failures report
the actual fallback location.

- **Windows.** On local NTFS and ReFS volumes, the authenticated
  [journal](../../packages/localsend_isolates/rust/src/api/receive_journal.rs)
  binds the parent, staging directory and file to physical identities. Publication
  renames the verified handle without replacement. Startup examines records for
  dead processes only. An interrupted write requires a durable writer contract
  and a size below the expected length, or an explicit failure after release.
  Unknown entries, changed identities, extra links, live leases and ambiguous
  results are retained. Empty journals require matching directory, manifest
  and lease identities before removal. Recovery never scans destination
  folders. Other volumes skip crash cleanup.
- **Android.** Android 10+ uses pending MediaStore rows for Downloads, photos and
  videos. A user-selected folder uses its document tree.
  [Document identity checks](../../app/android/app/src/main/kotlin/org/localsend/localsend_app/SafDocumentProof.kt)
  precede destructive opens. Receipts use the verified provider name after
  collision handling. Retries retain the same opaque document URI.
- **CLI.** The receiver holds the exclusive destination handle through validation.
  Windows cleanup acts on that handle. Unix cleanup also checks the name against
  the open file and refuses changed or multiply linked targets. Local
  cancellation releases the active slot and waits for started writers in the
  bounded settlement queue before reporting the received count.

### History and settings

The [history recorder](../../app/lib/feature/transfer/transfer_history_recorder.dart)
captures published receipts and terminal outcomes in both directions. An
undelivered message stores the outcome without its body.
A retry replaces the prior result in place only when its end time is newer.
[History state](../../app/lib/provider/receive_history_provider.dart) serializes
updates, retains 30 batches and counts up to 30 ungrouped legacy items separately.
Batched writes have three attempts. The recorder retries pending outgoing
snapshots on resume or after a successful outgoing write. Clearing history
also retires pending generations. Dismissing a preview preserves history.
Removing a record preserves its file.

[PersistenceService](../../app/lib/service/persistence/persistence_service.dart)
owns settings, serialization and migrations. Kaze profiles, identity, favorites,
Explorer entries and portable settings remain independent of LocalSend.
Private paths, payloads, tokens, PINs and keys must stay out of published diagnostics.
