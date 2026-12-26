# Kaze architecture

Follow the [Kaze agent instructions](../../AGENTS.md) and the existing
[dependency diagram](dependency-hierarchy.svg). Trace a change from its entry point to the
owner of the result, including what happens when the caller goes away.

## Workspaces

| Path | Responsibility |
| --- | --- |
| [app](../../app) | Flutter app (`localsend_app`), Refena state, presentation, preferences and host integration |
| [localsend_isolates](../../packages/localsend_isolates) | Typed network tasks, Dart bindings, the `rust_lib_localsend_app` plugin under `rust/` and Cargokit under `rust_builder/` |
| [typed_isolates](../../packages/typed_isolates) | Typed channels between Dart isolates |
| [core](../../packages/core) | Flutter-independent `localsend` Rust crate for discovery, HTTP, identity and WebRTC |
| [cli](../../cli) | Rust client using core for LocalSend v2 and discovery |
| [server](../../server) | Separately deployed Axum WebRTC signaling server at `/v1/ws` |
| [support/scripts](../scripts) | Platform builds, packaging and FOSS tooling |

The app uses `localsend_isolates` as its entry into the transfer stack. Keep direct
`typed_isolates`, `flutter_rust_bridge` (FRB) and plugin dependencies there. The plugin
translates between Dart and core. Keep protocol rules in core and user choices in the app.
Do not rename internal packages, channel IDs or protocol fields as part of branding.

The [pub workspace](../../pubspec.yaml) shares a root lockfile and package resolution across
the app and both Dart packages. The plugin builder and its vendored Cargokit build tool resolve
separately. The [Cargo workspace](../../Cargo.toml) shares the lockfile, target directory and
root profiles across core, the plugin, CLI and server. Cargokit builds the plugin in a separate
target directory for Flutter builds.

## Dependency direction and responsibilities

Choose a module by the responsibility it owns, not the screen from which it
was first called. An abstraction owns its rules and exposes an operation; a
caller supplies the necessary arguments and consumes the result. Moving a
method behind a forwarding wrapper that still requires a page, a raw path
and a transport token does not establish a boundary.

| Layer | Location / owner | May depend on |
| --- | --- | --- |
| Presentation | `app/lib/pages/`, `app/lib/widget/` | State, application actions, and presentation effects; page-local layout, focus, navigation and user input |
| Application / feature orchestration | `app/lib/provider/`, feature-specific use cases | Domain models, service contracts, immutable inputs and explicit effects; one owner of state and cancellation |
| Application services | `app/lib/service/` for extracted services, existing host adapters in `app/lib/util/native/` | Models, storage, network and host adapters; not concrete pages, widgets or navigation contexts |
| Domain state and contracts | `app/lib/model/`, isolate DTOs, protocol model crates | Value types, IDs, policies and result types; not presentation or platform I/O |
| Isolate dispatch | `packages/localsend_isolates/lib/src/isolate/{parent,child}/` | Typed DTOs, task services and the child lifetime coordinator |
| Task services | `packages/localsend_isolates/lib/src/task/`, shared utility adapters | Native bridge, storage and protocol APIs; no UI or isolate task/event dispatcher |
| Native protocol and platform implementation | `packages/core/`, plugin Rust API, Android/iOS/desktop hosts | Protocol state, validated file targets and platform primitives; never Flutter presentation |

Keep a stable composition point that injects services and effects rather than
having lower layers import concrete pages. Refena providers may orchestrate
multiple services and own UI-visible state; that is not a reason to move
their state into a second controller. Presentation can select a destination,
invoke a picker, render a thumbnail or ask the host to open a file. It must
not synchronously enumerate directories, write receive data, construct
transport requests, decide an upload grant or directly persist history.
Keep presentation prompts and routing in an effect adapter; a service returns
a typed result or requests an explicit decision, not a route or a snackbar.

Do not introduce an interface for every pure utility. Keep pure value
transformations near their models and physical file ownership, validation
and deletion together. Introduce a service boundary where the caller should
not know a platform API, protocol details, persistence or resource lifetime.
Use stable public imports for consumers, narrow internal imports in
implementation, and avoid circular dependencies. Generated bindings and
mappers mirror their sources; never hand-edit them to relocate an API.

### Layer compliance guard

Run the structural ratchet before changing application, transport or native
boundaries:

    node --test support/scripts/test-architecture.mjs
    node support/scripts/check-architecture.mjs
    node support/scripts/check-architecture.mjs --strict

The guard scans handwritten Dart libraries in app and both shared packages,
including package/relative imports and exports, conditional alternatives and
the effective library of every handwritten part (including mobile share
parts). It catches direct raw worker/FRB imports, lower-to-presentation and
infrastructure-to-application imports, raw filesystem/network/plugin use,
global Ref locators, critical UI reset/share/session commands and named
ownership leaks. It is a structural ratchet, not proof of behavioral
equivalence. Follow actual calls as well: do not hide the same operation
behind a renamed function or a generic state callback.

The [debt baseline](architecture-debt.json) records exact rule, source,
destination or call site, count and reason from b8931692. It is not an
approval of those dependencies. The ordinary CI invocation fails new
violations or increased counts and requires pruning removed sites with
--prune-baseline. The strict invocation fails while any debt remains:
it is the final layer-compliance gate, after dependent changes have been
migrated. Never add entries to make a regression pass. Remove a debt
entry only when the corresponding responsibility and actual call have
moved behind the correct boundary.

