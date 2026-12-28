# App and host

[Architecture](../architecture.md) · [Verification](../verification.md)

[Startup](../../../app/lib/config/init.dart) initializes logging, Rust, persistence,
localization, host services and isolates. [main](../../../app/lib/main.dart) mounts
the Refena container. The [startup sequence](../../../app/lib/feature/workspace/application/workspace_startup.dart)
orders permissions, listener startup, discovery and share intake. The
[bindings](../../../app/lib/provider/workspace_lifecycle_provider.dart) stop scheduling
work when the engine's container closes. A normal mobile
launch defers the first frame until listener startup settles or the loading delay
expires. A system share skips the wait.

## Workspace layout

[WorkspaceSurface](../../../app/lib/widget/workspace_surface.dart) uses logical pixels
in the current app window. Desktop windows support resizing, maximize and restore.

| Window | Navigation and content |
| --- | --- |
| Desktop, minimum 1000 × 680 | Rail, devices and transfer panes |
| Mobile, width below 600 or height below 480 | Phone toolbar and one pane. Short windows can place files and recipients side by side when each fits 232 px after insets and the 24 px gap |
| Mobile, width 600–839 and height at least 480 | Rail and one column, content sources above devices |
| Mobile, width at least 840 and height at least 480 | Rail and two panes with mobile pickers and touch actions |

The [mobile navigator](../../../app/lib/pages/mobile_home.dart) retains the page, draft,
recipients and active modal across size changes. Theme platform controls styling,
`defaultTargetPlatform` controls Flutter behavior and `dart:io.Platform` selects OS
calls. Route transitions use the shared motion settings in both directions.
The [theme](../../../app/lib/config/theme.dart) sets Material 3 Expressive typography and button variants.
[Transfer controls](../../../app/lib/widget/transfer_controls.dart) share headings, source groups and device shapes.
[Grouped rows](../../../app/lib/widget/kaze_list_item.dart) compute corner radii from the item position so long lists can build lazily.
[Tray window state](../../../app/lib/provider/tray_window_controller.dart)
follows completion of native hide and show operations.

## Selection and recipients

[Selection](../../../app/lib/feature/selection/application/selection_picker_workflow.dart) coordinates
picker results, partial failures and camera recovery. [Host adapters](../../../app/lib/util/native/file_picker.dart)
resolve metadata, clipboard input, dropped paths and directory contents.
[Imports](../../../app/lib/feature/selection/application/selection_import.dart) reserve a
[draft edit](../../../app/lib/feature/selection/domain/draft_order.dart) before the first
asynchronous read. Only a successful, nonempty replacement clears the receipt preview.
Desktop replacements respect the order of successful picks. Mobile appends combine
across categories. Pasting the same path refreshes a clipboard item's file
identity in place and leaves ordinary picks unchanged. A clear, edit, removal
or replacement invalidates older pending reads.
An empty folder or failed handoff leaves the draft intact. A drop or launch
with missing paths selects the available files and reports the omission.
A paste shortcut changes tabs only when its import succeeds on the originating page.
Back clears an idle mobile draft with Undo until replacement.

- On phones, the toolbar keeps local device details available during drafting
  and transfers. The idle banner opens the content picker. Short windows can
  place the banner beside the device list. Tablets retain their source groups.
- On a single pane, a device row opens details. The draft and system share show
  recipient avatars. System shares keep their own selection and require an explicit send.
- In the mobile [content sheet](../../../app/lib/pages/tabs/mobile_content.dart),
  the recipient heading stays mounted as the controls below it change. Done
  applies the pending choice. Back or collapsing the heading discards it.
  Editing recipients never submits a batch. With reduced motion the controls
  switch immediately.
- In the [two-pane device list](../../../app/lib/pages/tabs/transfer_device_pane.dart),
  the row and checkbox toggle selection. Star and Info act independently.
  Favorites stay in saved order. An unavailable favorite can reconnect from
  its row or the recipient strip. Group refresh checks at most three addresses
  at a time. A network change invalidates outstanding registration results.
  [Manual reconnect feedback](../../../app/lib/widget/reconnect_feedback.dart)
  combines failures by saved device. The device list uses a floating message.
  Recipient pickers temporarily replace the unavailable group label in place.
  Group refresh reports once at the end. Identity mismatches take priority
  and passive discovery stays silent.
