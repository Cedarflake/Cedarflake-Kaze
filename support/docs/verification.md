# Development and verification

## Choosing checks

| Change | Automated checks | Integration checks |
| --- | --- | --- |
| Documentation | Relative links, anchors, paths, UTF-8 and whitespace | Commands against the current tree |
| Module boundaries | Architecture tests and strict scan | Caller, state owner, error and cancellation paths |
| Selection, settings or history | Model and provider tests | Isolated profile, saved data and restart |
| UI or localization | Widget tests, locale compilation | Actual page, focus, touch, long text, scaling, motion and both themes |
| Paths, storage or bridge | Isolate tests with disposable files, native library tests | OS grants, bytes, timestamps, failure, cancellation and retry |
| Discovery, HTTP, web or TLS | Core tests with `full` | Peer or browser, refusal, disconnect and reconnect |
| Shared contracts or startup | Analysis and tests of affected packages and consumers | Host initialization, shutdown and restart |
| Packaging or CI | Affected jobs and target builds | Installed identity, licenses, version and upgrade |

[CI](../../.github/workflows/ci.yml) checks dependency boundaries, formatting,
analysis, Flutter tests, Rust and packaging metadata on pushes and pull requests
to `main`. Device checks run separately.

## Test ownership

| Subject | Location |
| --- | --- |
| Domain rules and use cases | `app/test/unit/{model,feature}/` |
| State, adapters and utilities | `app/test/unit/{provider,service,util}/` |
| Flutter interactions | `app/test/widget/` |
| Transfer tasks and mappings | `packages/localsend_isolates/test/{task,util}/` |
| Rust internals | Unit tests beside the implementation |
| Protocol scenarios | `packages/core/tests/<scenario>.rs` |

Dart suites use `<subject>[_<scenario>]_test.dart`. Cases describe an action
and an observable result. Reuse fixtures from the nearest shared support
directory. Keep generated mocks with their declarations. Executable suites
must be independently discoverable.

Prefer event-driven assertions with bounded timeouts. Cover distinct failure
and recovery paths. Parameterize equivalent inputs. Avoid fixed delays and
tests tied only to wording, icons, colors or spacing. After moving a suite,
compare discovered cases including parameterized variants, update references
and run dependent tests. Report skips separately.

## Toolchains and generation

[Flutter](../../.fvmrc) and its bundled Dart use the shared SDK or FVM.
[Rust](../../rust-toolchain.toml) uses the workspace toolchain. Check versions,
free space and active builds before local builds. Run heavy tasks serially.
Preserve shared SDK checkouts and locks.

The [pub workspace](../../pubspec.yaml) shares a root lockfile. Run
`flutter pub get --enforce-lockfile` in `app/`. Intentional dependency changes
use `flutter pub get` with lockfile review. The vendored
`packages/localsend_isolates/rust_builder/cargokit/build_tool` resolves separately.
The [Cargo workspace](../../Cargo.toml) shares the lockfile, target directory
and profiles. Flutter plugin builds use Cargokit's target directory.