Narrow legitimate exceptions: the composition root initializes concrete
platform/transport bindings; native and transport adapter implementations
access their underlying host/worker APIs; the thumbnail widget may
construct its one File for rendering. Domain models can carry plain values
such as ThemeMode, Color and visual asset identities. A picker prompt
or a request to open a host file is not transfer/storage ownership.
Generated bindings/mappers are excluded as generated implementations;
every handwritten part is checked via its owning library, not ignored.
The transport provider bindings are a narrowly scoped composition point:
their sole raw barrel import explicitly shows only the parent worker provider.
The guard checks the exact import shape; importing worker commands or native
bindings there, or importing the raw parent elsewhere, still fails.
The guard and CI do not invoke device operations, diagnostics, deletion
or real application settings.


### Transfer boundaries

- Presentation invokes [named transfer session commands](../../app/lib/feature/transfer/session_commands.dart),
  rather than canceling or closing arbitrary application state itself. The
  workspace and auto-finish commands check exact session identity and current
  status. The legacy standalone ProgressPage receive-priority/re-read behavior
  is explicitly isolated as a legacy policy and documented for R1 correction;
  it has intentionally not been changed in this structural migration.
  Diagnostic settings reset is a local explicitly confirmed intent, with
  runtime reconciliation pending its separate R3 audit. Firewall commands are
  explicit support plans with visible command text; they execute only after
  the user requests the particular action, not on page construction.

- [Share intake](../../app/lib/model/share/share_intake_port.dart) supplies
  pure Android payload/URI metadata and iOS attachment paths, with the native
  plugin and Mac activation streams bound by the
  [host adapter](../../app/lib/util/native/share_intake.dart). The app engine's
  [workspace intake owner](../../app/lib/feature/workspace/share_intake.dart)
  still cancels the previous subscription before mounting a new one and
  subscribes while the initial iOS attachments are processed, delivering
  later events only after them. The original FileInfo mapper was moved
  byte-for-byte with its pure value class, preserving native decode behavior.
  The [share transfer coordinator](../../app/lib/feature/workspace/share_transfer_coordinator.dart)
  owns one attempt per external draft identity, snapshots recipients/sources,
  reserves and promotes the Android host before sending, accounts for
  created/delivered session IDs and evaluates foreground/return behavior.
  The [send batch workflow](../../app/lib/feature/transfer/send_batch_workflow.dart)
  retains the original bounded four-recipient fan-out. Native host reservation,
  promotion, release, return, background and foreground settling are hidden
  behind the handoff port; widgets only render and apply navigation effects.
  Preserve the existing Android C behavior (promote to the ordinary workspace
  once the session is created) and iOS accepted/foreground return rule.
  External shared draft references are owned with the HomePage workspace;
  neither those references nor UI dismissal are proof of native grant release.

- [Transfer history](../../app/lib/feature/transfer/transfer_history_recorder.dart)
  receives explicit incoming/outgoing history commands and batch/progress
  callbacks from the application binding. It snapshots terminal state before
  retirement, records immutable late receipts by their own batch, and never
  changes the transfer result when persistence fails. Native presentation
  progress is measured in the [application reporter](../../app/lib/feature/transfer/transfer_progress_reporter.dart)
  and sent through a [notification port](../../app/lib/model/transfer_notifications.dart);
  the platform adapter retains the existing service throttle and aggregate
  lifetime. Desktop window sleep state and cache-maintenance scheduling
  belong to application use cases, with the native operations separate.

- [TransferPresentation](../../app/lib/feature/transfer/transfer_presentation.dart)
  describes navigation, prompt and completion effects, not the rules that
  decide them. The [receive prompt model](../../app/lib/feature/transfer/receive_prompt.dart)
  binds callbacks to the exact request. [RouterTransferPresentation](../../app/lib/pages/transfer/router_transfer_presentation.dart)
  renders the existing dialogs, sheets, routes and feedback. The app's
  composition root binds it; headless workflow tests inject their own
  effect implementation, not a second transfer controller. Send and receive
  providers, WebRTC's signaling-created service and app launch arguments
  do not import concrete pages or dialog widgets. The animation provider
  owns animation state, while the [page transition](../../app/lib/widget/animations/kaze_page_transition.dart)
  owns Routerino's concrete route implementation.
- [Peer registration](../../app/lib/service/network/peer_registration.dart)
  owns first-use discovery, concurrent address/suffix probes and the policy
  to require a known peer's fingerprint. The [peer transport contract](../../app/lib/model/transport/peer_transport.dart)
  takes immutable application offers, returns accepted session/file tokens
  and typed failures, and supplies operation-scoped cancellation. Its
  [native adapter](../../app/lib/service/transport/native_peer_transport.dart)
  alone creates the Rust discovery or pinned clients, converts protocol
  DTOs, verifies the response fingerprint (including plaintext), and owns
  native hash/prepare cancellation handles. The [upload worker port](../../app/lib/model/transport/upload_transport.dart)
  queues accepted file tokens and borrowed sources, returning the original
  task ID and a typed event stream. Its [adapter](../../app/lib/service/transport/isolate_upload_transport.dart)
  owns worker health, exact-task cancellation and shared idle-only recovery;
  the application owns the session state, active-job predicate, progress,
  deadlines and history. It does not let a worker write an application provider. The first-use TLS registration
  trusts the certificate, not the body claim; known-peer prepare and cancel
  always use the client's pinned fingerprint. Dialogs receive a device or
  failure and only commit a favorite after validating their own presentation
  is still active. Device details consume the bounded
  [observation query](../../app/lib/service/transport/isolate_discovery_transport.dart).
  A dropped batch goes through the [selection use case](../../app/lib/feature/selection/dropped_selection.dart);
  the page does not classify files or enumerate directories. Host diagnostics
  and command execution are called through native adapters; the presentation
  still displays the user's chosen troubleshoot operation before running it.