- [Connect by IP](../../../app/lib/widget/dialogs/address_input_dialog.dart) selects a peer
  without adding a favorite by default. The optional star enables review and
  identity verification before saving a new device or changing its address.
  A saved address belongs to one device. Updating it preserves the nickname
  and any newer name reported by the device.
- An in-app draft without a recipient opens the [recipient picker](../../../app/lib/widget/dialogs/recipient_picker.dart)
  in a desktop dialog or mobile sheet. Only confirmation commits the choice and sends.
  A replacement draft, system share or active transfer invalidates the picker.
  Keep remembered checks separate from the online recipients shown on Send.
  Disable Send when all checked favorites are unavailable. A change to the draft
  or recipient identities cancels a pending press. Confirmation rechecks the
  draft and intersects the displayed recipients with live identities after
  dismissal. A later reconnection restores the check without resending.
- [Transfer panels](../../../app/lib/widget/dialogs/transfer_sheet.dart) present the same editor
  in a desktop dialog or a mobile bottom sheet, including on wide tablets.
  [Transfer steps](../../../app/lib/widget/dialogs/transfer_steps.dart) keep text input, IP entry,
  favorite editing and link previews inside the existing modal route. Back restores
  the previous step and its unconfirmed choices. Only the current download page
  can restore the receiver. A replaced page cannot close its successor's link.
  Concurrent [PIN requests](../../../app/lib/pages/transfer/router_transfer_presentation.dart)
  use the outgoing session ID, display the recipient and wait for the previous
  panel to close. Retired sessions leave the queue without requesting a PIN.
  Mobile sheets apply keyboard insets outside the step animation. The transfer
  workspace keeps its size and the editor retains focus as the keyboard moves.
  [Receive editors](../../../app/lib/util/ui/transfer_prompt_routes.dart)
  register their route with the original request before the first frame. A new
  request reusing a session ID cannot inherit or dismiss another editor.
- [Settings fields](../../../app/lib/widget/dialogs/text_field_with_actions.dart)
  keep edits local until persistence succeeds. Late name suggestions leave
  newer input intact. Switches and choices await one write at a time and
  show failures beside the affected setting.
- [Picker feedback](../../../app/lib/widget/picker_feedback.dart) stays in the active sheet.
  Cancelling or leaving the system picker busy preserves the draft. A partially
  readable Android selection keeps the usable files and identifies the omission.
  A previous selection never confirms a new pick.
  [Transfer notices](../../../app/lib/widget/transfer_notice.dart) show localized recovery guidance
  beside the affected task. Diagnostic details stay in logs.
  Transient [messages](../../../app/lib/util/ui/snackbar.dart) share the
  [floating snackbar theme](../../../app/lib/config/theme.dart) across window sizes,
  including messages with an action.
- [Loading feedback](../../../app/lib/widget/loading_content.dart) preserves the original
  action for the first 500 ms. Longer waits use a small circular progress indicator
  in the same space or a static hourglass with reduced motion. Pages and content
  areas use the expressive loading indicator.
- [Release notes](../../../app/lib/pages/changelog_page.dart) read the bundled
  [changelog](../../../app/assets/CHANGELOG.md). Localized entries in Slang use the
  exact version and source order. Untranslated releases use the bundled text.
  The [startup check](../../../app/lib/provider/workspace_lifecycle_provider.dart)
  matches an exact version first. For a host that drops the preview suffix, only
  the leading Kaze release with the same numeric version supplies it. First
  installs and migration from the same numeric version set the baseline silently.
  Local device details dismiss only the release the user viewed.