| Input | Working directory | Command |
| --- | --- | --- |
| App models, assets, mocks | `app/` | `dart run build_runner build` |
| [Translations](../../CONTRIBUTING.md#translations) or [Slang config](../../app/slang.yaml) | `app/` | `dart run slang` |
| Isolate models and Freezed unions | `packages/localsend_isolates/` | `dart run build_runner build` |
| [Bridge API](../../packages/localsend_isolates/flutter_rust_bridge.yaml) | `packages/localsend_isolates/` | `flutter_rust_bridge_codegen generate` with the [pinned version](../../packages/localsend_isolates/rust/Cargo.toml) |
| [Mascot](../branding/Kaze-CF.svg) or [banner](../branding/banner.svg) | Repository root | `pnpm -C support/branding install --frozen-lockfile` then `pnpm -C support/branding generate` |

Review regenerated files with their inputs. Keep unrelated output intact.
The app and isolate formatters use 150 columns and preserve trailing commas.
`dart_mappable` uses `fromJson` / `toJson` for maps and `deserialize` /
`serialize` for strings. Check generated icons at small sizes, including
monochrome, adaptive crops and Dock badges. [Screenshots](../readme/images/README.md)
are separate assets.

## Example checks

### Repository root

```sh
node --test support/scripts/test-architecture.mjs
node support/scripts/check-architecture.mjs --strict
cargo test --locked -p localsend --features full --lib --test connections --test v2_receive_deadlines --test v2_server
cargo clippy --locked -p localsend --features full --all-targets
cargo test --locked -p server
cargo test --locked -p kaze-cli
cargo test --locked -p rust_lib_localsend_app --lib
cargo build --locked -p rust_lib_localsend_app
```

Core has no default features. The full protocol suite runs with
`cargo test --locked -p localsend --features full`. On Windows, the focused
command above binds only loopback addresses. Multicast and interface discovery
use separate LAN listeners that can trigger Windows Firewall prompts. CI covers
those targets. Format only affected handwritten Rust files.

### `app/`

```sh
dart format --output=none --set-exit-if-changed lib/provider/receive_history_provider.dart
flutter analyze
flutter test test/unit/provider/receive_history_provider_test.dart test/unit/provider/next_receive_folder_test.dart
flutter test test/widget/receive_page_test.dart test/unit/i18n_test.dart
```

For [transfer boundary changes](architecture/migration.md), run the relevant
groups from `app/` with `flutter test --no-pub -j 1`. Use the same bridge library
for the before and after runs.

| Concern | Suites under `test/` |
| --- | --- |
| Session decisions, PIN cancellation and delayed replies | `unit/feature/send_negotiation_test.dart`, `unit/feature/remote_send_retirement_test.dart`, `unit/provider/send_provider_test.dart`, `unit/service/native_peer_transport_test.dart` |
| Draft edits and recipient identity | `unit/feature/selection_source_test.dart`, `unit/feature/selection_picker_workflow_test.dart`, `widget/native_transfer_test.dart`, `widget/legacy_send_mode_test.dart` |
| Favorites, reconnection and manual addresses | `widget/favorites_workspace_test.dart`, `widget/favorite_dialog_test.dart`, `widget/favorite_edit_dialog_test.dart`, `widget/favorite_duplicate_test.dart`, `unit/provider/favorites_provider_test.dart`, `unit/provider/nearby_devices_provider_test.dart`, `unit/service/peer_registration_test.dart`, `unit/service/persistence_service_test.dart` |
| Startup, discovery and system sharing | `unit/feature/workspace_lifecycle_test.dart`, `unit/provider/nearby_devices_provider_test.dart`, `unit/feature/workspace_share_intake_test.dart`, `unit/feature/share_transfer_coordinator_test.dart` |
| Receive selection, publication and listener replacement | `unit/provider/receive_prepare_identity_test.dart`, `unit/provider/receive_publication_receipt_test.dart`, `unit/feature/server_subscription_test.dart`, `unit/service/restart_configured_server_test.dart`, `widget/receive_page_test.dart` |
| Retry, cancellation and history | `widget/progress_session_identity_test.dart`, `unit/provider/receive_history_provider_test.dart`, `unit/service/transfer_reporting_test.dart` |

### `packages/localsend_isolates/`

```sh
flutter test test/task/server/file_saver_test.dart test/task/server/file_saver_traversal_test.dart
flutter test test/task/server/cancel_session_repro_test.dart test/util/rust_test.dart
```

PR and full release checks build and test the Rust bridge before Flutter.
For local builds, run `cargo build --locked --lib -p rust_lib_localsend_app`
from the workspace root. Set `FRB_DART_LOAD_EXTERNAL_LIBRARY_NATIVE_LIB_DIR`
to the absolute path of `target/debug/` or the directory containing the packaged
host library for the same revision. Both suites fail if the configured library
is missing. Without the variable, only tests that support the default debug
path can run native code. Check the skipped count in both suites.
`flutter test` runs a package's full suite. `--plain-name` filters by case.

## Real transfers and UI

For unattended layout checks, run `flutter test --no-pub -j 1 test/widget`
from `app/` after setup. The widget suite uses local fixtures for the workspace,
device details, PINs, file selection, receive editors and system setting failures.
Keep interactive launches separate so a firewall prompt, native picker or emulator
window cannot interrupt the run. Leave system permissions unchanged.

Use controlled peers, disposable directories, an isolated profile and an available
port. Preserve live sessions, firewall rules, shell integration and default folders.
Record the build, host and test environment. Close listeners and handles before
removing test data.

| Flow | Checks |
| --- | --- |
| Transfer | Accept, decline, cancel mid-stream, retry and start a new batch. Compare bytes, modification time, destination and history. Include duplicate names, nested folders and lost permissions |
| Clipboard | Use isolated clipboards. Verify opt-in on both peers, mixed selection, revoked consent, blocked formats, incomplete batches, source timestamps and expiry after restart. Retain in-use, replaced and untracked files. Check that a busy item stops retrying. |
| One-shot receive | Message, refusal, replacement and acceptance. Verify the following batch uses the default folder and the current preview stays independent of history |
| Desktop | Minimum size, maximize, restore, saved placement, rail and both panes. Check progress, keyboard focus, cancellation and reduced motion |
| Windows | Fresh portable launch, discovery without a location prompt and excluded interfaces. Exercise both Explorer actions with Kaze stopped and running |
| Windows accessibility | Hover a nested filename in history, then open its menu. Check the native accessibility tree for named actions before and after scrolling. Hover the trigger again and press Escape once. Repeat for the one-shot folder and link settings. Check for focus loss and AXTree errors |
| Mobile | Cold launch without an existing process, service or task. Check the first frames, system Back, touch targets, picker cancellation, empty and nested folders |
| Android sharing | Dismiss a cold gallery share and inspect Recents. Reopen from the launcher with an in-app draft and a pending share. Send with Kaze closed and already running. Rotate the sheet, confirm the workspace owns the transfer, then use Back during upload and verify completion. Repeat on a secondary display |
| Android storage | Deny library access. Exercise Albums, Images, Videos and audio. Check filtering, multiple selection, missing metadata and lost grants. Compare gallery JPG and PNG modification times separately from capture and creation dates. Verify Downloads, gallery fallback and persisted custom folders |
| Slow sources | Delay a document open or metadata lookup. Cancel during the delay and send another file. Check that a late result leaves the new transfer intact and the old descriptor closed |
| Mobile resizing | Rotate phones and tablets across [layout thresholds](architecture/workspace.md#workspace-layout). Check split view, cutouts, keyboard, language search and sheet dismissal. Preserve the draft, recipients and active page. Scroll to the last file with actions reachable |

## Upgrade checks

1. Compare builds on the same hosts, fixtures and actions. Review upstream changes,
   dependency resolution, generated code and lockfiles.
2. Apply the [Flutter checklist](../../CONTRIBUTING.md#bump-flutter). Align the
   [plugin Rust toolchain](../../packages/localsend_isolates/rust-toolchain.toml)
   with the root. Regenerate affected bindings.
3. Run affected Dart and Rust checks, build changed hosts and repeat transfer flows.
   Shared SDK changes cover Windows and Android. Protocol changes include a
   LocalSend peer. Verify port release on restart.
4. For Windows engine or host threading changes, exercise clicks, typing, scrolling,
   navigation, minimize, restore and accessibility during progress updates. Debug
   reproduces input issues. Profile or Release measures latency. On Android,
   repeat share and resume with a live transfer.

## Packaging checks

[Kaze release](../../.github/workflows/kaze-release.yml) runs on demand.
On `main`, `target=all` builds eight app packages and three standalone CLI archives.
An authorized `publish=true` run publishes all eleven files and checksums after every required job passes.

| Platform | Outputs and validation |
| --- | --- |
| Windows x64 | Unsigned installer and portable ZIP. Check executable, publisher, resources, destination and installed identity |
| Android | Three single-ABI APKs signed in isolation. Verify each ABI, pinned certificate and common manifest build number. Increment the number on each public release |
| Linux x64 | Flutter tarball. Extract and check the executable, libraries and system dependencies on Ubuntu |
| macOS | Universal ZIP with share extension and login helper. Ad hoc sign nested components first, then the app. Verify both architectures after extraction |
| CLI | Windows x64 ZIP, Linux x64 tarball and universal macOS ZIP. Extract each archive, compare the license and run `--version` and `send --help`. Verify both macOS slices and the ad hoc signature |
| iOS | Unsigned device IPA. App and extension require signing and provisioning. Download labels identify unsigned builds |

| Mode | Inputs and constraints |
| --- | --- |
| CLI only | `target=cli`, `publish=false`, no recovery inputs. Any branch can build the three archives for verification |
| Windows and emulator | `target=device-check`, `publish=false`, no recovery inputs. Build the Windows installer and portable ZIP with a check version and an x86_64 debug APK with a separate application ID. Release signing stays disabled |
| ARM64 phone | `target=phone-check`, `publish=false`, no recovery inputs. Build only the `kaze-phone` debug APK on the selected branch. Install `com.cedarflake.kaze.debug` alongside the regular app. |
| Single Android ABI | `publish=false` and `target` set to `arm64-v8a`, `armeabi-v7a` or `x86_64` per `adb shell getprop ro.product.cpu.abilist` |
| Retry macOS before publication | `target=all`, `retry_macos_from` set to the failed run ID, empty `package_tag`. Reuse successful app and CLI jobs from `main` only if changes are limited to the two Kaze workflows and this guide |
| Recover missing archives | `target=all`, existing `package_tag` and `publish=false`. Build macOS, Linux and iOS artifacts only. Verify the tag commit and preserve existing assets |
| Standalone macOS | [Kaze macOS](../../.github/workflows/kaze-macos.yml) builds and verifies the universal archive. The Intel runner accepts the original tag as `source` if Apple silicon is unavailable |

Both device checks build Rust for the Flutter target and reject APKs with extra ABIs
or missing engine libraries. Verify the device ABI before installation. A different
debug signing certificate prevents an in-place update. Preserve existing app data.

After publication, CI compares public assets with build checksums and updates direct
download links across all README translations in a single fast-forward commit.
Review intervening changes if `main` advances.

Preserve bundled license notices, LocalSend attribution, matching copyright
years and the markers used by the [FOSS script](../scripts/remove_proprietary_dependencies.sh).
Run stripping only on a disposable copy.