- [Transfer history recording](../../app/lib/feature/transfer/transfer_history_recorder.dart)
  captures the immutable received publication or outgoing terminal file statuses,
  before a newer session can replace the active state. The history Redux owner
  retains exact receipt keys, serialized updates, bounded retry and the latest
  accepted receive preview. The recorder logs failure independently of transfer
  completion. [Notification progress reporting](../../app/lib/feature/transfer/transfer_progress_reporter.dart)
  measures accepted file bytes from the existing per-file progress state; the
  isolate [notification service](../../packages/localsend_isolates/lib/util/transfer_notification.dart)
  alone owns foreground-service registration, aggregation and lifetime.
- [Workspace state](../../app/lib/provider/workspace_provider.dart) owns the
  selected tab, startup/reading states and external-share draft; HomeTab is a
  [value](../../app/lib/model/workspace/home_tab.dart) whose labels and icons
  belong to [workspace presentation](../../app/lib/util/ui/workspace_presentation.dart).
  The HomePage invokes the [mount hook](../../app/lib/util/ui/workspace_mount.dart)
  rather than importing the pre-init composition root. The hook maps overlay,
  permission prompt and failure feedback to its mounted context. The
  [workspace lifecycle](../../app/lib/feature/workspace/workspace_lifecycle.dart)
  retains the order of permission, server start, discovery subscription and
  initial scan, share intake and version bookkeeping. The app-container
  [share intake owner](../../app/lib/feature/workspace/share_intake.dart) retains
  one mobile subscription across page mounts, cancels it before subscribing
  again, cleans first-launch cache after camera recovery (Android) or only if
  no initial attachment exists (iOS), and serializes initial and subsequent
  iOS payloads. macOS registrations and drop/share callbacks are app-start
  operations, not an Activity or page's resource. Route unmount must not
  terminate the engine/share subscription; engine shutdown remains the native
  host's existing retirement path. Legacy HomePage/state/init imports are
  compatibility exports; there is one implementation of the share actions.
- [Tray window controller](../../app/lib/feature/window/tray_window_controller.dart)
  turns native hide/show completion into the explicit owner of animation sleep
  state. During pre-init the intended hidden state exists before the container
  and its later completion targets that exact container. The native tray helper
  knows only the host operation and a required callback. macOS method-channel
  registration receives the window-show operation; the Dock icon ordinal is a
  separate native value, so preference/animation queries do not import window
  state or tray presentation through the channel.
- [PersistenceService](../../app/lib/service/persistence/persistence_service.dart)
  owns the preference store, keys, migrations, serialization and initialization.
  The Refena [binding](../../app/lib/provider/persistence_provider.dart) injects
  that same initialized service into state owners. Window geometry is a value
  model, independent of the window manager controller; native system motion
  preference lookup does not depend on UI. Existing storage formats and paths
  are intentionally unchanged.
- [Native file selection](../../app/lib/util/native/file_picker.dart) owns plugin
  calls, clipboard precedence, file conversion and typed picker failures;
  [file-picker presentation](../../app/lib/util/ui/file_picker.dart) chooses
  dialogs, labels, loading feedback and selection replacement. Lost camera
  data restores through the [selection use case](../../app/lib/feature/selection/restore_camera_selection.dart),
  not a page. [File opening](../../app/lib/util/native/open_file.dart) reports a
  typed path/content-URI result; [opener presentation](../../app/lib/util/ui/open_file.dart)
  maps an unavailable result to the existing dialog. Permission requests are
  native operations; the transfer workflow decides when they are needed.
- The [HTTP isolate contract](../../packages/localsend_isolates/lib/src/isolate/dto/http_server_contract.dart)
  contains only commands, events and immutable receipt metadata. Parent actions
  consume the contract without importing the child execution entry point.
- The [server isolate](../../packages/localsend_isolates/lib/src/isolate/child/server_isolate.dart)
  binds the native listener, dispatches tasks and maps events. Its
  [receive coordinator](../../packages/localsend_isolates/lib/src/isolate/child/server/receive_session_coordinator.dart)
  owns the accepted receive configuration, per-file queues, outstanding
  retirements and platform permits. It calls the HTTP service and storage
  services but is not itself a file system or storage provider.
- Under [receive storage](../../packages/localsend_isolates/lib/src/task/server/storage/),
  `receive_name_policy.dart` validates peer-controlled components,
  `receive_path_policy.dart` resolves directory containment and provider
  locations, `file_save_target.dart` owns exclusive targets and their proof,
  reopening, local publication and cleanup. `file_save_queue.dart` owns
  sequential attempts and retirement; `receive_work_limiter.dart`
  bounds unfinished work across worker generations. Up to 16 files can hold
  targets or await publication, with at most four platform operations. An
  unfinished checksum retry retains its reservation until cleanup or publication. `file_publisher.dart` invokes the appropriate
  platform publication and returns the actual result, including a path after
  partial post-processing failure. The old `file_saver.dart` is only a
  compatibility export, not another implementation. Only an owned target
  can authorize cleanup; no caller can create an owned proof from a raw path.
- The [HTTP route handlers](../../packages/core/src/http/server/v2.rs) validate the wire request and produce its response.
  Keep session claims, exact attempt transitions, cancellation, publication
  grant, acknowledgement, idle expiry and terminal events in the session
  [receive session runtime](../../packages/core/src/http/server/v2/receive_session.rs). Its public [event contract](../../packages/core/src/http/server/v2/events.rs) remains the same API for the bridge and CLI. The runtime owns the lock, exact-attempt guards and the detached acknowledgement coordinator; route handlers and ServerHandle invoke its operations rather than acquiring the slot lock. The Rust native writer releases and validates its target before a
  publication grant. HTTP success must follow the actual publication
  acknowledgement when the caller publishes asynchronously. History observes
  an immutable receipt; its failure cannot undo a verified publication.