- [Transfer menus](../../../app/lib/widget/transfer_menu_button.dart) bind the trigger and menu
  to one focus node so keyboard dismissal returns to the trigger. Keep the menu and
  adjacent tooltips in separate semantics containers. While a menu is open, keep
  its trigger named and hide its tooltip so one Escape closes the menu.
  [File actions](../../../app/lib/util/ui/open_file.dart) report unavailable folders or photo
  apps without changing a completed transfer. The timed prompt leaves the screen
  before the system opens a document or the app reports that it is unavailable.
- The default device name comes from the host. Explicit names override it. Local
  nicknames use the peer fingerprint and leave trust decisions unchanged.
  [Device details](../../../app/lib/pages/device_details_page.dart) follow the LAN peer by
  fingerprint. Clipboard permission can be revoked after a disconnect or downgrade.
  Each address retains its own incoming and outgoing observations. Connection
  history loads on expansion and keeps the last result if a refresh fails.
  The header offers one refresh or retry action and copies only the displayed
  entries. Copy errors appear above the entries without closing the section.
  [Recipient selection](../../../app/lib/feature/selection/domain/recipient_selection.dart)
  requires a live HTTPS fingerprint match for remembered peers. Mobile preselects
  one remembered peer until an explicit choice. Other selections expire with the
  discovered device instance. The sender resolves the current address at dispatch.
- A [batch](../../../app/lib/feature/transfer/application/send_batch_workflow.dart) shares a source
  snapshot across recipients, with at most four concurrent sends. Full success
  clears the matching draft. Active transfers and results take precedence over
  draft rows in the [transfer section](../../../app/lib/widget/transfer_activity.dart).
  Active uploads contribute to native progress and wake locks even when the
  batch owns their completion.

## Mobile sharing

[Share intake](../../../app/lib/feature/share/application/share_intake.dart) owns the
mobile subscription for one engine. The [binding](../../../app/lib/provider/share_intake_provider.dart)
closes it on disposal. A remount retires pending reads and waits for cancellation
before replacing the subscription. iOS subscribes during initial media lookup
and processes that payload ahead of live events. A new share retires the
previous external selection before reading attachments. Readable items keep
their order. A partially readable batch reports omissions inside the share
sheet. Android TV appends the available files to its draft and reports omissions
in the workspace.
The [share coordinator](../../../app/lib/feature/share/application/share_transfer_coordinator.dart)
tracks each external draft, its sessions and host reservation independently of
the in-app draft. Only the mounted sheet generation can claim and acknowledge
its return action. Remounting a sheet cannot repeat a send or dismiss a newer sheet.

- **Android.** [KazeEngineHost](../../../app/android/app/src/main/kotlin/org/localsend/localsend_app/KazeEngineHost.kt)
  owns the engine, application channels and document workers.
  [MainActivity](../../../app/android/app/src/main/kotlin/org/localsend/localsend_app/MainActivity.kt)
  handles task transitions, permissions and URI grants. A share-only task stays
  transparent and out of Recents until promoted. Dismissing an unsubmitted
  share returns to the source. Opening Kaze from the launcher discards that
  share and preserves the in-app draft. Send transfers URI grants to the main
  activity before upload. The workspace displays progress and the result.
  Back during an active transfer moves the task to the background.
- **iOS.** Shared attachments use the same workflow. The sheet remains in Kaze
  during transfer. Return depends on acceptance and foreground state.
- **Android pickers.** [AndroidDocumentPicker](../../../app/android/app/src/main/kotlin/org/localsend/localsend_app/AndroidDocumentPicker.kt)
  owns the pending result and last location per action. Images, videos and albums
  use the [system picker](https://developer.android.com/training/data-storage/shared/photo-picker/standard)
  with a document fallback. Only selected URIs are resolved. A saved receive
  folder requires a persistent write grant.
- **Android reads.** [AndroidDescriptorReader](../../../app/android/app/src/main/kotlin/org/localsend/localsend_app/AndroidDescriptorReader.kt)
  opens documents on a bounded worker pool shared across engine restarts.
  Each upload attempt owns its pending opens. Cancellation and engine retirement
  signal the provider and discard late results. Kotlin closes unclaimed
  descriptors. Rust owns each descriptor after handoff. Thumbnail work uses
  a separate queue.