- Native listeners in the process share a connection budget (64 total, eight
  per non-loopback address) and at most 16 file attempts. A writer retains
  its permit after HTTP disconnect until the handle is released. TLS, request
  headers and control bodies each have a 30-second limit. Up to four batches
  can be parsed concurrently.
- The app and CLI share the native streaming client. A file has a 90-second
  inactivity window for payload bytes, then a separate 12-minute allowance for
  receiver publication and acknowledgement. Empty chunks and duplicate progress
  do not refresh either window. The receiving side applies the idle limit to
  body reads, backpressure and the final writer result. A stalled attempt fails
  without granting publication. If the writer is still running, it retains
  the target until its own completion. Control and error bodies are bounded
  separately from file bodies.
- The CLI keeps up to four retired batches with unreported writer results.
  It attributes each result to the exact session, file and attempt. A full
  backlog declines new file batches until a writer reports its result.
- Android [KazeEngineHost](../../app/android/app/src/main/kotlin/org/localsend/localsend_app/KazeEngineHost.kt)
  owns the engine, application-context channel registrations, SAF worker lifetime
  and retirement waiters. [MainActivity](../../app/android/app/src/main/kotlin/org/localsend/localsend_app/MainActivity.kt)
  owns Activity/share task transitions, temporary URI grant handoff, permissions
  and the activity channel. [AndroidDocumentPicker](../../app/android/app/src/main/kotlin/org/localsend/localsend_app/AndroidDocumentPicker.kt)
  owns the pending picker result and its per-Activity last locations; the host
  forwards Activity results after its Flutter superclass and observes only whether
  a picker is pending before dismissing a share. [AndroidHostFileOperations](../../app/android/app/src/main/kotlin/org/localsend/localsend_app/AndroidHostFileOperations.kt)
  owns read-only descriptor handoff, media scan and native folder/gallery entry;
  SAF write ownership and proof remain exclusively in AndroidSafReceiver and
  SafDocumentProof. Shared file metadata and UTC formatting are independent of
  Activity, as is system animation lookup. Keep activity-context launches and
  application-context handlers distinct. These boundaries do not imply that an
  abrupt Activity recreation, vendor photo picker or actual provider grants
  have been exercised on a device; those require device tests.

### Migration and verification

The application presentation, picker/openers, preference implementation, history
recording, notification measurement and Android host responsibilities above are
composed separately. [Restarting the configured listener](../../app/lib/feature/network/restart_configured_server.dart)
repairs settings, then refreshes discovery/IP state; the settings form receives
bound values before persistence through its explicitly injected callback.
[Reveal targets](../../app/lib/util/native/open_folder.dart) translate lexical
local paths and Downloads content URIs once; history and the completion dialog
select actions from that result, without opening or reading files to classify it.
[History timestamp presentation](../../app/lib/util/ui/history_entry_presentation.dart)
formats local dates from a UTC receipt; the persistence model has no UI context.

Review dependency direction, not just whether a file moved:

- Providers, services, feature use cases, domain models and native adapters
  must not import/export concrete `pages/`, `widget/`, `util/ui/` or Routerino,
  including relative imports. They do not own `BuildContext` or a `Widget`.
- Pages invoke selection, open/reveal, restart and transfer actions. They
  should not import native file, socket, HTTP, isolate-dispatch or generated
  transport APIs. Thumbnail widgets may render `FileImage` or an asset handle;
  this is presentation, not directory enumeration or receive storage. A progress
  page may display an `AssetEntity`, and selection models retain that native
  asset handle for thumbnails. Preference models retain `ThemeMode`/`Color`
  value types; these are not widget dependencies. Filename prompts consume the
  existing pure Rust filename validator, not a duplicated naming policy.
- HTTP, discovery and upload commands/events have separate typed contract
  libraries under `src/isolate/dto/`. Parent actions consume those contracts;
  only parent composition imports worker entrypoints. The shared SyncState
  value and its unchanged generated mapper are in the DTO layer. The child
  discovery dispatcher adapts authoritative synced values into an immutable
  DiscoveryConfig snapshot getter and server-running transition stream.
  DiscoveryService owns the native listener/bind/restart/stop without a Ref or
  import of child state. The adapter-only transport contracts barrel exposes
  worker messages, while the narrower upload-events barrel exposes pure file
  observations for application deadline/semantic handling. The old worker
  and isolate exports remain compatible, with a single implementation.
- Discovery, WebRTC, CLI and signaling already separate protocol/core or
  service ownership from presentation. Avoid renaming or rewriting those
  coherent boundaries just for a directory tree.

Windows local NTFS and ReFS receives use an authenticated
[process journal](../../packages/localsend_isolates/rust/src/api/receive_journal.rs)
under the app's private local data directory. Reservation and reopening bind
the approved parent, staging directory and file to their physical identities.
Publication renames the verified open handle without replacing an occupied
name. Startup inspects authenticated records from dead processes only. It
never scans destination directories for cleanup candidates. Live leases,
unknown files, extra occupants, hard links, replaced objects, unreadable
records, verified copies and ambiguous complete files are retained. An
explicitly failed attempt can be discarded only after writer release. An
unmarked interrupted write additionally requires a durable writer contract
and a size strictly below the expected length. Unsupported volumes and other
platforms do not run crash-time path deletion.

The CLI keeps its exclusive destination handle through validation. On Windows
cleanup uses that handle. On Unix it also checks the linked name against the
open file and refuses changed or multiply linked objects.

Real Activity recreation, vendor-grant handoff and foreground service timing,
large/repeated transfers, cancellation, device discovery and restart still
require integration and emulator/desktop checks, not just mocked fixtures.

Migrate a complete responsibility at a time. Preserve external protocol,
public actions, user-visible state, settings, and the exact cancellation and
publication ordering. Keep one state owner and one implementation of each
storage policy. Verify the affected callers, actual native loopback and
failure paths before another migration. The final emulator/desktop transfer
and restart checks are distinct from unit, widget, native loopback and static
checks. Device-specific behavior that was not exercised remains unverified.

## App and host

- [preInit](../../app/lib/config/init.dart) sets up logging, Rust, persistence, translations,
  host services and isolates. [main.dart](../../app/lib/main.dart) mounts the Refena container
  and handles lifecycle events. Preserve resume checks for the Android listener and cleanup on detach.
  A regular mobile launch defers presentation of the first frame until the receiver has
  started or the loading delay expires. Shares bypass this wait. The first discovery scan
  waits for the listener to bind before it can report an empty result.
- Keep layouts, focus and page state in `app/lib/pages` and reusable controls in `app/lib/widget`.
  Dispatch actions to the existing providers. Use `NotifierProvider` for notifier state and
  `ReduxProvider` for action-driven state, including the parent isolate. Keep send sessions in
  [SendNotifier](../../app/lib/provider/network/send_provider.dart) and incoming requests in
  [ServerService](../../app/lib/provider/network/server/server_provider.dart) and its controllers.
- Use `Theme.of(context).platform` for Material styling, `defaultTargetPlatform` for lower-level
  behavior and `dart:io.Platform` for real OS calls. A Flutter test can simulate another platform.
  Keep platform capabilities behind `app/lib/util/native` and the platform hosts. Contain legacy
  Material interop for palettes and pickers in [plugin_material.dart](../../app/lib/util/ui/plugin_material.dart).
- [KazePlatform](../../app/lib/util/native/platform_check.dart) groups Windows, macOS and Linux
  into a resizable desktop workspace with a rail and two panes. The default and minimum
  window size is 1000 × 680 logical pixels. On Android and iOS, including iPadOS,
  [workspace sizing](../../app/lib/widget/workspace_surface.dart) uses the current app
  window in logical pixels. Below 600 wide or 480 high, keep the phone toolbar.
  In short windows (under 480 high), pair the file list with the device controls
  when each side fits at least 232 after safe areas, padding and the 24-pixel gap.
  Keep the send actions in reach while the file list scrolls. Fall back to a
  single column in narrower spaces. At 600 × 480 and above, show the shared rail
  with a centered column. From 840 wide with the same minimum height, use the
  desktop device and transfer panes. TV retains its focus behavior.
  Keep the [mobile navigator](../../app/lib/pages/mobile_home.dart) and draft recipients
  mounted across resizes. A modal owns input until it closes. Keep mobile pickers,
  sharing and touch actions at every width. On a single-pane tablet, show all content sources
  above nearby devices so discovery never pushes file selection below the fold.
  Use the app's `material_ui` page theme for detail routes, including Routerino pushes.
  The motion scope handles reduced motion for both navigation directions.
  A successful desktop pick, drop or paste replaces the batch. Phones allow selections across
  categories. Back clears an idle phone draft and offers Undo until another draft replaces it.
  Keep Explorer receive-here requests out of the send selection.
  While a transfer or its result is visible, show its file rows instead of the editable draft.
  Keep the draft and recipients intact until the session closes. The idle desktop pane shows
  either the selection or the latest receipt. Hiding a receipt does not delete history.
  Show nested filenames above their relative folder, leaving wire paths and message text intact.
- On the single-pane mobile home screen a device row opens details. Single-pane drafts and
  system shares already show recipient avatars inline. Keep Send disabled there until a recipient is selected.
  Desktop and two-pane tablet layouts share [the device pane](../../app/lib/pages/tabs/transfer_device_pane.dart).
  Group online favorites first. The header star opens all favorites. Picking a favorite adds
  it to the current selection and never sends or deselects it. The row and checkbox toggle
  selection. The row star and info button never select a recipient. Show the IP below the label when available.
  Center a lone label at the same row height. With no recipient selected, Send opens the horizontal
  avatar picker in a bottom sheet on tablets and a dialog on desktop.
  Keep edits local until confirmation. Dismiss the picker if the draft changes or a transfer starts.
  Reuse only previously selected HTTPS fingerprints found in live discovery. Resolve addresses
  at send time. Other selections are limited to the original discovered device instance.
  A batch uses the same file snapshot for each recipient. Clear the matching draft only after
  all recipients succeed.
- Advertise the system device name by default and preserve explicit user names. Peer nicknames
  belong to this profile and are keyed by fingerprint. They do not alter discovery payloads,
  favorites or automatic acceptance. History retains the displayed name at receipt time.
- The phone and desktop use the same [transfer controls](../../app/lib/widget/transfer_controls.dart)
  and [device rows](../../app/lib/widget/list_tile/device_list_tile.dart). The phone keeps media access
  behind explicit source actions. Android intents and iOS shares carry a separate selection on `HomePageVm`.
  Only the share that opened the current sheet may dismiss it. Background completion must preserve
  any in-app draft. Android can return to the source once the foreground service starts.
  iOS keeps the sheet in Kaze while the transfer is in progress. On Android the shared
  activity supports transparency on first launch and on subsequent intents. Keep selection
  state through the sheet route's exit animation. On Android keep the surface transparent
  until the task stops, or the return is declined or interrupted. Check ownership again
  before showing the in-app draft. Exclude a task started solely for sharing from Recents
  until a normal launch. A share on an existing home task preserves its Recents entry.
  An explicit launcher tap discards an outstanding external share, even if its URIs are
  still loading. An ordinary resume must preserve it and the in-app draft.
- On Android use the [system photo picker](https://developer.android.com/training/data-storage/shared/photo-picker/standard)
  for images, videos and mixed albums. Request the albums tab where supported. Let AndroidX
  fall back to the document picker with the same media types. Do not require library or
  location permissions. Resolve only selected URIs on the document queue, using the same
  metadata reader as external shares. Keep readable items if one grant fails.
- Open the Android folder picker at the last selected location for that action, defaulting
  to Documents on Android 11 and later. Read the selected tree on the platform background
  queue. Only a saved receiving folder needs a persistent write grant.
- Android content URI previews use the platform thumbnail queue, separate from the original
  file stream. Scroll only requests nearby previews. Failed previews fall back to an icon
  without changing the selected URI, file size or modification time.
- Use the [transfer section](../../app/lib/widget/transfer_activity.dart) for native sends
  and accepted files. Desktop confirmations use a dialog and phone confirmations use a
  bottom sheet. Keep progress, destination and results inside the transfer workspace.
  Auto-finish must close only the completed session, even after switching tabs. Changing
  the send mode must leave incoming progress intact.

## Isolates and lifetimes

[IsolateSetupAction](../../packages/localsend_isolates/lib/src/isolate/parent/parent_isolate_provider.dart)
creates three child connections for discovery, HTTP upload and the HTTP server. Use
[parent actions](../../packages/localsend_isolates/lib/src/isolate/parent/actions.dart) and
[sync actions](../../packages/localsend_isolates/lib/src/isolate/parent/actions_sync.dart).
Publish `IsolateSyncServerStateAction` before the start task. Child entry points handle messages
and isolate state. Parent and child share the typed [HTTP server contract](../../packages/localsend_isolates/lib/src/isolate/dto/http_server_contract.dart),
not each other's execution. Keep [task services](../../packages/localsend_isolates/lib/src/task/README.md)
free of isolate coordination.

Scope progress and results by session and file ID. Recheck ownership after asynchronous work,
including permission prompts and destination changes. Late events cannot update a replacement
batch. Give each stream, subscription, timer, isolate, server and file descriptor one owner.
Handle rejection, disconnect, cancellation, restart and shutdown without leaving pending
responders or ports in use. Keep slow I/O outside shared locks where possible. Bound pending
work and stream file contents instead of buffering a whole batch.

## HTTP and peer identity

The [application server event router](../../app/lib/feature/transfer/app_server_event_router.dart)
dispatches the pure observations to the incoming and web workflows, discovery,
outgoing remote cancellation, desktop activation or listener recovery. The
[semantic session owner](../../app/lib/feature/transfer/server_session_owner.dart)
is composed exactly once with ServerService's state storage: incoming and web
workflows receive distinct interfaces for their own transitions, with exact
receive session identity, and neither can obtain Ref or an arbitrary state
setter. The same owner preserves other server properties. ServerService
continues to own the single event subscription, first started event, startup
failure synchronization and stop ordering. The receive prompt binding is
session-bound at composition, not in the incoming workflow.
The [shared server events and receive config](../../packages/localsend_isolates/lib/server_events.dart)
contain semantic device/file values, exact session/file/batch IDs, publication
receipts, and a distinct verified sender fingerprint. The
[child projection](../../packages/localsend_isolates/lib/src/isolate/child/server/server_event_projection.dart)
exhaustively converts native FRB events. Exact attempt IDs, writer grants,
acknowledgements and queue retirement stay with the existing native receive
coordinator, and the publication and progress events still originate there.
No app controller receives a Rust-generated DTO. The
[server transport port](../../app/lib/model/transport/server_transport.dart)
accepts semantic start/stop and session decisions plus web labels/mode/source.
Its adapter converts browser payloads and resolves Android file descriptors
only for the requested source; missing sources fail the exact web request.
The previous isolate export continues to export these event/config values for
internal compatibility, with their native representations intentionally no
longer needed by the app.

[HTTP server](../../packages/core/src/http/server/mod.rs) uses `start_with_port` with separate
v2, web and internal configurations. Kaze uses v2, with no v1 routes. `ServerConfigV2` carries
`pin`, `verify_checksums` and `event_tx`. Web sharing selects disabled, download or upload
mode. Browser uploads use v2. Web downloads have their own events. Changing a receive or web PIN
requires restarting the server. Keep the internal `show` endpoint token-protected.

- Extend the relevant event channel. [ServerEventV2](../../packages/core/src/http/server/v2/events.rs)
  handles registration, upload decisions, file targets, aborts, cancellation, session end and
  listener failure. The app decides acceptance, including quick save. The core allows one
  active upload session. Preserve `PendingSessionGuard`, `UploadGuard` and `PendingWebSessionGuard`
  so an abandoned request releases its slot.
- [start_server](../../packages/localsend_isolates/rust/src/api/server.rs) exposes an opaque
  `RsHttpServer`. Its listener merges the channels as `RsServerEvent` and keeps one-shot
  responders in Rust. The [server isolate](../../packages/localsend_isolates/lib/src/isolate/child/server_isolate.dart)
  translates events for Dart. The app routes them to `ReceiveController` and `SendController`.
  Check the remote session and peer before acting on a remote cancellation.
- A browser can fetch one file with the v2 download endpoint or submit repeated `fileId`
  fields to Kaze's `POST /api/localsend/v2/download-archive?sessionId=…` extension. Both
  require the accepted session and matching peer IP. The [ZIP writer](../../packages/core/src/http/server/web/archive.rs)
  resolves IDs against the offer, streams one source at a time and stops when the browser disconnects.
- TLS normally requires client certificates. Web sharing allows browser clients without one.
  Use `event.senderFingerprint` for sender matching. Under TLS it is the uppercase
  SHA-256 fingerprint of the client certificate or null for an anonymous client. Never match
  anonymous clients to favorites. Plain HTTP fingerprints are self-reported. Do not substitute
  the payload's `info.fingerprint` for the event identity. Keep the registration and upload
  checks against the certificate in core. Browser pages live in [core assets](../../packages/core/assets/web).

## Discovery

The [discovery port](../../app/lib/model/transport/discovery_transport.dart)
owns the typed listen/scan/announcement/observation and bounded logs API;
worker actions, connector availability and the five-second query deadline
live in its [adapter](../../app/lib/service/transport/isolate_discovery_transport.dart).
The [worker configuration port](../../app/lib/model/transport/worker_configuration.dart)
takes application-owned settings/device/identity/server snapshots; its adapter
checks the previous worker snapshot, publishes actual changes and owns worker
disposal. No transport implementation receives an application Ref, reads a
presentation provider, or decides which result to display. Restart reconciliation
is an application feature rather than a transport operation.

On phones and desktops the initial scan starts after subscribing to discovery.
Queue favorite probes until the listener binds. Only show the empty state once that
scan has finished. Only a normal mobile launch defers the first frame.

[Multicast](../../packages/core/src/multicast/mod.rs) announces over UDP using protocol v2.2.
Replies register over HTTP. Preserve per-interface IPv4 sockets, loopback for same-host peers,
self filtering and the optional IPv6 group (`DEFAULT_MULTICAST_GROUP_V6`). Carry the interface
scope of link-local `PeerIp` addresses through the HTTP reply, for example `fe80::1%3`.
The [discovery store](../../packages/core/src/discovery/store.rs) deduplicates by fingerprint.
Once pinned HTTPS verifies a device, discard its plain HTTP channels and ignore later plain
observations of that fingerprint. A heard but unreachable device is not a transfer target.

## Files and profiles

[Selection sources](../../app/lib/model/selection_source.dart) return common
CrossFile values. Native directory traversal, original metadata, launch/share
argument parsing, dropped-path classification and installed APK queries live
in the host adapters. The reducer combines and deduplicates selection only;
the [workspace coordinator](../../app/lib/feature/selection/workspace_selection_coordinator.dart)
explicitly handles successful nonempty replacement of the current receive
preview and preserves existing Undo and legacy cache scheduling. A separate
[source reference owner](../../app/lib/feature/selection/source_references.dart)
tracks draft and session paths, including distinct sessions referencing the
same source. These application references are not native writer-retirement
proof or authorization to delete any file. The existing cache policy has not
been corrected in this structural step; active native sources, URIs, leases
and durability-uncertain publication remain separate safety work.

The native host owns directory validation and directory-picker capability
selection, the actual Rust filename and identity policy, loopback probes,
network interface enumeration and the optional Wi-Fi address query, and
materialization of selected in-memory web sources. Presentation passes the
Android SDK capability to the picker explicitly; the host no longer reads
a Refena scope. Shared network filter expressions are pure values/rules with
their existing compatibility export. The one-shot Explorer launch flag is
a model value shared by the host and application, not owned by live receive
state. No new file deletion, cache, permission or network policy is introduced.

- Treat filenames supplied by a peer as untrusted relative paths. Keep directory and filename validation,
  link containment and collision handling in the
  [receive storage policy](../../packages/localsend_isolates/lib/src/task/server/storage/receive_path_policy.dart)
  and [owned target](../../packages/localsend_isolates/lib/src/task/server/storage/file_save_target.dart).
  A fresh transfer must not overwrite an unrelated file. Only retry the same file against
  its own validated target. Rust writes to the reserved handle, private staging path or Android file descriptor.
  Android 10+ uses a pending MediaStore row for system Downloads or the corresponding media
  collection. Publish only after verification. A user-picked folder uses its document tree.
  Use `prepareFileSaveTarget` for a new file and `reopenFileSaveTarget` for a retry.
  Queue cleanup behind the last ungranted writer when a session ends. A granted or
  durability-uncertain target is retained and its queue can retire without waiting for the
  platform operation. Discard only incomplete, proven-owned work files or pending media rows.
  Never remove a verified copy if publication fails.
  Preserve the received copy if gallery import fails and report the actual fallback destination.
- The [one-shot folder](../../app/lib/provider/next_receive_folder_provider.dart) belongs to the
  matching accepted file batch. A decline, message, anonymous request or stale acceptance must
  leave the current choice intact. It does not change quick save or the default folder.
  Keep [the current batch and saved history](../../app/lib/provider/receive_history_provider.dart)
  separate. Store up to 30 receive batches, grouping completed items under a local identifier.
  Keep up to 30 legacy receipts without an identifier in a separate list. Count these
  by item only. Removing a history entry does not grant permission to delete the received file.
- [Persistence](../../app/lib/provider/persistence_provider.dart) owns Kaze settings and migrations.
  Keep the Windows profile, portable settings, Explorer entries and Android app identity separate
  from LocalSend. Preserve preferences, identity, favorites and history across upgrades.
  Only clean up the operation's own scratch data. Keep payloads, private paths, tokens, PINs,
  private keys and identifying logs out of fixtures, commits and published diagnostics.


The dormant WebRTC path stays disabled. Its application-facing signaling
stream carries immutable peer/session events and an opaque offer capability;
only the native adapter owns the SDP, the native receiver/connection handles,
and ephemeral identity generation. Existing compatibility names denote app
contracts, not generated bindings, so provider state cannot expose a native
connection or a temporary private key. Persistent identity, selected STUN
servers, all status/error variants, and file metadata are forwarded unchanged.
Synthetic adapter tests deliberately never connect to the signaling endpoint.


File selection is an application workflow with native source capabilities and
an explicit presentation port. The native picker host owns camera, per-item
Android URI and tree reads, legacy permission, directory selection, clipboard,
and lazy file/APK conversion. The workflow selects the original platform
branch, keeps the ordered commit and partial-selection/error policy, and is
also used to restore lost camera data without a page. The UI supplies the
captured navigator for loading, the visual asset picker (selected handles
become lazy host readers), message/app prompts and translated feedback only.
The APK page invokes the same application commit command. Sequential conversion
and desktop replacement on successful non-empty selection remain owned by
the existing selection state; the host does not mutate it. Android grants and
URI retention, selection/retry history, and the sharing task/engine behavior
are not changed by this extraction. The strict architecture guard checks
picker host calls, direct UI conversion/selection dispatch, and the workflow's
absence of a global locator or presentation context; positive and negative
fixtures accompany those checks.


A share attempt retains its draft, session and native reservation identity
across presentation remounts. Navigation ownership is shorter lived: the
sheet attaches an opaque presentation generation, which can claim a single
return effect. Resolving a claim rechecks the same generation after any
foreground await. Dropped effects release only their original claim; the UI
acknowledges its exact resolved effect at the point of navigation. A consumed
claim remains latched until detachment to prevent duplicate pops. Neither a
stale async callback nor a previous sheet's detachment can consume or release
a newer claim for the same draft. This does not change Android C promotion,
the session/accepted criteria, the iOS foreground decision or the native
reservation lifecycle.


Standalone progress routes now bind both direction and exact session ID.
Their files/status come from the same matching snapshot; an unrelated
receive session never overrides an outgoing page. Confirmation captures
the original identity and decision, rechecks it after the dialog, and can
only cancel/close that session. An absent or incomplete progress map does
not certify completion; automatic finish requires the exact successful
terminal session and nonempty finished/skipped file state. Navigation
retires only its own route. Prompt/options routes have presentation-only
handles keyed by direction, session ID and role; replacing a waiting prompt
or dismissing old receive options does not pop other sessions' routes.
Incoming cancel/close also require the expected ID at the workflow owner;
a failed transport cancel or reverse notification does not prevent the
matching local notice/progress retirement. No cache or file cleanup policy
is introduced.


A send-mode preference change is not cancellation. The command snapshots
the previously terminal outgoing IDs before persistence and, after the
change, retires only those still-terminal results through the normal
history path. Active or newly created work retains task/session identity,
notifications, progress, source references and local selection. A result
that became active again after a retry cannot be silently closed by a
stale mode or selection action.


In the standalone/TV send surface, inspectable sessions have their own
session-ID progress rows, independent of discovery and the selected send
mode. Tapping such a row opens that exact waiting/progress route rather than
starting another upload; the normal device path rechecks active peer
ownership too. Known peer fingerprints take precedence over reused IPs.
The original send background policy survives later mode changes. A settings
archive plan retains immutable terminal snapshots, not just IDs: if the
same ID went through retry and reached another result before preference
persistence finished, that new result is not retired by the old plan.


Quick-receive completion likewise carries the exact incoming session ID.
Its progress route is registered under that ID. Completion retires only
this route, not the navigation stack. If that route was current, the
existing timed open-file prompt can follow it; if another route is on top
or the matching route has already gone, a brief passive completion
notification exposes the original explicit open/gallery/folder action.
No unrelated outgoing route or live transfer is retired or obscured by
a new root page.


The outgoing session owner now commits its semantic terminal status and a
stable end time before any successful background retirement or foreground
Done. History snapshots capture all exact per-file outcomes immediately
at terminal transition, including early refusal, transport error and
neutral cancellation; a later view close is only an idempotent replay.
A new retry result has a later end timestamp for the same local batch,
which replaces its prior snapshot in the same historical position. Older
or identical snapshots never overwrite it. Outgoing writes use the same
serialized history queue and bounded three attempts as receive receipts.
An exhausted write retains the exact immutable snapshot in the recorder
for explicit in-process retry and reports the write failure separately
from the transfer result. This is not crash recovery; retention across
restart and explicit history-clear recovery policy remain the separate
durability audit. The unrelated prepare-response (204/accepted map) and
native attempt/receipt protocol validation remain separate functional
boundaries.


Prepare response truth is an application outcome, not a status guess.
Only a 204 for one full, UTF-8 byte-length-matching inline text offer is
delivery; ordinary 204 is a neutral decline/skipped result, never a
delivered callback, remembered recipient or consumed draft. A 200 contains
a nonempty valid session ID and accepted map with nonempty tokens, each
exactly among offered IDs. Valid partial acceptance records only actual
uploaded files as finished and each unaccepted file as skipped. Malformed
status/body/IDs/tokens produce failure without creating an upload worker;
only a usable exact remote ID from the selected peer may be canceled.
The application also rejects inconsistent incoming file map key/DTO IDs
or empty maps before replacing a valid receive or resolving destinations.
No preview smaller or larger than its declared UTF-8 bytes becomes a
whole inline receipt. Native client ingress/response and bounded cancel
validation are independent additional protections.


Native v2 prepare ingress rejects blank/mismatched map keys and duplicate
logical DTO IDs before claiming a slot. An invalid accepted decision is
not converted into false empty/partial success; the exact pending slot is
retired and its abort sent to the matching application session. The native
client validates both HTTP status and offered/accepted identities and bounds
response-body reads independently of the human decision wait. It may attempt
one exact retirement for a parsed invalid response on the same HTTP peer or
a pinned HTTPS peer; failed/unconfirmed retirement is reported, and never
inferred from a successful-looking header. Cancellation has a five-second
total request/ack deadline, checks status, and drains the bounded complete
acknowledgement. These are control-request limits, not an overall healthy
large-file upload deadline. Publication grants/receipts and file ownership
are unchanged by this protocol validation.
